package org.lunaris.dolby.glass

import androidx.compose.animation.AnimatedVisibility
import androidx.compose.animation.EnterTransition
import androidx.compose.animation.ExitTransition
import androidx.compose.animation.core.SpringSpec
import androidx.compose.animation.core.VisibilityThreshold
import androidx.compose.animation.core.CubicBezierEasing
import androidx.compose.animation.core.spring
import androidx.compose.animation.core.tween
import androidx.compose.animation.expandVertically
import androidx.compose.animation.fadeIn
import androidx.compose.animation.fadeOut
import androidx.compose.animation.shrinkVertically
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.ColumnScope
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.shape.CornerBasedShape
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.runtime.Composable
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.unit.IntSize
import androidx.compose.ui.unit.dp
import androidx.compose.ui.draw.drawWithCache
import androidx.compose.ui.geometry.CornerRadius
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.drawscope.Stroke
import io.github.neoruaa.glasmio.core.GlasmioTheme
import io.github.neoruaa.glasmio.core.LocalGlassAppearance
import io.github.neoruaa.glasmio.ui.GlasmioGroupedList

/**
 * iOS 原生动画的参数。iOS 17 起系统动画基本都是弹簧，SwiftUI 用“时长 + 回弹”描述：
 * 刚度 = (2π / 时长)²，阻尼比 = 1 − 回弹。这里按同样的换算给 Compose 用。
 */
object IosMotion {
    /** 2π / 时长 的平方 */
    private fun stiffness(durationSec: Float): Float {
        val w = (2 * Math.PI / durationSec).toFloat()
        return w * w
    }

    /** .smooth：0.5 秒、无回弹（系统默认动画） */
    fun <T> smooth(visibilityThreshold: T? = null): SpringSpec<T> =
        spring(dampingRatio = 1f, stiffness = stiffness(0.5f), visibilityThreshold = visibilityThreshold)

    /** .snappy：0.5 秒、少量回弹（按钮、标签栏收起展开） */
    fun <T> snappy(visibilityThreshold: T? = null): SpringSpec<T> =
        spring(dampingRatio = 0.85f, stiffness = stiffness(0.5f), visibilityThreshold = visibilityThreshold)

    /** 表格插入/删除行：约 0.35 秒、无回弹 */
    fun <T> row(visibilityThreshold: T? = null): SpringSpec<T> =
        spring(dampingRatio = 1f, stiffness = stiffness(0.35f), visibilityThreshold = visibilityThreshold)

    /** UIKit 推入/返回的曲线 */
    val pushEasing = CubicBezierEasing(0.32f, 0.72f, 0f, 1f)
    const val PUSH_MILLIS = 450

    /** 分组列表里展开的行：空间跟着弹簧打开，内容稍晚一点淡入（和 UITableView 的 .automatic 一样） */
    val rowEnter: EnterTransition =
        expandVertically(row(IntSize.VisibilityThreshold), expandFrom = Alignment.Top) + fadeIn(tween(220, delayMillis = 60))
    val rowExit: ExitTransition =
        shrinkVertically(row(IntSize.VisibilityThreshold), shrinkTowards = Alignment.Top) + fadeOut(tween(150))
}

/** 分组卡片里随开关出现/消失的行，用 iOS 表格插入/删除行的动画。 */
@Composable
fun ColumnScope.Reveal(visible: Boolean, content: @Composable ColumnScope.() -> Unit) {
    AnimatedVisibility(visible = visible, enter = IosMotion.rowEnter, exit = IosMotion.rowExit) {
        Column(Modifier.fillMaxWidth()) { content() }
    }
}

/**
 * 分组卡片的圆角，大小和 Glasmio 分组列表一致。
 * 用标准圆角矩形，不用它那种连续曲率的圆角：那是一条自由曲线，GPU 每帧都要先把它细分或画成遮罩再裁剪，
 * 屏幕上几十个（卡片、小图标、开关、分段）加起来比画内容还费；标准圆角 GPU 直接就能算，肉眼看不出差别。
 */
private val GroupShape = RoundedCornerShape(26.dp)

/**
 * 大卡片用的轻量玻璃：半透明着色让背景颜色透过来，顶上一层淡淡的光泽，边缘一圈渐变亮边当玻璃高光。
 * 完整的液态玻璃（实时取背景、模糊、边缘折射、内阴影）每帧都要在整块卡片上跑着色器，
 * 好几张大卡片一起滚动就会掉帧；背景本身是平滑的光斑，模糊和折射在大面积上几乎看不出来，
 * 所以大卡片用这种画法；跟着列表滚的小按钮见 [GlassTile]，浮着的底栏、顶栏和对话框才是完整的液态玻璃（iOS 也是这样分的）。
 * 透明度跟着“玻璃透明度”设置走。
 */
@Composable
fun Modifier.glassCard(shape: CornerBasedShape = GroupShape): Modifier {
    val dark = GlasmioTheme.colors.isDark
    val diffusion = LocalGlassAppearance.current.resolvedGlassDiffusion
    // 背景是照片时卡片至少有六成实：里面的字压在照片上也要看得清
    val least = if (BackgroundImage.on) 0.60f else 0f
    val fill = if (dark) Color(0xFF1C1C1E).copy(alpha = (0.28f + 0.42f * diffusion).coerceAtLeast(least))
        else Color.White.copy(alpha = (0.30f + 0.45f * diffusion).coerceAtLeast(least))
    val sheenTop = if (dark) 0.06f else 0.28f
    val rimTop = if (dark) 0.30f else 0.95f
    val rimBottom = if (dark) 0.10f else 0.50f
    return this.drawWithCache {
        val r = CornerRadius(shape.topStart.toPx(size, this))
        val sheen = Brush.verticalGradient(
            0f to Color.White.copy(alpha = sheenTop),
            (120.dp.toPx() / size.height.coerceAtLeast(1f)).coerceIn(0.05f, 0.6f) to Color.White.copy(alpha = 0f),
        )
        val rim = Brush.linearGradient(
            0f to Color.White.copy(alpha = rimTop),
            0.3f to Color.White.copy(alpha = rimTop * 0.22f),
            0.75f to Color.White.copy(alpha = rimBottom * 0.2f),
            1f to Color.White.copy(alpha = rimBottom),
            start = Offset.Zero,
            end = Offset(size.width * 0.5f, size.height),
        )
        val stroke = Stroke(width = 1.dp.toPx())
        onDrawBehind {
            drawRoundRect(fill, cornerRadius = r)
            drawRoundRect(sheen, cornerRadius = r)
            drawRoundRect(rim, cornerRadius = r, style = stroke)
        }
    }
}

/** 分组卡片：轻量玻璃底，里面还是 iOS 分组列表的行和分隔线。 */
@Composable
fun GlassGroup(modifier: Modifier = Modifier, content: @Composable ColumnScope.() -> Unit) {
    GlasmioGroupedList(
        modifier = modifier.fillMaxWidth().glassCard(GroupShape).clip(GroupShape),
        framed = false,
        content = content,
    )
}
