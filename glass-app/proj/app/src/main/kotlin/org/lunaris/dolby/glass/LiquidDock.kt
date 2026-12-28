/*
 * 底部液态玻璃 Dock。
 *
 * 玻璃本身（清透 / 标准材质、边缘折射和高光）、选中块按住时的透镜，
 * 用的是 Glasmio 自带的 navigationGlassBackground / nativeControlLens / GlassMaterialContext，
 * 接法参考它的 GlassBottomBar（Apache License 2.0，Copyright 2026 NEORUAA and Glasmio contributors，
 * https://github.com/NEORUAA/Glasmio）。
 * 拖动、按压的动画移植自 Kyant0/Backdrop（原 AndroidLiquidGlass）示例，许可为 Apache License 2.0：
 *   Copyright 2025 Kyant0
 *   https://github.com/Kyant0/AndroidLiquidGlass
 * 改动：整条栏都能按住拖动；加了随滚动收起成小圆钮、再点当前页回顶部、触感反馈；
 * 去掉了对 kotlin.time / awaitFrame 的依赖。
 * 观感参考 AM++（Zennmn/AM-plus-plus），没有使用它自己的代码。
 */
package org.lunaris.dolby.glass

import android.os.SystemClock
import androidx.compose.animation.core.Animatable
import androidx.compose.animation.core.EaseOut
import androidx.compose.animation.core.spring
import androidx.compose.foundation.MutatorMutex
import androidx.compose.foundation.gestures.awaitEachGesture
import androidx.compose.foundation.gestures.awaitFirstDown
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.BoxWithConstraints
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.fillMaxHeight
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.wrapContentWidth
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
import androidx.compose.ui.draw.drawWithContent
import androidx.compose.ui.geometry.CornerRadius
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.geometry.Rect
import androidx.compose.ui.geometry.RoundRect
import androidx.compose.ui.graphics.BlendMode
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.graphics.ClipOp
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.ColorFilter
import androidx.compose.ui.graphics.Path
import androidx.compose.ui.graphics.drawscope.clipPath
import androidx.compose.ui.graphics.graphicsLayer
import androidx.compose.ui.input.pointer.pointerInput
import androidx.compose.ui.input.pointer.util.VelocityTracker
import androidx.compose.ui.layout.layout
import androidx.compose.ui.platform.LocalDensity
import androidx.compose.ui.semantics.Role
import androidx.compose.ui.semantics.clearAndSetSemantics
import androidx.compose.ui.semantics.onClick
import androidx.compose.ui.semantics.role
import androidx.compose.ui.semantics.selected
import androidx.compose.ui.semantics.semantics
import androidx.compose.ui.unit.Constraints
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.compose.ui.util.fastCoerceIn
import androidx.compose.ui.util.fastRoundToInt
import androidx.compose.ui.util.lerp
import com.kyant.shapes.Capsule
import io.github.neoruaa.glasmio.core.GlassAppearance
import io.github.neoruaa.glasmio.core.GlasmioTheme
import io.github.neoruaa.glasmio.core.IosTypography
import io.github.neoruaa.glasmio.core.LocalGlassAppearance
import io.github.neoruaa.glasmio.glass.NativeControlLensStyle
import io.github.neoruaa.glasmio.glass.NavigationGlassMaterial
import io.github.neoruaa.glasmio.glass.nativeControlLens
import io.github.neoruaa.glasmio.glass.navigationGlassBackground
import io.github.neoruaa.glasmio.glass.rememberNavigationInnerShadows
import io.github.neoruaa.glasmio.glass.render.Backdrop
import io.github.neoruaa.glasmio.glass.render.backdrops.layerBackdrop
import io.github.neoruaa.glasmio.glass.render.backdrops.rememberCombinedBackdrop
import io.github.neoruaa.glasmio.glass.render.backdrops.rememberLayerBackdrop
import io.github.neoruaa.glasmio.glass.render.drawPlainBackdrop
import io.github.neoruaa.glasmio.glass.render.rememberGlassMaterialContext
import io.github.neoruaa.glasmio.icons.SfIcon
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.flow.filter
import kotlinx.coroutines.flow.first
import kotlinx.coroutines.launch
import kotlin.math.abs
import kotlin.math.sign

/** 一个标签：图标用 SF Symbols 名字 */
class DockTab<T>(val key: T, val label: String, val symbol: String)

/** 标签栏的高度，收起后的圆也是这个直径 */
val DockHeight = 56.dp
private val DockInset = 4.dp
/** 选中块按住时，长宽各长出这么多（iOS 标签栏的数值） */
private val LensGrow = 16.dp
private val DockShape = Capsule()

private val LocalDockTabScale = staticCompositionLocalOf { { 1f } }

/** 宽度在测量时才读，收起动画每帧只重新排布，不重组 */
private fun Modifier.widthPx(width: () -> Float): Modifier = layout { measurable, constraints ->
    val p = measurable.measure(Constraints.fixed(width().fastRoundToInt().coerceAtLeast(1), constraints.maxHeight))
    layout(p.width, p.height) { p.place(0, 0) }
}

/**
 * @param compact 0 = 展开，1 = 收成左下角一个小圆钮（只显示当前页图标），中间值是收起动画的进度
 */
@Composable
fun <T> LiquidDock(
    tabs: List<DockTab<T>>,
    selected: T,
    onSelect: (T) -> Unit,
    onReselect: (T) -> Unit,
    compact: () -> Float,
    onExpand: () -> Unit,
    backdrop: Backdrop,
    modifier: Modifier = Modifier,
) {
    // 底栏用自己的材质设置，不跟“玻璃透明度”。不开库里的“按背后明暗换黑白”：它要不停地把 GPU 画好的一小块读回来量亮度，
    // 每次都让界面停下来等，滑动时最明显；底栏后面有一层渐隐，亮度一直和页面一致，量了也不会变色
    val appearance = GlassAppearance(glassDiffusion = DockPrefs.diffusion / 100f)
    CompositionLocalProvider(LocalGlassAppearance provides appearance) {
        DockBar(tabs, selected, onSelect, onReselect, compact, onExpand, backdrop, appearance, modifier)
    }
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
    appearance: GlassAppearance,
    modifier: Modifier,
) {
    val count = tabs.size.coerceAtLeast(1)
    val selectedIndex = tabs.indexOfFirst { it.key == selected }.coerceAtLeast(0)
    val accent = GlasmioTheme.colors.accent
    val material = rememberGlassMaterialContext()
    val content = material.colors.content
    val panelBackdrop = rememberLayerBackdrop()
    val tabsBackdrop = rememberLayerBackdrop()
    val haptic = rememberHaptics()
    val onSelectNow by rememberUpdatedState(onSelect)
    val onReselectNow by rememberUpdatedState(onReselect)
    val onExpandNow by rememberUpdatedState(onExpand)
    val compactNow by rememberUpdatedState(compact)
    val tabsNow by rememberUpdatedState(tabs)
    val selectedIndexNow by rememberUpdatedState(selectedIndex)

    // 自己单独一层：收起展开、选中块滑动时只重录底栏，不连累整页
    BoxWithConstraints(modifier.height(DockHeight).graphicsLayer(), contentAlignment = Alignment.CenterStart) {
        val density = LocalDensity.current
        val scope = rememberCoroutineScope()
        val fullPx = constraints.maxWidth.toFloat().coerceAtLeast(1f)
        val heightPx = with(density) { DockHeight.toPx() }
        val insetPx = with(density) { DockInset.toPx() }
        val growPx = with(density) { LensGrow.toPx() }

        // 收起时：标签栏从整条缩成一个圆，靠左
        fun barWidth(): Float {
            val c = compactNow().fastCoerceIn(0f, 1f)
            return if (c <= 0f) fullPx else lerp(fullPx, heightPx, EaseOut.transform(c))
        }
        fun tabWidth(): Float = (barWidth() - insetPx * 2f) / count

        // 拖动时整条栏跟着手指被拉出去一点（带阻尼）
        val pull = remember { Animatable(0f) }
        fun panelOffset(): Float {
            val f = (pull.value / fullPx).fastCoerceIn(-1f, 1f)
            return insetPx * f.sign * EaseOut.transform(abs(f))
        }

        val drag = remember(scope, count) {
            DampedDragAnimation(scope, selectedIndex.toFloat(), 0f..(count - 1).toFloat().coerceAtLeast(0.001f), 0.001f)
        }
        // 外面切了页（代码切页）：选中块滑过去；手指还按着时听手指的
        LaunchedEffect(selectedIndex, drag) {
            if (!drag.isHeld && abs(drag.targetValue - selectedIndex) > 0.01f) drag.animateToValue(selectedIndex.toFloat())
        }

        fun panelScale(): Float = 1f + growPx / fullPx * drag.pressProgress
        // 选中块中心：跟着整条栏的按压放大一起走
        fun thumbCenter(): Float {
            val half = barWidth() / 2f
            return half + (insetPx + (drag.value + 0.5f) * tabWidth() - half) * panelScale() + panelOffset()
        }
        fun thumbScaleX(): Float = panelScale() / (1f - (drag.velocity / 10f * 0.75f).fastCoerceIn(-0.2f, 0.2f))
        fun thumbScaleY(): Float = panelScale() * (1f - (drag.velocity / 10f * 0.25f).fastCoerceIn(-0.2f, 0.2f))

        val highlight = remember(scope) { InteractiveHighlight(scope) { size -> Offset(thumbCenter(), size.height / 2f) } }

        val expandedAlpha = { (1f - compactNow()).fastCoerceIn(0f, 1f) }
        val collapsed by remember { derivedStateOf { compactNow() > 0.5f } }
        val thumbVisible by remember { derivedStateOf { compactNow() < 0.999f } }
        // 静止时选中块只是一层淡色底；动起来才开透镜，页面滚动时少跑几遍着色器
        val lensOn by remember(drag) { derivedStateOf { drag.isMoving && compactNow() < 0.05f } }

        // 整条栏的手势：点标签、按住任意位置拖动选中块、收起后点一下展开
        val gesture = Modifier.pointerInput(drag, fullPx) {
            awaitEachGesture {
                val down = awaitFirstDown()
                down.consume()
                val slop = viewConfiguration.touchSlop
                if (compactNow() > 0.5f) {
                    // 已收起：整个圆钮都是“展开”
                    while (true) {
                        val c = awaitPointerEvent().changes.firstOrNull { it.id == down.id } ?: return@awaitEachGesture
                        if (c.isConsumed || (c.position - down.position).getDistance() > slop * 2f) return@awaitEachGesture
                        if (!c.pressed) { c.consume(); haptic.tick(); onExpandNow(); return@awaitEachGesture }
                    }
                }
                val last = tabsNow.lastIndex
                fun at(x: Float) = ((x - insetPx) / tabWidth() - 0.5f)
                val pressed = at(down.position.x).fastRoundToInt().fastCoerceIn(0, last)
                // 选中块先滑到手指按的那一格，之后按手指的位移走
                val anchor = pressed - at(down.position.x)
                drag.press()
                highlight.press()
                drag.updateValue(pressed.toFloat())
                var moved = false
                var finished = false
                try {
                    while (true) {
                        val c = awaitPointerEvent().changes.firstOrNull { it.id == down.id } ?: break
                        if (c.isConsumed) break   // 系统收走了这次触摸（取消事件送来时就是已消费的）
                        val dx = c.position.x - down.position.x
                        if (!moved && abs(dx) > slop) moved = true
                        if (moved) {
                            val before = drag.targetValue.fastRoundToInt()
                            drag.updateValue(at(c.position.x) + anchor)
                            if (drag.targetValue.fastRoundToInt() != before) haptic.tick()
                            scope.launch { pull.snapTo(dx) }
                        }
                        c.consume()
                        if (!c.pressed) {
                            finished = true
                            val target = drag.targetValue.fastRoundToInt().fastCoerceIn(0, last)
                            drag.updateValue(target.toFloat())
                            val key = tabsNow[target].key
                            if (target != selectedIndexNow) { if (!moved) haptic.tick(); onSelectNow(key) }
                            else if (!moved) onReselectNow(key)
                            break
                        }
                    }
                } finally {
                    // 手势被打断（来电话、分屏）：回到当前页
                    if (!finished) drag.updateValue(selectedIndexNow.toFloat())
                    drag.release()
                    highlight.release()
                    scope.launch { pull.animateTo(0f, spring(1f, 300f, 0.5f)) }
                }
            }
        }

        Box(Modifier.fillMaxHeight().widthPx(::barWidth).then(gesture), contentAlignment = Alignment.CenterStart) {
            // 1. 玻璃板
            Box(
                Modifier
                    .fillMaxSize()
                    .graphicsLayer { translationX = panelOffset() }
                    .navigationGlassBackground(
                        backdrop = backdrop,
                        shape = { DockShape },
                        containerColor = material.colors.container,
                        navigationMaterial = true,
                        innerShadows = rememberNavigationInnerShadows(true, renderScale = 0.5f),
                        isDark = material.isDark,
                        layerBlock = { val s = panelScale(); scaleX = s; scaleY = s },
                        appearance = appearance,
                        exportedBackdrop = panelBackdrop.takeIf { lensOn },
                        material = if (DockPrefs.clear) NavigationGlassMaterial.Clear else null,
                        materialContext = material,
                    )
                    .then(highlight.modifier),
            )

            // 2. 静止的选中块
            if (thumbVisible && !lensOn) Box(
                Modifier
                    .graphicsLayer { translationX = thumbCenter() - tabWidth() / 2f; alpha = expandedAlpha() }
                    .height(DockHeight - DockInset * 2)
                    .widthPx(::tabWidth)
                    .drawWithContent {
                        drawRoundRect(dockIdleTint(material.isDark), cornerRadius = CornerRadius(size.height / 2f))
                    },
            )

            // 3. 图标和文字。选中块动起来时，它盖住的那部分交给透镜画，这里挖掉，免得重影
            val hole = remember { Path() }
            Box(
                Modifier
                    .fillMaxSize()
                    .drawWithContent {
                        if (!lensOn) drawContent() else {
                            val grow = growPx * drag.pressProgress
                            val w = (tabWidth() + grow) * thumbScaleX()
                            val h = (size.height - insetPx * 2f + grow) * thumbScaleY()
                            val c = Offset(thumbCenter(), size.height / 2f)
                            hole.rewind()
                            hole.addRoundRect(RoundRect(Rect(c.x - w / 2f, c.y - h / 2f, c.x + w / 2f, c.y + h / 2f), CornerRadius(h / 2f)))
                            clipPath(hole, ClipOp.Difference) { this@drawWithContent.drawContent() }
                        }
                    },
                contentAlignment = Alignment.CenterStart,
            ) {
                Row(
                    Modifier
                        .fillMaxSize()
                        .graphicsLayer {
                            translationX = panelOffset()
                            val s = panelScale(); scaleX = s; scaleY = s
                            alpha = expandedAlpha()
                        }
                        .padding(DockInset),
                    verticalAlignment = Alignment.CenterVertically,
                ) {
                    val lit = if (lensOn) -1 else selectedIndex
                    tabs.forEachIndexed { i, t ->
                        DockTabItem(
                            t, if (i == lit) accent else content,
                            if (collapsed) Modifier.clearAndSetSemantics {} else Modifier.semantics(mergeDescendants = true) {
                                role = Role.Tab
                                this.selected = i == selectedIndex
                                onClick { if (i == selectedIndex) onReselectNow(t.key) else onSelectNow(t.key); true }
                            },
                        )
                    }
                }
                // 收起后：只剩当前页图标（主色）
                val current = tabs.getOrNull(selectedIndex)
                Box(
                    Modifier
                        .size(DockHeight)
                        .graphicsLayer { alpha = compactNow().fastCoerceIn(0f, 1f) }
                        .then(
                            if (!collapsed) Modifier.clearAndSetSemantics {}
                            else Modifier.semantics(mergeDescendants = true) { role = Role.Tab; onClick(current?.label) { onExpandNow(); true } },
                        ),
                    contentAlignment = Alignment.Center,
                ) {
                    SfIcon(current?.symbol ?: "", current?.label, tint = accent, size = 24.dp)
                }
            }

            if (lensOn) {
                // 4. 主色那份图标：自己不显示，只录进 tabsBackdrop 给透镜用
                CompositionLocalProvider(LocalDockTabScale provides { lerp(1f, 1.16f, drag.pressProgress) }) {
                    Row(
                        Modifier
                            .clearAndSetSemantics {}
                            .fillMaxSize()
                            .alpha(0f)
                            .layerBackdrop(tabsBackdrop)
                            .graphicsLayer {
                                translationX = panelOffset()
                                val s = panelScale(); scaleX = s; scaleY = s
                            }
                            .padding(DockInset)
                            .graphicsLayer(colorFilter = ColorFilter.tint(accent)),
                        verticalAlignment = Alignment.CenterVertically,
                    ) {
                        tabs.forEach { t -> DockTabItem(t, content) }
                    }
                }
                // 5. 透镜：折射玻璃板和页面，里面的图标是主色、带色散
                Box(
                    Modifier
                        .graphicsLayer { translationX = thumbCenter() - tabWidth() / 2f }
                        .layout { measurable, constraints ->
                            val w = tabWidth().fastRoundToInt().coerceAtLeast(1)
                            val h = (constraints.maxHeight - insetPx * 2f).fastRoundToInt().coerceAtLeast(1)
                            val g = (growPx * drag.pressProgress).fastRoundToInt()
                            val p = measurable.measure(Constraints.fixed(w + g, h + g))
                            layout(w, h) { p.place(-g / 2, -g / 2) }
                        }
                        .drawPlainBackdrop(
                            backdrop = rememberCombinedBackdrop(backdrop, panelBackdrop),
                            shape = { DockShape },
                            effects = {
                                nativeControlLens(
                                    style = NativeControlLensStyle.TabBarIndicator,
                                    liftProgress = drag.pressProgress,
                                    isDark = material.isDark,
                                    liftedContent = tabsBackdrop,
                                )
                            },
                            layerBlock = { scaleX = thumbScaleX(); scaleY = thumbScaleY() },
                        ),
                )
            }
        }
    }
}

/** 静止选中块的淡色底，和透镜收回到底时的颜色一致，切换时不闪 */
private fun dockIdleTint(dark: Boolean): Color = Color.Black.copy(alpha = if (dark) 0.36f else 0.10f)

@Composable
private fun <T> androidx.compose.foundation.layout.RowScope.DockTabItem(t: DockTab<T>, color: Color, modifier: Modifier = Modifier) {
    val scale = LocalDockTabScale.current
    Column(
        modifier
            .fillMaxHeight()
            .weight(1f)
            .graphicsLayer { val s = scale(); scaleX = s; scaleY = s; clip = true },
        verticalArrangement = Arrangement.spacedBy(1.dp, Alignment.CenterVertically),
        horizontalAlignment = Alignment.CenterHorizontally,
    ) {
        SfIcon(t.symbol, null, tint = color, size = 23.dp)
        // 系统字号很大时，标签最多放大到 1.2 倍，不然会顶到图标；系统的标签栏也不跟着无限放大
        val k = LocalDensity.current.fontScale.let { if (it > 1.2f) 1.2f / it else 1f }
        // 宽度不设限：收起展开时每一格的宽度每帧都在变，跟着变的话五个标签每帧都要重新排字
        Text(
            t.label, style = IosTypography.caption2.copy(fontSize = 11.sp * k, lineHeight = 13.sp * k), color = color, maxLines = 1,
            modifier = Modifier.wrapContentWidth(unbounded = true),
        )
    }
}

// ---------------------------------------------------------------------------------------------
// 以下两段移植自 Backdrop 示例（Apache-2.0）：带阻尼的拖动动画、按压光斑

class DampedDragAnimation(
    private val animationScope: CoroutineScope,
    initialValue: Float,
    val valueRange: ClosedFloatingPointRange<Float>,
    visibilityThreshold: Float,
) {
    private val valueSpec = spring(1f, 1000f, visibilityThreshold)
    private val velocitySpec = spring(0.5f, 300f, visibilityThreshold * 10f)
    private val pressSpec = spring(1f, 1000f, 0.001f)
    private val liftSpec = spring(0.7f, 250f, 0.001f)

    private val valueAnimation = Animatable(initialValue, visibilityThreshold)
    private val velocityAnimation = Animatable(0f, 5f)
    private val pressAnimation = Animatable(0f, 0.001f)
    private val mutex = MutatorMutex()
    private val velocityTracker = VelocityTracker()

    val value: Float get() = valueAnimation.value
    val targetValue: Float get() = valueAnimation.targetValue
    val pressProgress: Float get() = pressAnimation.value
    val velocity: Float get() = velocityAnimation.value
    var isHeld = false
        private set
    /** 按着、在滑动、在变形，都算在动 */
    val isMoving: Boolean get() = pressAnimation.isRunning || valueAnimation.isRunning || velocityAnimation.isRunning || pressAnimation.value > 0.001f

    fun press() {
        isHeld = true
        velocityTracker.resetTracking()
        animationScope.launch { pressAnimation.animateTo(1f, liftSpec) }
    }

    fun release() {
        isHeld = false
        animationScope.launch {
            withFrameNanos { }
            if (value != targetValue) {
                val threshold = (valueRange.endInclusive - valueRange.start) * 0.025f
                snapshotFlow { valueAnimation.value }
                    .filter { abs(it - valueAnimation.targetValue) < threshold }
                    .first()
            }
            if (isHeld) return@launch
            pressAnimation.animateTo(0f, pressSpec)
        }
    }

    fun updateValue(value: Float) {
        val t = value.coerceIn(valueRange)
        animationScope.launch {
            valueAnimation.animateTo(t, valueSpec) { updateVelocity() }
            // 停下来了：速度归零，选中块从拉伸弹回原样（半路又换了目标的话，走不到这里）
            velocityTracker.resetTracking()
            velocityAnimation.animateTo(0f, velocitySpec)
        }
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

/** 按住时玻璃上跟着选中块的一团柔光（原版用 RuntimeShader，这里用径向渐变，效果相同、不挑系统版本） */
class InteractiveHighlight(
    private val animationScope: CoroutineScope,
    private val center: (size: androidx.compose.ui.geometry.Size) -> Offset,
) {
    private val pressSpec = spring(0.5f, 300f, 0.001f)
    private val pressAnimation = Animatable(0f, 0.001f)

    val modifier: Modifier = Modifier.drawWithContent {
        val p = pressAnimation.value
        if (p > 0f) {
            drawRect(Color.White.copy((0.08f * p).fastCoerceIn(0f, 1f)), blendMode = BlendMode.Plus)
            val pos = center(size)
            val c = Offset(pos.x.fastCoerceIn(0f, size.width), pos.y.fastCoerceIn(0f, size.height))
            val glow = Color.White.copy((0.15f * p).fastCoerceIn(0f, 1f))
            drawRect(
                Brush.radialGradient(0f to glow, 0.5f to glow, 1f to Color.Transparent, center = c, radius = size.minDimension * 1.5f),
                blendMode = BlendMode.Plus,
            )
        }
        drawContent()
    }

    fun press() { animationScope.launch { pressAnimation.animateTo(1f, pressSpec) } }
    fun release() { animationScope.launch { pressAnimation.animateTo(0f, pressSpec) } }
}
