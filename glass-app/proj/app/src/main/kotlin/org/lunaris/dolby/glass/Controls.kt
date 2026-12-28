/*
 * 跟着列表一起滚动的控件：场景块、预设、卡片里的圆钮、滑杆。
 *
 * 真正的液态玻璃每次重画都要取背景、缩小、模糊、折射，一块要六七次离屏绘制，而且位置一动就得全部重来。
 * 滚动时屏幕上有五六块，光它们每帧就多出四十几次离屏绘制，是滑动掉帧的大头。它们后面只有平滑的背景光，
 * 模糊和折射看不出来，所以这里直接画：提亮的背景、外面一道细边、里面一圈亮边。
 * 真玻璃只留给浮在内容上面的底栏、顶栏和对话框，以及按住时的开关和滑杆（苹果的指南也是这么分的）。
 *
 * 滑杆的尺寸、手势和按住时的透镜按 Glasmio 的 GlasmioSlider 做（Apache License 2.0，
 * Copyright 2026 NEORUAA and Glasmio contributors，https://github.com/NEORUAA/Glasmio），
 * 改动：静止时滑块是普通的白色圆块，按住才开透镜；轨道直接画，不裁剪。
 */
package org.lunaris.dolby.glass

import android.graphics.BlurMaskFilter
import android.os.Build
import androidx.compose.foundation.clickable
import androidx.compose.foundation.gestures.awaitEachGesture
import androidx.compose.foundation.gestures.awaitFirstDown
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.BoxScope
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.RowScope
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.progressSemantics
import androidx.compose.foundation.shape.CornerBasedShape
import androidx.compose.material3.LocalContentColor
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.ProvideTextStyle
import androidx.compose.runtime.Composable
import androidx.compose.runtime.CompositionLocalProvider
import androidx.compose.runtime.derivedStateOf
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableFloatStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.rememberCoroutineScope
import androidx.compose.runtime.rememberUpdatedState
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.alpha
import androidx.compose.ui.draw.drawBehind
import androidx.compose.ui.draw.drawWithCache
import androidx.compose.ui.geometry.CornerRadius
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.geometry.Rect
import androidx.compose.ui.geometry.RoundRect
import androidx.compose.ui.geometry.Size
import androidx.compose.ui.graphics.BlendMode
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.Path
import androidx.compose.ui.graphics.drawscope.DrawScope
import androidx.compose.ui.graphics.drawscope.Stroke
import androidx.compose.ui.graphics.drawscope.clipPath
import androidx.compose.ui.graphics.drawscope.drawIntoCanvas
import androidx.compose.ui.graphics.graphicsLayer
import androidx.compose.ui.graphics.layer.CompositingStrategy
import androidx.compose.ui.graphics.layer.drawLayer
import androidx.compose.ui.graphics.nativeCanvas
import androidx.compose.ui.graphics.toArgb
import androidx.compose.ui.input.pointer.pointerInput
import androidx.compose.ui.layout.layout
import androidx.compose.ui.platform.LocalLayoutDirection
import androidx.compose.ui.semantics.Role
import androidx.compose.ui.semantics.disabled
import androidx.compose.ui.semantics.semantics
import androidx.compose.ui.semantics.setProgress
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.Constraints
import androidx.compose.ui.unit.Dp
import androidx.compose.ui.unit.IntOffset
import androidx.compose.ui.unit.IntSize
import androidx.compose.ui.unit.LayoutDirection
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import com.kyant.shapes.Capsule
import io.github.neoruaa.glasmio.core.GlasmioTheme
import io.github.neoruaa.glasmio.core.LocalGlassAppearance
import io.github.neoruaa.glasmio.core.LocalGlassColors
import io.github.neoruaa.glasmio.glass.DampedDragAnimation as LensMotion
import io.github.neoruaa.glasmio.glass.InteractiveHighlight
import io.github.neoruaa.glasmio.glass.LocalGlassBackdrop
import io.github.neoruaa.glasmio.glass.NativeControlLensStyle
import io.github.neoruaa.glasmio.glass.PressHighlightRenderer
import io.github.neoruaa.glasmio.glass.applyGlassDragScale
import io.github.neoruaa.glasmio.glass.awaitHorizontalControlGesture
import io.github.neoruaa.glasmio.glass.nativeControlLens
import io.github.neoruaa.glasmio.glass.render.backdrops.layerBackdrop
import io.github.neoruaa.glasmio.glass.render.backdrops.rememberCombinedBackdrop
import io.github.neoruaa.glasmio.glass.render.backdrops.rememberLayerBackdrop
import io.github.neoruaa.glasmio.glass.render.drawPlainBackdrop
import kotlin.math.roundToInt

/** 玻璃按钮的底：[prominent] 给了就是实色；[window] 用在卡片上，里面透出来的是背景光，不是卡片 */
@Composable
private fun Modifier.tileGlass(shape: CornerBasedShape, prominent: Color?, window: Boolean): Modifier {
    val dark = GlasmioTheme.colors.isDark
    val lift = glassLift(dark)
    val frost = glassFrost(dark, LocalGlassAppearance.current.resolvedGlassDiffusion)
    return this.then(if (window && prominent == null) Modifier.ambientWindow(shape) else Modifier).drawWithCache {
        val r = shape.topStart.toPx(size, this).coerceAtMost(size.minDimension / 2f)
        val line = 0.65.dp.toPx()
        val ring = 1.5.dp.toPx()
        // 边缘：外面一道细暗边（两侧最深），里面一圈亮边（上下最亮）
        val edge = Color.Black.let { k -> Brush.verticalGradient(0f to k.copy(alpha = if (dark) 0.10f else 0.16f), 0.5f to k.copy(alpha = if (dark) 0.55f else 0.34f), 1f to k.copy(alpha = if (dark) 0.14f else 0.20f)) }
        val shine = Color.White.let { w -> Brush.verticalGradient(0f to w.copy(alpha = 0.24f), 0.35f to w.copy(alpha = 0.05f), 0.65f to w.copy(alpha = 0.05f), 1f to w.copy(alpha = 0.24f)) }
        onDrawBehind {
            if (prominent != null) drawRoundRect(prominent, cornerRadius = CornerRadius(r))
            else {
                drawRoundRect(lift, cornerRadius = CornerRadius(r), blendMode = BlendMode.Plus)
                if (frost.alpha > 0f) drawRoundRect(frost, cornerRadius = CornerRadius(r))
            }
            ringRect(shine, r, ring, -ring / 2f)
            ringRect(edge, r, line, line / 2f)
        }
    }
}

/** 玻璃把后面的背景提亮这么多：直接加上去，颜色还是那个颜色，不会像盖一层白那样发灰 */
private fun glassLift(dark: Boolean): Color = when {
    UiStyle.music -> if (dark) Color(0xFF221722) else Color(0xFF202020)
    else -> if (dark) Color(0xFF1D1D1D) else Color(0xFF141414)
}

/** “玻璃透明度”调低时多出来的磨砂：浅色发白，深色发灰。默认风格的底色本来就是灰白，不用加 */
private fun glassFrost(dark: Boolean, diffusion: Float): Color = when {
    !UiStyle.music -> Color.Transparent
    dark -> Color(0xFF1F1F1F).copy(alpha = ((diffusion - 0.5f) * 0.96f).coerceIn(0f, 1f))
    else -> Color.White.copy(alpha = 0.45f * diffusion)
}

/** 实色也透一点背景：Apple Music 风格下玻璃调得越透，浅色时越深一点，深色时越亮一点 */
@Composable
private fun Color.throughGlass(): Color {
    if (!UiStyle.music) return this
    val clear = 1f - 0.5f * LocalGlassAppearance.current.resolvedGlassDiffusion
    val shift = if (GlasmioTheme.colors.isDark) floatArrayOf(0f, 0.019f, 0.017f) else floatArrayOf(-0.055f, -0.027f, -0.039f)
    return copy(red = (red + shift[0] * clear).coerceIn(0f, 1f), green = (green + shift[1] * clear).coerceIn(0f, 1f), blue = (blue + shift[2] * clear).coerceIn(0f, 1f))
}

/** 手指按下的地方亮开 */
private fun DrawScope.pressGlow(renderer: PressHighlightRenderer, press: InteractiveHighlight, radius: Float, dark: Boolean, tint: Color?) {
    val shape = Path().apply { addRoundRect(RoundRect(Rect(Offset.Zero, size), CornerRadius(radius.coerceAtMost(size.minDimension / 2f)))) }
    clipPath(shape) {
        if (Build.VERSION.SDK_INT >= 36) {
            renderer.draw(this, press.glowProgress, press.highlightPosition(size), isDark = dark, tint = tint, dissipationProgress = press.dissipationProgress)
        } else drawRect(Color.White.copy(alpha = 0.18f * press.glowProgress.coerceIn(0f, 1f)))
    }
}

/** 沿着边画一圈；[grow] 正数往外扩，负数往里收 */
private fun DrawScope.ringRect(brush: Brush, radius: Float, width: Float, grow: Float) = drawRoundRect(
    brush, topLeft = Offset(-grow, -grow), size = Size(size.width + 2 * grow, size.height + 2 * grow),
    cornerRadius = CornerRadius((radius + grow).coerceAtLeast(0f)), style = Stroke(width),
)

/**
 * 跟着内容滚动的玻璃按钮。按住时和液态玻璃一样鼓起来、从手指处亮开，用的是库里同一套弹簧和发光算法；
 * 它们只在按住和松开的那一小会儿画，平时和滚动时没有开销。
 */
@Composable
fun GlassTile(
    onClick: () -> Unit,
    modifier: Modifier = Modifier,
    shape: CornerBasedShape = CapsuleShape,
    prominent: Color? = null,
    enabled: Boolean = true,
    window: Boolean = false,
    content: @Composable BoxScope.() -> Unit,
) {
    val scope = rememberCoroutineScope()
    val press = remember(scope) { InteractiveHighlight(scope) }
    val glow = remember { PressHighlightRenderer() }
    val dark = GlasmioTheme.colors.isDark
    val solid = prominent?.throughGlass()
    val ink = when {
        !enabled -> if (dark) Color(0xFF404040) else Color(0xFFBFBFBF)
        prominent != null -> Color.White
        else -> GlasmioTheme.colors.content
    }
    Box(
        modifier
            .graphicsLayer { applyGlassDragScale(press.pressProgress, press.offset, nativeButtonLift = true) }
            .tileGlass(shape, solid, window)
            .drawBehind { if (press.glowProgress > 0f) pressGlow(glow, press, shape.topStart.toPx(size, this), dark, solid) }
            .clickable(null, indication = null, enabled = enabled, role = Role.Button, onClick = onClick)
            .then(if (enabled) press.gestureModifier else Modifier),
        contentAlignment = Alignment.Center,
    ) {
        CompositionLocalProvider(LocalContentColor provides ink, LocalGlassColors provides GlasmioTheme.colors.copy(content = ink)) { content() }
    }
}

/** 一行字的胶囊按钮：预设、切换段数、重启 */
@Composable
fun GlassChip(
    onClick: () -> Unit,
    modifier: Modifier = Modifier,
    prominent: Boolean = false,
    enabled: Boolean = true,
    height: Dp = 34.dp,
    content: @Composable RowScope.() -> Unit,
) {
    GlassTile(onClick, modifier.height(height), CapsuleShape, if (prominent && enabled) GlasmioTheme.colors.prominentContainer.copy(alpha = 1f) else null, enabled) {
        Row(Modifier.padding(horizontal = 12.dp), Arrangement.spacedBy(4.dp), Alignment.CenterVertically) {
            ProvideTextStyle(MaterialTheme.typography.labelLarge.copy(fontSize = 17.sp, lineHeight = 18.sp, letterSpacing = GlasmioTheme.letterSpacing(0.sp), fontWeight = FontWeight(510))) { content() }
        }
    }
}

/** 卡片里的圆钮 */
@Composable
fun GlassRound(onClick: () -> Unit, modifier: Modifier = Modifier, enabled: Boolean = true, content: @Composable BoxScope.() -> Unit) =
    GlassTile(onClick, modifier.size(44.dp), CapsuleShape, enabled = enabled, window = true, content = content)

private val ThumbWidth = 37.dp
private val ThumbHeight = 24.dp

/**
 * 滑杆：轨道 6dp，滑块 37×24dp。静止时滑块是白色圆块加一点阴影，按住变成放大的玻璃透镜，松手收回。
 * 拖动时的值由这里先显示，[onValueChange] 每次变化都报，松手或点一下再报一次 [onValueChangeFinished]。
 */
@Composable
fun LiquidSlider(
    value: Float,
    onValueChange: (Float) -> Unit,
    modifier: Modifier = Modifier,
    valueRange: ClosedFloatingPointRange<Float> = 0f..1f,
    enabled: Boolean = true,
    onValueChangeFinished: (() -> Unit)? = null,
) {
    val colors = GlasmioTheme.colors
    val accent = colors.accent
    val dark = colors.isDark
    val trackColor = if (dark) Color(0xFF787880).copy(alpha = 0.36f) else Color(0xFF787878).copy(alpha = 0.20f)
    val lens = LocalGlassAppearance.current.usesRefraction
    val ltr = LocalLayoutDirection.current == LayoutDirection.Ltr
    val start = valueRange.start
    val span = valueRange.endInclusive - start
    val now by rememberUpdatedState(value.coerceIn(valueRange))
    val change by rememberUpdatedState(onValueChange)
    val finished by rememberUpdatedState(onValueChangeFinished)
    var dragged by remember(valueRange, enabled) { mutableFloatStateOf(Float.NaN) }
    fun shown() = if (dragged.isNaN()) now else dragged
    fun fraction() = (shown() - start) / span
    val scope = rememberCoroutineScope()
    val motion = remember(scope, valueRange, enabled) {
        LensMotion(
            scope, value.coerceIn(valueRange), valueRange, span / 1000f, initialScale = 1f, pressedScale = 1.5f,
            onDragStarted = {}, onDragStopped = {}, onDrag = { _, _ -> }, lensStyle = NativeControlLensStyle.SliderThumb,
        )
    }
    val lifted by remember(motion, lens) { derivedStateOf { lens && motion.pressProgress > 0.0001f } }
    val track = rememberLayerBackdrop()

    Box(
        modifier
            .fillMaxWidth()
            .height(40.dp)
            .progressSemantics(shown(), valueRange)
            .semantics {
                if (!enabled) disabled()
                setProgress { v ->
                    val target = v.coerceIn(valueRange)
                    if (!enabled || !v.isFinite() || target == shown()) false else { change(target); finished?.invoke(); true }
                }
            }
            .pointerInput(enabled, valueRange, motion) {
                if (!enabled) return@pointerInput
                val thumb = ThumbWidth.toPx()
                fun at(x: Float): Float {
                    val f = ((x - thumb / 2f) / (size.width - thumb).coerceAtLeast(1f)).coerceIn(0f, 1f)
                    return start + span * if (ltr) f else 1f - f
                }
                awaitEachGesture {
                    val down = awaitFirstDown()
                    motion.press()
                    try {
                        awaitHorizontalControlGesture(
                            down,
                            onTap = { val v = at(it.position.x); if (v != now) change(v); finished?.invoke() },
                            onDrag = { _, position, _ -> val v = at(position.x); if (v != dragged) { dragged = v; change(v) } },
                        )
                    } finally {
                        if (!dragged.isNaN()) { finished?.invoke(); dragged = Float.NaN }
                        motion.release()
                    }
                }
            },
        contentAlignment = Alignment.CenterStart,
    ) {
        Box(
            Modifier
                .then(if (lifted) Modifier.layerBackdrop(track, reuseContent = true) else Modifier)
                .fillMaxWidth()
                .height(6.dp)
                .drawBehind {
                    val r = CornerRadius(size.height / 2f)
                    drawRoundRect(trackColor, cornerRadius = r)
                    val w = size.width * fraction()
                    if (w > 0f) drawRoundRect(accent, topLeft = Offset(if (ltr) 0f else size.width - w, 0f), size = Size(w, size.height), cornerRadius = r)
                },
        )
        val glass = rememberCombinedBackdrop(LocalGlassBackdrop.current, track)
        Box(
            Modifier
                .fillMaxWidth()
                .height(ThumbHeight)
                .alpha(if (enabled) 1f else 0.45f)
                // 滑块的位置和按住时的大小都在排布时才读，拖动不重组
                .layout { m, c ->
                    val w = ThumbWidth.roundToPx(); val h = c.maxHeight
                    val grow = if (lifted) 1f + 0.55f * motion.pressProgress else 1f
                    val p = m.measure(Constraints.fixed((w * grow).roundToInt().coerceAtLeast(1), (h * grow).roundToInt().coerceAtLeast(1)))
                    layout(c.maxWidth, h) { p.placeRelativeWithLayer((((c.maxWidth - w) * fraction()).roundToInt()) - (p.width - w) / 2, (h - p.height) / 2) }
                }
                .then(
                    if (lifted) Modifier.drawPlainBackdrop(
                        backdrop = glass,
                        shape = { Capsule() },
                        effects = { nativeControlLens(NativeControlLensStyle.SliderThumb, motion.pressProgress, isDark = dark, tint = accent) },
                    ) else Modifier.restingThumb(),
                ),
        )
    }
}

/** 静止的滑块：白色圆块，下面一点柔和的阴影（阴影只画一次，存成图） */
private fun Modifier.restingThumb(): Modifier = drawWithCache {
    val blur = 7.dp.toPx()
    val pad = (blur * 2f).roundToInt()
    val shadow = obtainGraphicsLayer().apply {
        compositingStrategy = CompositingStrategy.Offscreen
        topLeft = IntOffset(-pad, -pad)
    }
    shadow.record(this, layoutDirection, IntSize(size.width.roundToInt() + 2 * pad, size.height.roundToInt() + 2 * pad)) {
        drawIntoCanvas {
            val paint = android.graphics.Paint(android.graphics.Paint.ANTI_ALIAS_FLAG).apply { color = Color.Black.copy(alpha = 0.13f).toArgb(); maskFilter = BlurMaskFilter(blur, BlurMaskFilter.Blur.NORMAL) }
            val h = this@drawWithCache.size.height; val y = pad + 2.dp.toPx()
            it.nativeCanvas.drawRoundRect(pad.toFloat(), y, pad + this@drawWithCache.size.width, y + h, h / 2f, h / 2f, paint)
        }
    }
    onDrawBehind {
        drawLayer(shadow)
        drawRoundRect(Color.White, cornerRadius = CornerRadius(size.height / 2f))
    }
}
