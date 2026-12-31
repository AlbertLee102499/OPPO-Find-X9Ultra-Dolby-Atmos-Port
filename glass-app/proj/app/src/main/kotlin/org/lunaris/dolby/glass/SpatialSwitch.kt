package org.lunaris.dolby.glass

import android.content.Context
import android.media.AudioAttributes
import android.media.AudioFormat
import android.media.AudioManager
import android.media.Spatializer
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.rememberCoroutineScope
import androidx.compose.runtime.setValue
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.res.stringResource
import androidx.lifecycle.repeatOnLifecycle
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.delay
import kotlinx.coroutines.launch
import kotlinx.coroutines.sync.Mutex
import kotlinx.coroutines.sync.withLock
import kotlinx.coroutines.withContext
import org.lunaris.dolby.R

/**
 * 系统空间音频总开关（设置里那个）。ColorOS 外放时设置里打不开它，这里可以随时开关。
 * 用 Spatializer.setEnabled（系统接口，需要特权权限 MODIFY_DEFAULT_AUDIO_EFFECTS，模块的白名单里给了）。
 * 这些都要一路问到系统的音频服务，它忙的时候会等：界面先用上次的结果，再到后台线程里问。
 */
object SpatialControl {
    @Volatile private var present = false
    @Volatile private var enabled: Boolean? = null
    @Volatile var takes = false
        private set

    private fun spatializer(c: Context): Spatializer? =
        (c.getSystemService(Context.AUDIO_SERVICE) as? AudioManager)?.spatializer

    fun isEnabled(c: Context): Boolean = (try { spatializer(c)?.isEnabled == true } catch (_: Throwable) { false }).also { enabled = it }

    /** 上次问到的开关状态；还没问过就现在问一次 */
    fun lastEnabled(c: Context): Boolean = enabled ?: isEnabled(c)

    /** 系统有没有空间音频（没有就不显示开关）。 */
    fun exists(c: Context): Boolean = present || (try {
        spatializer(c)?.immersiveAudioLevel != Spatializer.SPATIALIZER_IMMERSIVE_LEVEL_NONE
    } catch (_: Throwable) { false }).also { present = it }

    /**
     * 普通双声道歌曲现在会不会进空间音频（模块打开了“双声道头部追踪”、而且空间音频开着）。
     * 进的话声场由它渲染，杜比的耳机虚拟环绕、声场扩展、空间风格都不起作用；响度平衡和均衡器照常。
     */
    fun takesStereo(c: Context): Boolean = (try {
        spatializer(c)?.let {
            it.isEnabled && it.isAvailable && it.canBeSpatialized(
                AudioAttributes.Builder().setUsage(AudioAttributes.USAGE_MEDIA).setContentType(AudioAttributes.CONTENT_TYPE_MUSIC).build(),
                AudioFormat.Builder().setEncoding(AudioFormat.ENCODING_PCM_16BIT).setSampleRate(48000)
                    .setChannelMask(AudioFormat.CHANNEL_OUT_STEREO).build(),
            )
        } == true
    } catch (_: Throwable) { false }).also { takes = it }

    /** 空间音频开着、也用得上，但普通双声道歌曲不会进（“高级”里的“普通歌曲也进空间音频”没开）。 */
    fun leavesSongsOut(c: Context): Boolean =
        try { spatializer(c)?.let { it.isEnabled && it.isAvailable } == true && !takesStereo(c) } catch (_: Throwable) { false }

    /** 成功返回 null，失败返回原因。 */
    fun setEnabled(c: Context, on: Boolean): String? = try {
        val s = spatializer(c) ?: return "no spatializer"
        Spatializer::class.java.getMethod("setEnabled", Boolean::class.javaPrimitiveType).invoke(s, on)
        DbgLog.i("DolbyGlass", "spatializer setEnabled($on) -> ${s.isEnabled}")
        null
    } catch (t: Throwable) {
        val e = (t as? java.lang.reflect.InvocationTargetException)?.targetException ?: t
        DbgLog.w("DolbyGlass", "spatializer setEnabled($on) failed: $e")
        e.javaClass.simpleName
    }
}

/**
 * 戴着耳机时，普通双声道歌曲现在是不是由手机的空间音频渲染声场，见 [SpatialControl.takesStereo]。
 * 页面看得见时每秒看一次。
 */
@Composable
fun rememberTakesStereo(headphones: Boolean): Boolean {
    val c = LocalContext.current
    val lifecycle = androidx.lifecycle.compose.LocalLifecycleOwner.current.lifecycle
    var takes by remember { mutableStateOf(headphones && SpatialControl.takes) }
    LaunchedEffect(lifecycle, headphones) {
        if (!headphones) { takes = false; return@LaunchedEffect }
        lifecycle.repeatOnLifecycle(androidx.lifecycle.Lifecycle.State.STARTED) {
            while (true) {
                takes = withContext(Dispatchers.IO) { SpatialControl.takesStereo(c) }
                delay(1000)
            }
        }
    }
    return takes
}

/** 主页上的“空间音频”开关行；状态每秒跟一次（外放保护、系统设置都可能改它）。 */
@Composable
fun SpatialSwitchRow(onSpeaker: Boolean, first: Boolean = false) {
    val c = LocalContext.current
    if (remember { !SpatialControl.exists(c) }) return
    val scope = rememberCoroutineScope()
    var on by remember { mutableStateOf(SpatialControl.lastEnabled(c)) }
    var error by remember { mutableStateOf<String?>(null) }
    var songsOut by remember { mutableStateOf(false) }
    val changing = remember { Mutex() }
    var switching by remember { mutableIntStateOf(0) }   // 正在改：这期间问到的旧状态不算数
    // 只在页面看得见时跟，退到后台、熄屏就停
    val lifecycle = androidx.lifecycle.compose.LocalLifecycleOwner.current.lifecycle
    LaunchedEffect(lifecycle, onSpeaker) {
        lifecycle.repeatOnLifecycle(androidx.lifecycle.Lifecycle.State.STARTED) {
            while (true) {
                val before = switching
                val now = withContext(Dispatchers.IO) { SpatialControl.isEnabled(c) }
                if (switching == before && before % 2 == 0) on = now
                songsOut = !onSpeaker && now && withContext(Dispatchers.IO) { SpatialControl.leavesSongsOut(c) }
                delay(1000)
            }
        }
    }
    val subtitle = when {
        error != null -> stringResource(R.string.spatial_switch_failed, error!!)
        onSpeaker -> stringResource(R.string.spatial_switch_summary_speaker)
        on && songsOut -> stringResource(R.string.spatial_switch_songs_out)
        else -> stringResource(R.string.spatial_switch_summary)
    }
    SwitchRow(
        stringResource(R.string.spatial_switch_title), subtitle,
        "person.spatialaudio.fill", TileColors.surround, on,
        { want ->
            // 开关先动，系统那边在后台改（它要重新搭一遍音频处理，直接等的话开关的动画会卡住），改完以实际状态为准
            on = want
            scope.launch {
                changing.withLock {
                    switching++
                    val now = withContext(Dispatchers.IO) {
                        // 外放时手动打开：告诉模块的外放保护别再自动关（换到耳机后它会删掉这个标记）
                        val manual = java.io.File(c.filesDir, "spatial_speaker_manual")
                        try { if (onSpeaker && want) manual.createNewFile() else manual.delete() } catch (_: Throwable) {}
                        // 外放时的选择记下来：ColorOS 开机后、每次声音换路都会自己打开，模块照这个再关掉
                        if (onSpeaker) try { java.io.File(c.filesDir, "spatial_speaker_choice").writeText(if (want) "1" else "0") } catch (_: Throwable) {}
                        val why = SpatialControl.setEnabled(c, want)
                        why to SpatialControl.isEnabled(c)
                    }
                    error = now.first
                    on = now.second
                    switching++
                    // 让模块现在就看着，不用等下次开机（已经在看着的话没有影响）
                    if (onSpeaker && !want) withContext(Dispatchers.IO) { EnhanceClient.ask("spkwatch") }
                }
            }
        },
        first = first,
    )
}
