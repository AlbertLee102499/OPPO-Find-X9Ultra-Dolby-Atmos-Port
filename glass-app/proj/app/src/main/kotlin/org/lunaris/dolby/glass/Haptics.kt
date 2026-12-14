package org.lunaris.dolby.glass

import android.os.Build
import android.view.HapticFeedbackConstants
import android.view.View
import androidx.compose.runtime.Composable
import androidx.compose.runtime.remember
import androidx.compose.ui.platform.LocalView

/**
 * iOS 原生控件的触感：分段控件、标签栏换选项是一下很轻的“咔哒”，开关打开/关闭各有一下，
 * 确认类按钮是一下稍重的。系统“触感反馈”关掉时这些都不会震。
 */
class Haptics(private val view: View) {
    private fun play(c: Int) { view.performHapticFeedback(c) }

    /** 选中项变了（分段控件、标签栏、列表里打勾） */
    fun tick() = play(if (Build.VERSION.SDK_INT >= 34) HapticFeedbackConstants.SEGMENT_FREQUENT_TICK else HapticFeedbackConstants.CLOCK_TICK)

    fun toggle(on: Boolean) = play(
        if (Build.VERSION.SDK_INT >= 34) (if (on) HapticFeedbackConstants.TOGGLE_ON else HapticFeedbackConstants.TOGGLE_OFF)
        else HapticFeedbackConstants.VIRTUAL_KEY,
    )

    fun confirm() = play(if (Build.VERSION.SDK_INT >= 30) HapticFeedbackConstants.CONFIRM else HapticFeedbackConstants.VIRTUAL_KEY)
}

@Composable
fun rememberHaptics(): Haptics {
    val view = LocalView.current
    return remember(view) { Haptics(view) }
}
