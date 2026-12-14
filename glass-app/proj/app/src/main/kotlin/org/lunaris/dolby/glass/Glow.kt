package org.lunaris.dolby.glass

import android.content.Context
import android.graphics.BlurMaskFilter
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.setValue
import androidx.compose.runtime.staticCompositionLocalOf
import androidx.compose.ui.Modifier
import androidx.compose.ui.composed
import androidx.compose.ui.layout.layout
import androidx.compose.ui.draw.drawBehind
import androidx.compose.ui.draw.drawWithCache
import androidx.compose.ui.graphics.layer.drawLayer
import androidx.compose.ui.draw.drawWithContent
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.Path
import androidx.compose.ui.graphics.Shape
import androidx.compose.ui.graphics.addOutline
import androidx.compose.ui.graphics.asAndroidPath
import androidx.compose.ui.graphics.nativeCanvas
import androidx.compose.ui.graphics.drawscope.Stroke
import androidx.compose.ui.graphics.drawscope.clipPath
import androidx.compose.ui.graphics.drawscope.drawIntoCanvas
import androidx.compose.ui.graphics.toArgb
import androidx.compose.ui.unit.dp
import io.github.neoruaa.glasmio.core.GlasmioTheme

/**
 * 液态玻璃柔光：0 关，100 最强，默认 40。首页“外观”里和透明度一起调，改了立刻作用到所有按钮。
 */
class GlowState(context: Context) {
    private val prefs = context.getSharedPreferences("glass_ui", Context.MODE_PRIVATE)
    var value by mutableIntStateOf(prefs.getInt(KEY, DEFAULT).coerceIn(0, 100))
    fun commit() { prefs.edit().putInt(KEY, value.coerceIn(0, 100)).apply() }

    companion object {
        const val KEY = "glass_glow"
        const val DEFAULT = 40
    }
}

val LocalGlow = staticCompositionLocalOf<GlowState?> { null }

/** 按钮常用形状 */
val CapsuleShape: Shape = RoundedCornerShape(percent = 50)
val GlowCircle: Shape = CircleShape

/**
 * 给按钮加液态玻璃柔光（iOS 风格：光从上方来）：
 * - 外圈：沿形状向外晕开的一圈柔光。深色模式是淡淡的白光（[tint] 给了就用它，比如选中时的蓝），
 *   浅色模式白光看不出来，改成向下的柔和投影，像玻璃浮在页面上。
 * - 高光：顶部一道由亮到透明的边缘光，再加一层很淡的内部反光。
 * 强度跟着 [LocalGlow]；0 时什么都不画。[enabled] 为 false（按钮不可用）时减半。
 */
fun Modifier.glassGlow(shape: Shape, tint: Color? = null, enabled: Boolean = true): Modifier = composed {
    val glow = LocalGlow.current
    val k = ((glow?.value ?: GlowState.DEFAULT) / 100f) * (if (enabled) 1f else 0.5f)
    if (k <= 0f) return@composed this
    val dark = GlasmioTheme.colors.isDark
    this
        // 外圈光晕：模糊只在尺寸、强度、颜色变了时算一次，存在一块硬件图层里；
        // 滚动时直接贴这块缓存，不再每帧重新做模糊（以前每帧都模糊，按钮一多滚动就会掉帧）
        .drawWithCache {
            val outline = shape.createOutline(size, layoutDirection, this)
            val path = Path().apply { addOutline(outline) }
            val radius = (8 + 16 * k).dp.toPx()   // 最多 24dp，GlowBleed 留够
            val haloColor = when {
                tint != null -> tint.copy(alpha = ((if (dark) 0.90f else 0.65f) * k).coerceAtMost(1f))
                dark -> Color.White.copy(alpha = (0.38f * k).coerceAtMost(1f))
                else -> Color.Black.copy(alpha = (0.26f * k).coerceAtMost(1f))
            }
            val dy = if (tint == null && !dark) 5.dp.toPx() * k else 0f
            val pad = kotlin.math.ceil(radius * 1.5f + dy).toInt()
            val layer = obtainGraphicsLayer().apply {
                compositingStrategy = androidx.compose.ui.graphics.layer.CompositingStrategy.Offscreen
                topLeft = androidx.compose.ui.unit.IntOffset(-pad, -pad)
            }
            val layerSize = androidx.compose.ui.unit.IntSize(
                kotlin.math.ceil(size.width).toInt() + 2 * pad,
                kotlin.math.ceil(size.height).toInt() + 2 * pad,
            )
            layer.record(this, layoutDirection, layerSize) {
                drawIntoCanvas { canvas ->
                    val paint = android.graphics.Paint(android.graphics.Paint.ANTI_ALIAS_FLAG).apply {
                        color = haloColor.toArgb()
                        maskFilter = BlurMaskFilter(radius, BlurMaskFilter.Blur.NORMAL)
                    }
                    canvas.nativeCanvas.save()
                    canvas.nativeCanvas.translate(pad.toFloat(), pad + dy)
                    canvas.nativeCanvas.drawPath(path.asAndroidPath(), paint)
                    canvas.nativeCanvas.restore()
                }
            }
            onDrawBehind { drawLayer(layer) }
        }
        .drawWithContent {
            drawContent()
            val outline = shape.createOutline(size, layoutDirection, this)
            val path = Path().apply { addOutline(outline) }
            val top = if (dark) 0.80f else 1f
            // 内部反光：上半部分一层很淡的白
            clipPath(path) {
                drawRect(
                    Brush.verticalGradient(
                        0f to Color.White.copy(alpha = (if (dark) 0.16f else 0.34f) * k),
                        0.5f to Color.White.copy(alpha = 0f),
                    ),
                )
            }
            // 边缘光：顶部亮、往下渐隐，底部留一点反射光
            val w = (1f + 1f * k).dp.toPx()
            drawPath(
                path,
                Brush.verticalGradient(
                    0f to Color.White.copy(alpha = top * k),
                    0.45f to Color.White.copy(alpha = 0f),
                    0.85f to Color.White.copy(alpha = 0f),
                    1f to Color.White.copy(alpha = 0.30f * k),
                    startY = 0f, endY = size.height,
                ),
                style = Stroke(width = w),
            )
        }
}

/** 预览用：返回当前强度（0..1），给不用修饰的自定义绘制参考 */
@Composable
fun glowStrength(): Float = (LocalGlow.current?.value ?: GlowState.DEFAULT) / 100f

/** 柔光最远能画到控件外多少（光晕半径上限 + 阴影下移）。 */
val GlowBleed = 30.dp

/**
 * 横向滑动的一排按钮（LazyRow）会把内容裁在自己的矩形里，柔光被切成一块发白的方框。
 * 这里让这一排实际画布比占位大一圈（上下左右各 [bleed]），占位尺寸不变，
 * 再配合 contentPadding 加上同样的 bleed，按钮位置也不变，光晕就能完整淡出。
 */
fun Modifier.glowBleed(bleed: androidx.compose.ui.unit.Dp = GlowBleed): Modifier =
    this.then(Modifier.layout { measurable, c ->
        val p = bleed.roundToPx()
        val cc = androidx.compose.ui.unit.Constraints(
            minWidth = if (c.hasBoundedWidth) c.minWidth + 2 * p else c.minWidth,
            maxWidth = if (c.hasBoundedWidth) c.maxWidth + 2 * p else c.maxWidth,
            minHeight = c.minHeight,
            maxHeight = c.maxHeight,
        )
        val pl = measurable.measure(cc)
        val w = (pl.width - 2 * p).coerceAtLeast(0)
        val h = (pl.height - 2 * p).coerceAtLeast(0)
        layout(w, h) { pl.place(-p, -p) }
    })
