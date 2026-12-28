package org.lunaris.dolby.glass

import android.app.Activity
import android.app.Application
import android.os.Bundle
import androidx.compose.foundation.lazy.LazyListState
import androidx.compose.foundation.lazy.rememberLazyListState
import androidx.compose.runtime.Composable
import androidx.compose.runtime.DisposableEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.res.stringResource
import org.lunaris.dolby.R
import org.lunaris.dolby.headtrack.HeadTrackController
import org.lunaris.dolby.info.AudioInfo

/**
 * “高级”页：手机和模块的功能，不是某个场景的调音（调音都在主页）。
 * 空间音频的头部模型、AC-4、游戏，最后是这个版本加的通知和头部追踪页。
 */
@Composable
fun AdvancedPage(onHeadTrackTabChanged: () -> Unit, listState: LazyListState = rememberLazyListState()) {
    val context = LocalContext.current

    // 通知权限可能在系统弹窗里改，回到页面时重新看一下
    var audioInfo by remember { mutableIntStateOf(audioInfoState(context)) }
    DisposableEffect(context) {
        val app = context.applicationContext as Application
        val cb = object : Application.ActivityLifecycleCallbacks {
            override fun onActivityResumed(a: Activity) { audioInfo = audioInfoState(a); AudioInfo.resumed() }
            override fun onActivityCreated(a: Activity, b: Bundle?) {}
            override fun onActivityStarted(a: Activity) {}
            override fun onActivityPaused(a: Activity) {}
            override fun onActivityStopped(a: Activity) {}
            override fun onActivitySaveInstanceState(a: Activity, b: Bundle) {}
            override fun onActivityDestroyed(a: Activity) {}
        }
        app.registerActivityLifecycleCallbacks(cb)
        onDispose { app.unregisterActivityLifecycleCallbacks(cb) }
    }
    var htAlways by remember { mutableStateOf(HeadTrackController.get(context).isAlwaysShow) }

    DolbyPage(title = stringResource(R.string.advanced), listState = listState) {
        // 原模块 1.4.0 起：手机自带耳机空间音频的头部模型
        item { HrirSection() }
        // 原模块 1.3.2 起：没有对象的 AC-4（IMS）设置
        item { Ac4Section() }
        // 原模块 1.7.0 起：游戏杜比全景声只对名单里的游戏放行
        item { GameSection() }

        item { SectionHeader(stringResource(R.string.extras_section)) }
        item {
            GlassGroup {
                SwitchRow(
                    stringResource(R.string.audio_info_title),
                    stringResource(if (audioInfo == 2) R.string.audio_info_need_permission else R.string.audio_info_summary),
                    "bell.badge.fill", TileColors.accent, audioInfo != 0,
                    { on ->
                        AudioInfo.setEnabled(context, on)
                        audioInfo = audioInfoState(context)
                    },
                    first = true,
                )
                SwitchRow(
                    stringResource(R.string.ht_always_title), stringResource(R.string.ht_always_summary),
                    "rotate.3d", TileColors.surround, htAlways,
                    { on ->
                        HeadTrackController.get(context).setAlwaysShow(on)
                        htAlways = on
                        onHeadTrackTabChanged()
                    },
                )
            }
        }
    }
}

/** 0 关 / 1 开 / 2 开着但还没允许通知。 */
private fun audioInfoState(c: android.content.Context): Int =
    if (!AudioInfo.isEnabled(c)) 0 else if (AudioInfo.canNotify(c)) 1 else 2
