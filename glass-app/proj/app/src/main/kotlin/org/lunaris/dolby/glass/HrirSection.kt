package org.lunaris.dolby.glass

import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.padding
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.rememberCoroutineScope
import androidx.compose.runtime.setValue
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.unit.dp
import io.github.neoruaa.glasmio.ui.GlasmioListRow
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext
import org.lunaris.dolby.R
import org.lunaris.dolby.info.InfoClient

/** 上次读到的（按命令名存），再进页面先照它显示 */
private val lastPick = HashMap<String, IntArray?>()

/** 后台小程序管的一项四选一：[ask] 读回“<ask> <设置> <生效>”，set_… 切换，成功才写回 config.conf */
private class Pick(val ask: String, val set: String) {
    var cfg by mutableStateOf(lastPick[ask])                   // [设置的档, 生效的档]
    var loaded by mutableStateOf(false)
    var err by mutableIntStateOf(0)                            // 0 无，1 没响应，2 没切成功
    var changed by mutableStateOf(false)
    val want get() = cfg?.get(0) ?: 0
    val now get() = cfg?.get(1) ?: 0

    private suspend fun read(): IntArray? = withContext(Dispatchers.IO) {
        try {
            val w = InfoClient.ask(ask).text?.trim()?.split(" ").orEmpty()
            val v = w.drop(1).mapNotNull { it.toIntOrNull()?.takeIf { n -> n in 0..3 } }
            if (w.firstOrNull() == ask && v.size == 2) v.toIntArray() else null
        } catch (_: Throwable) { null }
    }
    suspend fun load() { cfg = read().also { lastPick[ask] = it }; loaded = true }
    suspend fun pick(v: Int) {
        cfg = intArrayOf(v, now)
        val ans = withContext(Dispatchers.IO) {
            try { InfoClient.ask("$set $v").text?.trim() } catch (_: Throwable) { null }
        }
        err = when (ans) { null -> 1; "ok" -> 0; else -> 2 }
        changed = ans == "ok"
        cfg = (read() ?: cfg).also { lastPick[ask] = it }
    }
}

/**
 * “高级”页的空间音频：头部模型（原厂 / KU100 / KEMAR / FABIAN，模块的 hrir.sh）
 * 和声场（原厂 / 清晰 / 宽阔 / 影院，模块的 spatstyle.sh）。两项互不影响。
 */
@Composable
fun HrirSection() {
    val head = remember { Pick("hrircfg", "set_hrir") }
    val field = remember { Pick("spatstyle", "set_spatstyle") }
    val songs = remember { Pick("stereospat", "set_stereospat") }
    val scope = rememberCoroutineScope()
    LaunchedEffect(Unit) { songs.load(); head.load(); field.load() }

    val note = when {
        head.loaded && head.cfg == null || head.err == 1 || field.err == 1 -> R.string.hrir_no_helper
        songs.err == 1 -> R.string.hrir_no_helper
        songs.err == 2 -> R.string.songs_failed
        head.err == 2 -> R.string.hrir_failed
        field.err == 2 -> R.string.sfield_failed
        head.now != head.want -> R.string.hrir_not_applied
        field.now != field.want -> R.string.sfield_not_applied
        head.changed || field.changed -> R.string.hrir_changed
        else -> R.string.hrir_footer
    }

    SectionBlock {
        SectionHeader(stringResource(R.string.hrir_section))
        GlassGroup {
            // 0 / 1 是设置；生效的那一格里 2 表示这台手机用不了
            SwitchRow(
                stringResource(R.string.songs_title),
                stringResource(
                    when {
                        songs.now == 2 -> R.string.songs_unsupported
                        songs.cfg != null && songs.now != songs.want -> if (songs.want == 1) R.string.songs_on_reboot else R.string.songs_off_reboot
                        else -> R.string.songs_desc
                    },
                ),
                "music.note", TileColors.surround, songs.want == 1,
                { on -> scope.launch { songs.pick(if (on) 1 else 0) } },
                first = true,
                enabled = songs.cfg != null && (songs.now != 2 || songs.want == 1),
            )
            PickRow(
                head, R.string.hrir_title, "person.wave.2.fill", TileColors.dialogue,
                listOf(R.string.hrir_stock, R.string.hrir_ku100, R.string.hrir_kemar, R.string.hrir_fabian),
                listOf(R.string.hrir_stock_desc, R.string.hrir_ku100_desc, R.string.hrir_kemar_desc, R.string.hrir_fabian_desc),
            )
            PickRow(
                field, R.string.sfield_title, "hifispeaker.2.fill", TileColors.surround,
                listOf(R.string.hrir_stock, R.string.sfield_clear, R.string.sfield_wide, R.string.sfield_cinema),
                listOf(R.string.sfield_stock_desc, R.string.sfield_clear_desc, R.string.sfield_wide_desc, R.string.sfield_cinema_desc),
            )
        }
        Footer(stringResource(note))
    }
}

@Composable
private fun PickRow(p: Pick, title: Int, icon: String, color: Color, names: List<Int>, descs: List<Int>) {
    val scope = rememberCoroutineScope()
    GlasmioListRow(
        title = stringResource(title),
        subtitle = stringResource(descs[p.want]),
        leading = { IconTile(icon, color) },
        showTopSeparator = true,
        enabled = p.cfg != null,
    )
    PickSegmented(
        items = names.mapIndexed { i, n -> i to stringResource(n) },
        value = p.want,
        onPick = { v -> scope.launch { p.pick(v) } },
        enabled = p.cfg != null,
        modifier = Modifier.fillMaxWidth().padding(start = 54.dp, end = 16.dp, bottom = 14.dp),
    )
}
