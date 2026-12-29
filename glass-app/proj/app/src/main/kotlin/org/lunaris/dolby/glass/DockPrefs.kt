package org.lunaris.dolby.glass

import android.content.Context
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.setValue
import androidx.compose.ui.unit.Dp
import androidx.compose.ui.unit.dp

/** 底栏的玻璃设置，和其他玻璃分开；存在 glass_ui 偏好里，改了底栏立刻跟着变。 */
object DockPrefs {
    /** 清透：几乎不模糊，边缘折射明显；否则是标准的磨砂玻璃 */
    var clear by mutableStateOf(true)
    /** 扩散强度 0..100：越低越通透，越高越磨砂 */
    var diffusion by mutableIntStateOf(DIFFUSION)
    /** 离屏幕底部（系统导航条以上）的距离，dp */
    var lift by mutableIntStateOf(LIFT)

    /** 往下翻时收成左下角的小圆钮；关掉就一直完整显示 */
    var minimize by mutableStateOf(true)

    const val DIFFUSION = 60
    const val LIFT = 16
    const val MAX_LIFT = 48

    val bottom: Dp get() = lift.dp
    val isDefault: Boolean get() = clear && minimize && diffusion == DIFFUSION && lift == LIFT

    private var loaded = false
    private fun prefs(context: Context) = context.getSharedPreferences("glass_ui", Context.MODE_PRIVATE)

    fun load(context: Context) {
        if (loaded) return
        loaded = true
        val p = prefs(context)
        clear = p.getBoolean("dock_clear", true)
        minimize = p.getBoolean("dock_minimize", true)
        diffusion = p.getInt("dock_diffusion", DIFFUSION).coerceIn(0, 100)
        lift = p.getInt("dock_lift", LIFT).coerceIn(0, MAX_LIFT)
    }

    fun commit(context: Context) {
        prefs(context).edit().putBoolean("dock_clear", clear).putBoolean("dock_minimize", minimize).putInt("dock_diffusion", diffusion)
            .putInt("dock_lift", lift).apply()
    }

    fun reset(context: Context) {
        clear = true; minimize = true; diffusion = DIFFUSION; lift = LIFT
        commit(context)
    }
}
