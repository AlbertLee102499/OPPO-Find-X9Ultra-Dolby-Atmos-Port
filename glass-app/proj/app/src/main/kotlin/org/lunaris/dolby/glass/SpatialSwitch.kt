package org.lunaris.dolby.glass

import android.content.Context
import android.media.AudioManager
import android.media.Spatializer
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.res.stringResource
import androidx.lifecycle.repeatOnLifecycle
import kotlinx.coroutines.delay
import org.lunaris.dolby.R

/**
 * 系统空间音频总开关（设置里那个）。ColorOS 外放时设置里打不开它，这里可以随时开关。
 * 用 Spatializer.setEnabled（系统接口，需要特权权限 MODIFY_DEFAULT_AUDIO_EFFECTS，模块的白名单里给了）。
 */
object SpatialControl {
    private fun spatializer(c: Context): Spatializer? =
        (c.getSystemService(Context.AUDIO_SERVICE) as? AudioManager)?.spatializer

    fun isEnabled(c: Context): Boolean = try { spatializer(c)?.isEnabled == true } catch (_: Throwable) { false }

    /** 系统有没有空间音频（没有就不显示开关）。 */
    fun exists(c: Context): Boolean = try {
        spatializer(c)?.immersiveAudioLevel != Spatializer.SPATIALIZER_IMMERSIVE_LEVEL_NONE
    } catch (_: Throwable) { false }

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

/** 主页上的“空间音频”开关行；状态每秒跟一次（外放保护、系统设置都可能改它）。 */
@Composable
fun SpatialSwitchRow(onSpeaker: Boolean, first: Boolean = false) {
    val c = LocalContext.current
    if (remember { !SpatialControl.exists(c) }) return
    var on by remember { mutableStateOf(SpatialControl.isEnabled(c)) }
    var error by remember { mutableStateOf<String?>(null) }
    // 只在页面看得见时跟，退到后台、熄屏就停
    val lifecycle = androidx.lifecycle.compose.LocalLifecycleOwner.current.lifecycle
    LaunchedEffect(lifecycle) {
        lifecycle.repeatOnLifecycle(androidx.lifecycle.Lifecycle.State.STARTED) {
            while (true) {
                on = SpatialControl.isEnabled(c)
                delay(1000)
            }
        }
    }
    val subtitle = when {
        error != null -> stringResource(R.string.spatial_switch_failed, error!!)
        onSpeaker -> stringResource(R.string.spatial_switch_summary_speaker)
        else -> stringResource(R.string.spatial_switch_summary)
    }
    SwitchRow(
        stringResource(R.string.spatial_switch_title), subtitle,
        "airpods.gen3", TileColors.surround, on,
        { want ->
            // 外放时手动打开：告诉模块的外放保护别再自动关（换到耳机后它会删掉这个标记）
            val manual = java.io.File(c.filesDir, "spatial_speaker_manual")
            try { if (onSpeaker && want) manual.createNewFile() else manual.delete() } catch (_: Throwable) {}
            error = SpatialControl.setEnabled(c, want)
            on = SpatialControl.isEnabled(c)
        },
        first = first,
    )
}
