package org.lunaris.dolby.glass

import android.os.SystemClock
import android.provider.Settings
import androidx.compose.foundation.layout.WindowInsets
import androidx.compose.foundation.layout.asPaddingValues
import androidx.compose.foundation.layout.navigationBars
import androidx.compose.foundation.layout.padding
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.mutableFloatStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.withFrameNanos
import androidx.compose.ui.Modifier
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.geometry.Size
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.drawscope.DrawScope
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.semantics.heading
import androidx.compose.ui.semantics.semantics
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.Dp
import androidx.compose.ui.unit.dp
import io.github.neoruaa.glasmio.core.GlasmioTheme
import io.github.neoruaa.glasmio.core.IosTypography
import kotlinx.coroutines.delay
import kotlinx.coroutines.isActive
import kotlin.math.cos
import kotlin.math.max
import kotlin.math.sin

/**
 * “Apple Music”风格（外观里可切换，和默认的液态玻璃风格共用同一套页面和玻璃控件）：
 *  - 主色换成 Apple Music 的红色，选中的标签、滑杆、选中的场景块、勾选都跟着变；
 *  - 背景是 Apple Music 正在播放页那种缓慢流动的彩色光斑（红、粉、珊瑚、品红、紫），
 *    卡片和控件都是液态玻璃，能看到背景透过来、被玻璃边缘折射；
 *  - 分组标题换成 Apple Music 那种粗体大标题。
 * 只借鉴版式和配色，图标、字体、图片都不取自 Apple 的 App。
 */
object MusicStyle {
    val redLight = Color(0xFFFA2D48)
    val redDark = Color(0xFFFC3D4F)
    /** 选中的场景块：上面有白字，比主色深一点（白字对比度 5.1:1，原来的红只有 3.8:1） */
    val tile = Color(0xFFD9163A)
    fun red(dark: Boolean) = if (dark) redDark else redLight
}

/** 页面底部留白：系统导航条 + 底栏。 */
@Composable
fun pageBottomPadding(): Dp = WindowInsets.navigationBars.asPaddingValues().calculateBottomPadding() + DockPrefs.bottom + DockHeight + 24.dp

/**
 * 背景流动用的时钟（秒）。两层背景（玻璃取样那层、页面那层）读同一个值，画面完全一致。
 * 光斑动得很慢，每秒更新 30 次就很顺，又不用每帧都重画整屏和所有玻璃。
 */
object AmbientClock {
    val seconds = mutableFloatStateOf(0f)

    /** 滚动时先停住背景（滚动那几帧留给列表和玻璃控件），停手一会儿再接着流动，不会跳 */
    @Volatile
    var holdUntil = 0L
    fun hold(millis: Long = 450L) { holdUntil = SystemClock.uptimeMillis() + millis }
}

/** 只在 Apple Music 风格下驱动时钟；系统“关闭动画”时背景保持静止。App 退到后台时 Compose 的帧时钟会暂停，不耗电。 */
@Composable
fun AmbientClockDriver(active: Boolean) {
    if (!active) return
    val context = LocalContext.current
    val animate = remember {
        Settings.Global.getFloat(context.contentResolver, Settings.Global.ANIMATOR_DURATION_SCALE, 1f) > 0f
    }
    if (!animate) return
    LaunchedEffect(Unit) {
        var last = -1L
        while (isActive) {
            val wait = AmbientClock.holdUntil - SystemClock.uptimeMillis()
            if (wait > 0) {
                last = -1L
                delay(wait)
                continue
            }
            withFrameNanos { now ->
                // 只累加真正走过的时间；隔得太久（刚恢复、退到后台回来）按一小步算，背景不会突然跳
                if (last >= 0) AmbientClock.seconds.floatValue += (now - last).coerceAtMost(100_000_000L) / 1e9f
                last = now
            }
            delay(33)
        }
    }
}

/** 一团光斑：中心位置（相对宽高）、漂移幅度、半径（相对长边）、两个方向的角速度、相位。 */
private class Blob(
    val color: Color,
    val x: Float, val y: Float,
    val ax: Float, val ay: Float,
    val r: Float,
    val wx: Float, val wy: Float,
    val phase: Float,
)

fun musicBase(dark: Boolean) = if (dark) DarkBase else LightBase

private val LightBase = Color(0xFFFFF2F4)
private val LightBlobs = listOf(
    Blob(Color(0xFFFA233B).copy(alpha = 0.50f), 0.10f, 0.08f, 0.16f, 0.06f, 0.62f, 0.11f, 0.09f, 0.0f),
    Blob(Color(0xFFFF6F91).copy(alpha = 0.55f), 0.92f, 0.20f, 0.12f, 0.08f, 0.58f, 0.08f, 0.12f, 1.7f),
    Blob(Color(0xFFFFA15A).copy(alpha = 0.42f), 0.18f, 0.52f, 0.14f, 0.10f, 0.55f, 0.10f, 0.07f, 3.1f),
    Blob(Color(0xFFC646D8).copy(alpha = 0.36f), 0.88f, 0.66f, 0.12f, 0.08f, 0.60f, 0.07f, 0.10f, 4.2f),
    Blob(Color(0xFF7B5CFF).copy(alpha = 0.28f), 0.30f, 0.94f, 0.18f, 0.05f, 0.62f, 0.09f, 0.08f, 5.3f),
)
private val DarkBase = Color(0xFF08040A)
private val DarkBlobs = listOf(
    Blob(Color(0xFFC8102E).copy(alpha = 0.72f), 0.10f, 0.08f, 0.16f, 0.06f, 0.62f, 0.11f, 0.09f, 0.0f),
    Blob(Color(0xFFB0306A).copy(alpha = 0.62f), 0.92f, 0.20f, 0.12f, 0.08f, 0.58f, 0.08f, 0.12f, 1.7f),
    Blob(Color(0xFFB4501E).copy(alpha = 0.46f), 0.18f, 0.52f, 0.14f, 0.10f, 0.55f, 0.10f, 0.07f, 3.1f),
    Blob(Color(0xFF8A2BB8).copy(alpha = 0.56f), 0.88f, 0.66f, 0.12f, 0.08f, 0.60f, 0.07f, 0.10f, 4.2f),
    Blob(Color(0xFF3C2DB5).copy(alpha = 0.48f), 0.30f, 0.94f, 0.18f, 0.05f, 0.62f, 0.09f, 0.08f, 5.3f),
)

/** Apple Music 风格的背景：缓慢流动的彩色光斑，给玻璃卡片和控件折射。只在绘制时读时钟，时间走动只重画这一层，不触发重组 */
fun DrawScope.drawMusicBlobs(dark: Boolean, page: Size) {
    val t = AmbientClock.seconds.floatValue
    val w = page.width
    val h = page.height
    val long = max(w, h)
    drawRect(musicBase(dark), size = page)
    for (b in if (dark) DarkBlobs else LightBlobs) {
        val c = Offset(
            w * (b.x + b.ax * sin(t * b.wx + b.phase)),
            h * (b.y + b.ay * cos(t * b.wy + b.phase * 1.3f)),
        )
        val r = long * b.r
        drawCircle(Brush.radialGradient(listOf(b.color, b.color.copy(alpha = 0f)), c, r), r, c)
    }
}

/** Apple Music 风格的分组标题：粗体大字、正文颜色。 */
@Composable
fun MusicSectionHeader(text: String) {
    Text(
        text,
        style = IosTypography.title2.copy(fontWeight = FontWeight.Bold),
        color = GlasmioTheme.colors.content,
        modifier = Modifier.semantics { heading() }.padding(start = 4.dp, top = 16.dp),
    )
}
