/*
 * 底部液态玻璃 Dock。
 *
 * 拖动选中块、选中块里图标变主色、按下放大、拖动按速度拉伸、透镜色散这一套交互，
 * 移植自 Kyant0/Backdrop（原 AndroidLiquidGlass）示例里的 LiquidBottomTabs / DampedDragAnimation /
 * InteractiveHighlight，许可为 Apache License 2.0：
 *   Copyright 2025 Kyant0
 *   https://github.com/Kyant0/AndroidLiquidGlass
 * 改动：换用 Glasmio 自带的 Backdrop 分支；加了右侧独立圆钮、随滚动收起成小圆钮、再点当前页回顶部、
 * 触感反馈；去掉了对 kotlin.time / awaitFrame 的依赖。
 */
package org.lunaris.dolby.glass

import android.os.SystemClock
import androidx.compose.animation.core.Animatable
import androidx.compose.animation.core.EaseOut
import androidx.compose.animation.core.VectorConverter
import androidx.compose.animation.core.VisibilityThreshold
import androidx.compose.animation.core.spring
import androidx.compose.foundation.MutatorMutex
import androidx.compose.foundation.clickable
import androidx.compose.foundation.gestures.awaitEachGesture
import androidx.compose.foundation.gestures.awaitFirstDown
import androidx.compose.foundation.interaction.MutableInteractionSource
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.BoxWithConstraints
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxHeight
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.width
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.CompositionLocalProvider
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.derivedStateOf
import androidx.compose.runtime.getValue
import androidx.compose.runtime.remember
import androidx.compose.runtime.rememberCoroutineScope
import androidx.compose.runtime.rememberUpdatedState
import androidx.compose.runtime.snapshotFlow
import androidx.compose.runtime.staticCompositionLocalOf
import androidx.compose.runtime.withFrameNanos
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.alpha
import androidx.compose.ui.draw.clip
import androidx.compose.ui.draw.drawWithContent
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.graphics.BlendMode
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.ColorFilter
import androidx.compose.ui.graphics.CompositingStrategy
import androidx.compose.ui.graphics.graphicsLayer
import androidx.compose.ui.input.pointer.AwaitPointerEventScope
import androidx.compose.ui.input.pointer.PointerEventPass
import androidx.compose.ui.input.pointer.PointerId
import androidx.compose.ui.input.pointer.PointerInputChange
import androidx.compose.ui.input.pointer.PointerInputScope
import androidx.compose.ui.input.pointer.changedToUpIgnoreConsumed
import androidx.compose.ui.input.pointer.pointerInput
import androidx.compose.ui.input.pointer.positionChange
import androidx.compose.ui.input.pointer.util.VelocityTracker
import androidx.compose.ui.platform.LocalDensity
import androidx.compose.ui.semantics.Role
import androidx.compose.ui.semantics.clearAndSetSemantics
import androidx.compose.ui.layout.layout
import androidx.compose.ui.semantics.contentDescription
import androidx.compose.ui.semantics.selected
import androidx.compose.ui.semantics.semantics
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.IntSize
import androidx.compose.ui.unit.constrainWidth
import androidx.compose.ui.unit.dp
import androidx.compose.ui.util.fastCoerceIn
import androidx.compose.ui.util.fastFirstOrNull
import androidx.compose.ui.util.fastRoundToInt
import androidx.compose.ui.util.lerp
import com.kyant.capsule.ContinuousCapsule
import io.github.neoruaa.glasmio.core.GlasmioTheme
import io.github.neoruaa.glasmio.core.IosTypography
import io.github.neoruaa.glasmio.glass.render.Backdrop
import io.github.neoruaa.glasmio.glass.render.backdrops.layerBackdrop
import io.github.neoruaa.glasmio.glass.render.backdrops.rememberCombinedBackdrop
import io.github.neoruaa.glasmio.glass.render.backdrops.rememberLayerBackdrop
import io.github.neoruaa.glasmio.glass.render.drawBackdrop
import io.github.neoruaa.glasmio.glass.render.effects.blur
import io.github.neoruaa.glasmio.glass.render.effects.lens
import io.github.neoruaa.glasmio.glass.render.effects.vibrancy
import io.github.neoruaa.glasmio.glass.render.highlight.Highlight
import io.github.neoruaa.glasmio.glass.render.shadow.InnerShadow
import io.github.neoruaa.glasmio.glass.render.shadow.Shadow
import io.github.neoruaa.glasmio.icons.SfIcon
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.flow.drop
import kotlinx.coroutines.flow.filter
import kotlinx.coroutines.flow.first
import kotlinx.coroutines.launch
import kotlin.math.abs
import kotlin.math.sign

/** 一个标签：图标用 SF Symbols 名字 */
class DockTab<T>(val key: T, val label: String, val symbol: String)

/** Dock 的尺寸：标签栏、右侧圆钮都是这个高度 */
val DockHeight = 64.dp
private val IndicatorHeight = 56.dp

private val LocalDockTabScale = staticCompositionLocalOf { { 1f } }

/**
 * @param compact 0 = 展开，1 = 收成左下角一个小圆钮（只显示当前页图标），中间值是收起动画的进度
 */
@Composable
fun <T> LiquidDock(
    tabs: List<DockTab<T>>,
    selected: T,
    onSelect: (T) -> Unit,
    onReselect: (T) -> Unit,
    trailingSymbol: String,
    trailingDescription: String,
    onTrailing: () -> Unit,
    compact: () -> Float,
    onExpand: () -> Unit,
    backdrop: Backdrop,
    modifier: Modifier = Modifier,
) {
    val dark = GlasmioTheme.colors.isDark
    val accent = GlasmioTheme.colors.accent
    val content = GlasmioTheme.colors.content
    // 玻璃底色跟着“玻璃透明度”走：越通透越淡
    val diffusion = io.github.neoruaa.glasmio.core.LocalGlassAppearance.current.resolvedGlassDiffusion
    val container = if (dark) Color(0xFF121212).copy(alpha = 0.25f + 0.35f * diffusion)
        else Color(0xFFFAFAFA).copy(alpha = 0.25f + 0.35f * diffusion)

    Row(modifier.height(DockHeight), verticalAlignment = Alignment.CenterVertically) {
        DockBar(
            tabs = tabs, selected = selected, onSelect = onSelect, onReselect = onReselect,
            compact = compact, onExpand = onExpand, backdrop = backdrop,
            accent = accent, content = content, container = container, dark = dark,
            modifier = Modifier.weight(1f),
        )
        Spacer(Modifier.width(BottomBarMetrics.gap))
        DockButton(trailingSymbol, trailingDescription, onTrailing, backdrop, container, content)
    }
}

/**
 * 收起时宽度从整条缩到一个圆（靠左）。只在测量阶段读进度：动画每帧只重新量这一个节点，
 * 不重组；里面的图标文字按整条宽度排好就不再动（见 [fixedWidth]）。
 */
private fun Modifier.collapsingWidth(compact: () -> Float): Modifier = layout { measurable, constraints ->
    val w = barWidth(constraints.maxWidth.toFloat(), DockHeight.toPx(), compact()).fastRoundToInt()
    val placeable = measurable.measure(constraints.copy(minWidth = w, maxWidth = w))
    layout(w, placeable.height) { placeable.place(0, 0) }
}

private fun barWidth(full: Float, circle: Float, compact: Float): Float =
    if (compact <= 0f) full else lerp(full, circle, EaseOut.transform(compact.fastCoerceIn(0f, 1f)))

/** 不管外面给多宽，都按 [width] 像素排、靠左放；多出来的由外面裁掉 */
private fun Modifier.fixedWidth(width: Int): Modifier = layout { measurable, constraints ->
    val placeable = measurable.measure(constraints.copy(minWidth = width, maxWidth = width))
    layout(constraints.constrainWidth(width), placeable.height) { placeable.place(0, 0) }
}

@Composable
private fun <T> DockBar(
    tabs: List<DockTab<T>>,
    selected: T,
    onSelect: (T) -> Unit,
    onReselect: (T) -> Unit,
    compact: () -> Float,
    onExpand: () -> Unit,
    backdrop: Backdrop,
    accent: Color,
    content: Color,
    container: Color,
    dark: Boolean,
    modifier: Modifier = Modifier,
) {
    val count = tabs.size.coerceAtLeast(1)
    val selectedIndex = tabs.indexOfFirst { it.key == selected }.coerceAtLeast(0)
    val tabsBackdrop = rememberLayerBackdrop()
    val haptic = rememberHaptics()
    val onSelectNow by rememberUpdatedState(onSelect)
    val onReselectNow by rememberUpdatedState(onReselect)
    val tabsNow by rememberUpdatedState(tabs)
    val selectedNow by rememberUpdatedState(selected)

    // 只在跨过这两个点时才重组一次，动画中间各帧不重组
    val collapsed by remember(compact) { derivedStateOf { compact() > 0.5f } }
    val gone by remember(compact) { derivedStateOf { compact() > 0.999f } }

    BoxWithConstraints(modifier.height(DockHeight), contentAlignment = Alignment.CenterStart) {
        val density = LocalDensity.current
        val tabWidth = with(density) { (constraints.maxWidth.toFloat() - 8.dp.toPx()) / count }
        val scope = rememberCoroutineScope()

        // 拖到边上时整条栏跟着手指被拉出去一点（带阻尼）
        val offsetAnimation = remember { Animatable(0f) }
        val maxW = constraints.maxWidth.toFloat().coerceAtLeast(1f)
        val panelOffset by remember(density, maxW) {
            derivedStateOf {
                val f = (offsetAnimation.value / maxW).fastCoerceIn(-1f, 1f)
                with(density) { 4.dp.toPx() * f.sign * EaseOut.transform(abs(f)) }
            }
        }

        val dragTotal = remember { floatArrayOf(0f) }
        val drag = remember(scope, count) {
            DampedDragAnimation(
                animationScope = scope,
                initialValue = selectedIndex.toFloat(),
                valueRange = 0f..(count - 1).toFloat().coerceAtLeast(0.001f),
                visibilityThreshold = 0.001f,
                initialScale = 1f,
                pressedScale = 78f / 56f,
                onDragStarted = { dragTotal[0] = 0f },
                onDragStopped = {
                    val target = targetValue.fastRoundToInt().fastCoerceIn(0, count - 1)
                    animateToValue(target.toFloat())
                    scope.launch { offsetAnimation.animateTo(0f, spring(1f, 300f, 0.5f)) }
                    val key = tabsNow.getOrNull(target)?.key ?: return@DampedDragAnimation
                    if (key == selectedNow && abs(dragTotal[0]) < with(density) { 8.dp.toPx() }) onReselectNow(key)
                    else if (key != selectedNow) onSelectNow(key)
                },
                onDrag = { _, amount ->
                    dragTotal[0] += amount.x
                    val before = targetValue.fastRoundToInt()
                    updateValue((targetValue + amount.x / tabWidth).fastCoerceIn(0f, (count - 1).toFloat()))
                    if (targetValue.fastRoundToInt() != before) haptic.tick()
                    scope.launch { offsetAnimation.snapTo(offsetAnimation.value + amount.x) }
                },
            )
        }
        // 外面切了页（点标签、代码切页）：选中块滑过去
        LaunchedEffect(selectedIndex, drag) {
            if (abs(drag.targetValue - selectedIndex) > 0.01f) drag.animateToValue(selectedIndex.toFloat())
        }

        val highlight = remember(scope) {
            InteractiveHighlight(scope) { size, _ ->
                Offset((drag.value + 0.5f) * tabWidth + panelOffset, size.height / 2f)
            }
        }

        // 标签在前半程就淡完，后半程当前页图标淡入，宽度变窄时不会看到半截文字
        // 图标文字互不重叠，逐个调透明度就行（ModulateAlpha）：不用离屏缓冲，动画开头也不会闪一帧
        val tabsAlpha = { (1f - 2f * compact()).fastCoerceIn(0f, 1f) }
        val iconAlpha = { (2f * compact() - 1f).fastCoerceIn(0f, 1f) }
        val innerWidth = (constraints.maxWidth - with(density) { 8.dp.roundToPx() }).coerceAtLeast(0)
        val current = tabs.getOrNull(selectedIndex)
        val expandTap = Modifier.clickable(
            interactionSource = remember { MutableInteractionSource() }, indication = null,
            role = Role.Button, onClick = { haptic.tick(); onExpand() },
        ).semantics { contentDescription = current?.label.orEmpty() }

        // 底：整条玻璃栏 + 普通颜色的图标文字
        Box(
            Modifier
                .collapsingWidth(compact)
                .graphicsLayer { translationX = panelOffset }
                .drawBackdrop(
                    backdrop = backdrop,
                    shape = { ContinuousCapsule },
                    effects = {
                        vibrancy()
                        blur(8.dp.toPx())
                        lens(24.dp.toPx(), 24.dp.toPx())
                    },
                    layerBlock = {
                        val s = lerp(1f, 1f + 16.dp.toPx() / size.width, drag.pressProgress)
                        scaleX = s; scaleY = s
                    },
                    onDrawSurface = { drawRect(container) },
                )
                .then(highlight.modifier)
                .height(DockHeight)
                .padding(4.dp)
                .clip(ContinuousCapsule)
                .then(if (collapsed) expandTap else Modifier),
        ) {
            Row(
                Modifier
                    .fixedWidth(innerWidth)
                    .fillMaxHeight()
                    .graphicsLayer { alpha = tabsAlpha(); compositingStrategy = CompositingStrategy.ModulateAlpha }
                    .then(if (collapsed) Modifier.clearAndSetSemantics {} else Modifier),
            ) {
                tabs.forEach { t ->
                    DockTabItem(t, content, selected = t.key == selected, onClick = if (collapsed) null else ({
                        if (t.key == selectedNow) onReselectNow(t.key)
                        else { haptic.tick(); onSelectNow(t.key) }
                    }))
                }
            }
            // 收起后：只剩当前页图标（主色）
            Box(
                Modifier.fillMaxHeight().width(DockHeight - 8.dp).graphicsLayer { alpha = iconAlpha(); compositingStrategy = CompositingStrategy.ModulateAlpha },
                contentAlignment = Alignment.Center,
            ) {
                SfIcon(current?.symbol ?: "", null, tint = accent, size = 24.dp)
            }
        }

        // 收成圆钮以后，下面两层（主色图标的录制层、选中块）都看不见，整个不画
        if (gone) return@BoxWithConstraints

        // 主色那份图标：自己不显示，只录进 tabsBackdrop，选中块透过它看到主色图标
        CompositionLocalProvider(LocalDockTabScale provides { lerp(1f, 1.2f, drag.pressProgress) }) {
            Row(
                Modifier
                    .clearAndSetSemantics {}
                    .alpha(0f)
                    .layerBackdrop(tabsBackdrop)
                    .graphicsLayer { translationX = panelOffset }
                    .drawBackdrop(
                        backdrop = backdrop,
                        shape = { ContinuousCapsule },
                        effects = {
                            val p = drag.pressProgress
                            vibrancy()
                            blur(8.dp.toPx())
                            lens(24.dp.toPx() * p, 24.dp.toPx() * p)
                        },
                        highlight = { Highlight.Default.copy(alpha = drag.pressProgress) },
                        onDrawSurface = { drawRect(container) },
                    )
                    .height(IndicatorHeight)
                    .fillMaxWidth()
                    .padding(horizontal = 4.dp)
                    .graphicsLayer(colorFilter = ColorFilter.tint(accent)),
                verticalAlignment = Alignment.CenterVertically,
            ) {
                tabs.forEach { t -> DockTabItem(t, content, selected = false, onClick = null) }
            }
        }

        // 选中块：可以按住左右拖，松手吸附到最近的标签；按下时放大、透镜折射带色散
        Box(
            Modifier
                .padding(horizontal = 4.dp)
                .graphicsLayer {
                    // 收起途中被变窄的右边缘推着往左走，不会露到底栏外面
                    val edge = barWidth(maxW, DockHeight.toPx(), compact()) - 8.dp.toPx() - tabWidth
                    translationX = (drag.value * tabWidth).coerceAtMost(edge.coerceAtLeast(0f)) + panelOffset
                    alpha = tabsAlpha()
                }
                .then(if (collapsed) Modifier else highlight.gestureModifier.then(drag.modifier))
                .drawBackdrop(
                    backdrop = rememberCombinedBackdrop(backdrop, tabsBackdrop),
                    shape = { ContinuousCapsule },
                    effects = {
                        val p = drag.pressProgress
                        lens(10.dp.toPx() * p, 14.dp.toPx() * p, chromaticAberration = true)
                    },
                    highlight = { Highlight.Default.copy(alpha = drag.pressProgress) },
                    shadow = { Shadow(alpha = drag.pressProgress) },
                    innerShadow = { InnerShadow(radius = 8.dp * drag.pressProgress, alpha = drag.pressProgress) },
                    layerBlock = {
                        scaleX = drag.scaleX
                        scaleY = drag.scaleY
                        val v = drag.velocity / 10f
                        scaleX /= 1f - (v * 0.75f).fastCoerceIn(-0.2f, 0.2f)
                        scaleY *= 1f - (v * 0.25f).fastCoerceIn(-0.2f, 0.2f)
                    },
                    onDrawSurface = {
                        val p = drag.pressProgress
                        drawRect(if (dark) Color.White.copy(0.1f) else Color.Black.copy(0.1f), alpha = 1f - p)
                        drawRect(Color.Black.copy(alpha = 0.03f * p))
                    },
                )
                .height(IndicatorHeight)
                .fillMaxWidth(1f / count),
        )
    }
}

@Composable
private fun <T> androidx.compose.foundation.layout.RowScope.DockTabItem(t: DockTab<T>, color: Color, selected: Boolean, onClick: (() -> Unit)?) {
    val scale = LocalDockTabScale.current
    Column(
        Modifier
            .clip(ContinuousCapsule)
            .then(
                if (onClick != null) Modifier.clickable(
                    interactionSource = null, indication = null, role = Role.Tab, onClick = onClick,
                ).semantics { this.selected = selected } else Modifier,
            )
            .fillMaxHeight()
            .weight(1f)
            .graphicsLayer { val s = scale(); scaleX = s; scaleY = s },
        verticalArrangement = Arrangement.spacedBy(2.dp, Alignment.CenterVertically),
        horizontalAlignment = Alignment.CenterHorizontally,
    ) {
        SfIcon(t.symbol, null, tint = color, size = 24.dp)
        Text(t.label, style = IosTypography.caption2, color = color, maxLines = 1, overflow = TextOverflow.Clip)
    }
}

/** 右侧独立圆钮：同一种玻璃，按下有放大和光斑 */
@Composable
private fun DockButton(
    symbol: String,
    description: String,
    onClick: () -> Unit,
    backdrop: Backdrop,
    container: Color,
    content: Color,
) {
    val scope = rememberCoroutineScope()
    val press = remember { Animatable(0f) }
    val highlight = remember(scope) { InteractiveHighlight(scope) }
    Box(
        Modifier
            .size(DockHeight)
            .semantics { contentDescription = description }
            .then(highlight.gestureModifier)
            .pointerInput(Unit) {
                awaitEachGesture {
                    awaitFirstDown(false)
                    scope.launch { press.animateTo(1f, spring(0.6f, 400f, 0.001f)) }
                    do {
                        val e = awaitPointerEvent()
                    } while (e.changes.any { it.pressed })
                    scope.launch { press.animateTo(0f, spring(0.5f, 300f, 0.001f)) }
                }
            }
            .clickable(interactionSource = null, indication = null, role = Role.Button, onClick = onClick)
            .drawBackdrop(
                backdrop = backdrop,
                shape = { ContinuousCapsule },
                effects = {
                    vibrancy()
                    blur(8.dp.toPx())
                    lens(18.dp.toPx(), 18.dp.toPx())
                },
                layerBlock = {
                    val s = lerp(1f, 1.12f, press.value)
                    scaleX = s; scaleY = s
                },
                onDrawSurface = { drawRect(container) },
            )
            .then(highlight.modifier),
        contentAlignment = Alignment.Center,
    ) {
        SfIcon(symbol, null, tint = content, size = BottomBarMetrics.iconSize)
    }
}

// ---------------------------------------------------------------------------------------------
// 以下两段移植自 Backdrop 示例（Apache-2.0）：带阻尼的拖动动画、按压光斑

class DampedDragAnimation(
    private val animationScope: CoroutineScope,
    val initialValue: Float,
    val valueRange: ClosedFloatingPointRange<Float>,
    val visibilityThreshold: Float,
    val initialScale: Float,
    val pressedScale: Float,
    val onDragStarted: DampedDragAnimation.(position: Offset) -> Unit,
    val onDragStopped: DampedDragAnimation.() -> Unit,
    val onDrag: DampedDragAnimation.(size: IntSize, dragAmount: Offset) -> Unit,
) {
    private val valueSpec = spring(1f, 1000f, visibilityThreshold)
    private val velocitySpec = spring(0.5f, 300f, visibilityThreshold * 10f)
    private val pressSpec = spring(1f, 1000f, 0.001f)
    private val scaleXSpec = spring(0.6f, 250f, 0.001f)
    private val scaleYSpec = spring(0.7f, 250f, 0.001f)

    private val valueAnimation = Animatable(initialValue, visibilityThreshold)
    private val velocityAnimation = Animatable(0f, 5f)
    private val pressAnimation = Animatable(0f, 0.001f)
    private val scaleXAnimation = Animatable(initialScale, 0.001f)
    private val scaleYAnimation = Animatable(initialScale, 0.001f)
    private val mutex = MutatorMutex()
    private val velocityTracker = VelocityTracker()

    val value: Float get() = valueAnimation.value
    val targetValue: Float get() = valueAnimation.targetValue
    val pressProgress: Float get() = pressAnimation.value
    val scaleX: Float get() = scaleXAnimation.value
    val scaleY: Float get() = scaleYAnimation.value
    val velocity: Float get() = velocityAnimation.value

    val modifier: Modifier = Modifier.pointerInput(Unit) {
        inspectDragGestures(
            onDragStart = { down -> onDragStarted(down.position); press() },
            onDragEnd = { onDragStopped(); release() },
            onDragCancel = { onDragStopped(); release() },
        ) { _, amount -> onDrag(size, amount) }
    }

    fun press() {
        velocityTracker.resetTracking()
        animationScope.launch {
            launch { pressAnimation.animateTo(1f, pressSpec) }
            launch { scaleXAnimation.animateTo(pressedScale, scaleXSpec) }
            launch { scaleYAnimation.animateTo(pressedScale, scaleYSpec) }
        }
    }

    fun release() {
        animationScope.launch {
            withFrameNanos { }
            if (value != targetValue) {
                val threshold = (valueRange.endInclusive - valueRange.start) * 0.025f
                snapshotFlow { valueAnimation.value }
                    .filter { abs(it - valueAnimation.targetValue) < threshold }
                    .first()
            }
            launch { pressAnimation.animateTo(0f, pressSpec) }
            launch { scaleXAnimation.animateTo(initialScale, scaleXSpec) }
            launch { scaleYAnimation.animateTo(initialScale, scaleYSpec) }
        }
    }

    fun updateValue(value: Float) {
        val t = value.coerceIn(valueRange)
        animationScope.launch { valueAnimation.animateTo(t, valueSpec) { updateVelocity() } }
    }

    fun animateToValue(value: Float) {
        animationScope.launch {
            mutex.mutate {
                press()
                val t = value.coerceIn(valueRange)
                launch { valueAnimation.animateTo(t, valueSpec) }
                if (velocity != 0f) launch { velocityAnimation.animateTo(0f, velocitySpec) }
                release()
            }
        }
    }

    private fun updateVelocity() {
        velocityTracker.addPosition(SystemClock.uptimeMillis(), Offset(value, 0f))
        val v = velocityTracker.calculateVelocity().x / (valueRange.endInclusive - valueRange.start)
        animationScope.launch { velocityAnimation.animateTo(v, velocitySpec) }
    }
}

/** 按住时玻璃上跟着手指的一团柔光（原版用 RuntimeShader，这里用径向渐变，效果相同、不挑系统版本） */
class InteractiveHighlight(
    val animationScope: CoroutineScope,
    val position: (size: androidx.compose.ui.geometry.Size, offset: Offset) -> Offset = { _, o -> o },
) {
    private val pressSpec = spring(0.5f, 300f, 0.001f)
    private val positionSpec = spring(0.5f, 300f, Offset.VisibilityThreshold)
    private val pressAnimation = Animatable(0f, 0.001f)
    private val positionAnimation = Animatable(Offset.Zero, Offset.VectorConverter, Offset.VisibilityThreshold)
    private var startPosition = Offset.Zero

    val modifier: Modifier = Modifier.drawWithContent {
        val p = pressAnimation.value
        if (p > 0f) {
            drawRect(Color.White.copy(0.08f * p), blendMode = BlendMode.Plus)
            val pos = position(size, positionAnimation.value)
            val c = Offset(pos.x.fastCoerceIn(0f, size.width), pos.y.fastCoerceIn(0f, size.height))
            val r = size.minDimension * 1.5f
            drawRect(
                Brush.radialGradient(
                    0f to Color.White.copy(0.15f * p), 0.5f to Color.White.copy(0.15f * p), 1f to Color.Transparent,
                    center = c, radius = r,
                ),
                blendMode = BlendMode.Plus,
            )
        }
        drawContent()
    }

    val gestureModifier: Modifier = Modifier.pointerInput(animationScope) {
        inspectDragGestures(
            onDragStart = { down ->
                startPosition = down.position
                animationScope.launch {
                    launch { pressAnimation.animateTo(1f, pressSpec) }
                    launch { positionAnimation.snapTo(startPosition) }
                }
            },
            onDragEnd = { settle() },
            onDragCancel = { settle() },
        ) { change, _ -> animationScope.launch { positionAnimation.snapTo(change.position) } }
    }

    private fun settle() {
        animationScope.launch {
            launch { pressAnimation.animateTo(0f, pressSpec) }
            launch { positionAnimation.animateTo(startPosition, positionSpec) }
        }
    }
}

/** 不消费事件地观察拖动：别的手势（点按）照常收到 */
suspend fun PointerInputScope.inspectDragGestures(
    onDragStart: (down: PointerInputChange) -> Unit = {},
    onDragEnd: (change: PointerInputChange) -> Unit = {},
    onDragCancel: () -> Unit = {},
    onDrag: (change: PointerInputChange, dragAmount: Offset) -> Unit,
) {
    awaitEachGesture {
        val initialDown = awaitFirstDown(false, PointerEventPass.Initial)
        val down = awaitFirstDown(false)
        onDragStart(down)
        onDrag(initialDown, Offset.Zero)
        val up = dragUntilUp(initialDown.id) { onDrag(it, it.positionChange()) }
        if (up == null) onDragCancel() else onDragEnd(up)
    }
}

private suspend inline fun AwaitPointerEventScope.dragUntilUp(
    pointerId: PointerId,
    onDrag: (PointerInputChange) -> Unit,
): PointerInputChange? {
    if (currentEvent.changes.fastFirstOrNull { it.id == pointerId }?.pressed != true) return null
    var pointer = pointerId
    while (true) {
        val change = awaitDragOrUp(pointer) ?: return null
        if (change.isConsumed) return null
        if (change.changedToUpIgnoreConsumed()) return change
        onDrag(change)
        pointer = change.id
    }
}

private suspend inline fun AwaitPointerEventScope.awaitDragOrUp(pointerId: PointerId): PointerInputChange? {
    var pointer = pointerId
    while (true) {
        val event = awaitPointerEvent()
        val e = event.changes.fastFirstOrNull { it.id == pointer } ?: return null
        if (e.changedToUpIgnoreConsumed()) {
            val other = event.changes.fastFirstOrNull { it.pressed } ?: return e
            pointer = other.id
        } else if (e.previousPosition != e.position) {
            return e
        }
    }
}
