package org.lunaris.dolby.glass

import android.content.Context
import android.content.pm.ApplicationInfo
import android.content.pm.PackageManager
import android.net.LocalSocket
import android.net.LocalSocketAddress
import java.io.ByteArrayOutputStream
import java.io.IOException
import java.nio.charset.StandardCharsets

/**
 * “ColorOS 音乐”页和模块之间的通道。
 *
 * 模块里并入了 Andrea-lyz 的“ColorOS 音乐增强”4.3.0（enhance/），它原来的设置界面是 KernelSU 的网页，
 * 网页用 root 跑 enhance/common/webui.sh。杜比 App 没有 root，所以经后台小程序 audioinfo（root）转一道：
 * 发 "enhance <子命令> [参数…]"，小程序只放行字母数字和 . _ + -，再交给模块的 enhance_ui.sh，
 * 它只认 webui.sh 的那几个子命令，webui.sh 自己再逐个核对参数。
 */
object EnhanceClient {
    private const val SOCKET = "dolby_pjz110_audioinfo"
    private val SAFE = Regex("[A-Za-z0-9._+-]{1,64}")

    class Reply(val lines: List<String>, val code: Int) {
        val ok get() = code == 0
        /** webui.sh 打到错误输出里的话（例如“请先打开一次 Tidal”），没有就是 null */
        val message: String? get() = lines.filter { !it.contains('=') && !it.contains('|') }.joinToString("\n").ifBlank { null }
    }

    /** 小程序没在跑（刚开机、模块停用、没装模块）时返回 null。要在后台线程调。 */
    fun ask(vararg args: String): Reply? {
        if (args.isEmpty() || args.any { !SAFE.matches(it) }) return Reply(emptyList(), 2)
        return try {
            LocalSocket(LocalSocket.SOCKET_STREAM).use { s ->
                s.connect(LocalSocketAddress(SOCKET, LocalSocketAddress.Namespace.ABSTRACT))
                s.soTimeout = 25_000
                s.outputStream.write(("enhance " + args.joinToString(" ") + "\n").toByteArray(StandardCharsets.US_ASCII))
                val out = ByteArrayOutputStream(16 shl 10)
                val buf = ByteArray(8 shl 10)
                val input = s.inputStream
                while (true) {
                    val n = input.read(buf)
                    if (n <= 0) break
                    out.write(buf, 0, n)
                    if (out.size() > 1 shl 20) break
                }
                val lines = out.toString("UTF-8").lines().filter { it.isNotEmpty() }
                if (lines.isEmpty()) return null
                val code = lines.lastOrNull { it.startsWith("exit=") }?.removePrefix("exit=")?.toIntOrNull() ?: 1
                Reply(lines.filterNot { it.startsWith("exit=") }, code)
            }
        } catch (_: IOException) {
            null
        }
    }
}

/** apps.conf 的一行：包名、走法（default / direct / all）、音量（global / off / -12..12），uid 没装时是 null */
data class MusicApp(val name: String, val route: String, val volume: String, val uid: Int?)

/** 正在放的音乐：uid、输出口（direct_pcm_out 就是直通）、格式、采样率、音量 dB、设备 */
data class MusicPlaying(val uid: Int, val output: String, val format: String, val rate: Int, val db: String, val device: String)

data class MusicState(
    val master: Boolean = true,
    /** 总开关改过但还没重启 */
    val masterPending: Boolean = false,
    /** 临时 root：一重启 root 就没了，改动由模块当场应用 */
    val late: Boolean = false,
    val running: Boolean = true,
    val nomount: Boolean = true,
    val version: String = "",
    val record: String = "",
    val status: String = "",
    val direct: Boolean = true,
    val volume: String = "0",
    val lab: Boolean = false,
    val resampler: Boolean = true,
    val tidal: String = "none",
    val system: String = "",
    val template: String = "qqmusic",
    val policyStatus: String = "",
    val policyPending: Boolean = false,
    /** 模块的“双声道头部追踪”打开着：所有应用的双声道歌曲都会进空间音频，不看每个应用的开关 */
    val stereoAll: Boolean = false,
    val apps: List<MusicApp> = emptyList(),
    /** 音效名单：包名 → 双声道空间音频（"0" / "1"） */
    val policy: List<Pair<String, String>> = emptyList(),
    /** 系统自己对它做了什么：spatial 双声道空间音频，holo 只有全息音频；没有就不在里面 */
    val own: Map<String, String> = emptyMap(),
    val playing: List<MusicPlaying> = emptyList(),
) {
    val working get() = record == "active"
    /** 直通总开关改过但还没重启 */
    val directPending get() = record.isNotEmpty() && (record == "off") == direct
    /** 有改动要重启才生效；总开关关着时，里面的选项改了也没有东西要生效 */
    val restartNeeded get() = masterPending || (master && (directPending || policyPending))

    companion object {
        fun parse(lines: List<String>): MusicState {
            val kv = HashMap<String, String>()
            val apps = ArrayList<MusicApp>()
            val policy = ArrayList<Pair<String, String>>()
            val own = HashMap<String, String>()
            val playing = parsePlaying(lines)
            for (line in lines) {
                when {
                    line.startsWith("app|") -> line.split('|').let {
                        if (it.size >= 4) apps += MusicApp(it[1], it[2], it[3], it.getOrNull(4)?.toIntOrNull())
                    }
                    line.startsWith("policy|") -> line.split('|').let {
                        if (it.size >= 3) policy += it[1] to it[2]
                        if (it.size >= 4 && it[3].isNotEmpty()) own[it[1]] = it[3]
                    }
                    line.startsWith("play|") -> Unit
                    '=' in line -> kv[line.substringBefore('=')] = line.substringAfter('=')
                }
            }
            return MusicState(
                master = kv["master"] != "0",
                masterPending = kv["masterpending"] == "1",
                late = kv["late"] == "1",
                running = kv["running"] != "0",
                nomount = kv["nomount"] != "0",
                version = kv["version"].orEmpty(),
                record = kv["record"].orEmpty(),
                status = kv["status"].orEmpty(),
                direct = kv["direct"] != "0",
                volume = kv["volume"] ?: "0",
                lab = kv["lab"] == "1",
                resampler = kv["resampler"] != "0",
                tidal = kv["tidal"] ?: "none",
                system = kv["system"].orEmpty(),
                template = kv["template"] ?: "qqmusic",
                policyStatus = kv["policy"].orEmpty(),
                policyPending = kv["policypending"] == "1",
                stereoAll = kv["stereoall"] == "1",
                apps = apps,
                policy = policy,
                own = own,
                playing = playing,
            )
        }

        /** stock|full 或 part|包名 包名…：系统自己的策略里本来就有的应用 */
        fun parseStock(lines: List<String>): Map<String, String> = buildMap {
            for (line in lines) {
                val f = line.split('|')
                if (f.size == 3 && f[0] == "stock") f[2].split(' ').filter { it.isNotEmpty() }.forEach { put(it, f[1]) }
            }
        }

        fun parsePlaying(lines: List<String>): List<MusicPlaying> = lines.filter { it.startsWith("play|") }.mapNotNull {
            val f = it.split('|')
            if (f.size < 7) null
            else MusicPlaying((f[1].toIntOrNull() ?: return@mapNotNull null) % 100000, f[2], f[3], f[4].toIntOrNull() ?: 0, f[5], f[6])
        }
    }
}

/** 常见播放器：选应用时排在前面；系统自带的也列出来（比如 ColorOS 的“音乐”） */
val COMMON_PLAYERS = listOf(
    "com.salt.music", "com.aspiro.tidal", "com.apple.android.music", "com.spotify.music", "com.qobuz.music",
    "com.amazon.mp3", "com.tencent.qqmusic", "com.netease.cloudmusic", "com.kugou.android", "cmccwm.mobilemusic", "com.heytap.music",
    "com.maxmpz.audioplayer", "com.neutroncode.mp", "com.extreamsd.usbaudioplayerpro", "com.hiby.music", "com.luna.music",
    "com.roon.mobile", "com.google.android.apps.youtube.music", "com.foobar2000.foobar2000", "org.videolan.vlc",
)
const val TIDAL = "com.aspiro.tidal"
private val PACKAGE = Regex("^[A-Za-z0-9_]+(\\.[A-Za-z0-9_]+)+$")

/** 装着的应用，给“添加”用：包名、名字、是否常见播放器。系统应用里只留常见播放器。 */
data class InstalledApp(val name: String, val label: String, val player: Boolean)

fun installedApps(context: Context): List<InstalledApp> {
    val pm = context.packageManager
    @Suppress("DEPRECATION")
    val all = pm.getInstalledApplications(PackageManager.GET_META_DATA)
    return all.asSequence()
        .filter { PACKAGE.matches(it.packageName) }
        .filter { (it.flags and ApplicationInfo.FLAG_SYSTEM) == 0 || it.packageName in COMMON_PLAYERS }
        .map { InstalledApp(it.packageName, pm.getApplicationLabel(it).toString(), it.packageName in COMMON_PLAYERS) }
        .sortedWith(compareBy<InstalledApp> { !it.player }.thenBy(java.text.Collator.getInstance(java.util.Locale.CHINA)) { it.label })
        .toList()
}

private val labelCache = HashMap<String, String>()
fun appLabel(context: Context, name: String): String = synchronized(labelCache) {
    labelCache.getOrPut(name) {
        try {
            val pm = context.packageManager
            pm.getApplicationLabel(pm.getApplicationInfo(name, 0)).toString()
        } catch (_: PackageManager.NameNotFoundException) {
            name
        }
    }
}

/** uid → 包名（正在放的应用不在名单里时用来显示名字） */
fun packageOfUid(context: Context, uid: Int): String? =
    if (uid < 10000) null else context.packageManager.getPackagesForUid(uid)?.firstOrNull()

/** 和网页一样的写法：+3 dB、−3 dB、0 dB */
fun decibel(v: Int): String = "${if (v > 0) "+" else if (v < 0) "−" else ""}${kotlin.math.abs(v)} dB"
