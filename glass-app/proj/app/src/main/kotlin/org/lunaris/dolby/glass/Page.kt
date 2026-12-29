package org.lunaris.dolby.glass

import androidx.compose.animation.animateColorAsState
import androidx.compose.animation.core.tween
import androidx.compose.foundation.Canvas
import androidx.compose.foundation.ExperimentalFoundationApi
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.BoxScope
import androidx.compose.foundation.layout.PaddingValues
import androidx.compose.foundation.layout.RowScope
import androidx.compose.foundation.layout.WindowInsets
import androidx.compose.foundation.layout.WindowInsetsSides
import androidx.compose.foundation.layout.asPaddingValues
import androidx.compose.foundation.layout.captionBar
import androidx.compose.foundation.layout.fillMaxHeight
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.navigationBars
import androidx.compose.foundation.layout.offset
import androidx.compose.foundation.layout.only
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.safeDrawing
import androidx.compose.foundation.layout.statusBars
import androidx.compose.foundation.layout.union
import androidx.compose.foundation.layout.windowInsetsPadding
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.LazyListScope
import androidx.compose.foundation.lazy.LazyListState
import androidx.compose.foundation.lazy.layout.LazyLayoutCacheWindow
import androidx.compose.foundation.lazy.rememberLazyListState
import androidx.compose.foundation.shape.CornerBasedShape
import androidx.compose.material3.LocalContentColor
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.CompositionLocalProvider
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.State
import androidx.compose.runtime.derivedStateOf
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.staticCompositionLocalOf
import androidx.compose.runtime.withFrameNanos
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.alpha
import androidx.compose.ui.geometry.CornerRadius
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.geometry.Rect
import androidx.compose.ui.geometry.RoundRect
import androidx.compose.ui.geometry.Size
import androidx.compose.ui.graphics.BlendMode
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.CompositingStrategy
import androidx.compose.ui.graphics.Path
import androidx.compose.ui.graphics.TransformOrigin
import androidx.compose.ui.graphics.drawscope.ContentDrawScope
import androidx.compose.ui.graphics.drawscope.DrawScope
import androidx.compose.ui.graphics.drawscope.clipPath
import androidx.compose.ui.graphics.drawscope.scale
import androidx.compose.ui.graphics.drawscope.translate
import androidx.compose.ui.graphics.graphicsLayer
import androidx.compose.ui.graphics.layer.CompositingStrategy as LayerCompositing
import androidx.compose.ui.graphics.layer.GraphicsLayer
import androidx.compose.ui.graphics.layer.drawLayer
import androidx.compose.ui.graphics.rememberGraphicsLayer
import androidx.compose.ui.layout.LayoutCoordinates
import androidx.compose.ui.layout.layout
import androidx.compose.ui.layout.onPlaced
import androidx.compose.ui.node.DrawModifierNode
import androidx.compose.ui.node.GlobalPositionAwareModifierNode
import androidx.compose.ui.node.ModifierNodeElement
import androidx.compose.ui.node.invalidateDraw
import androidx.compose.ui.platform.InspectorInfo
import androidx.compose.ui.platform.LocalDensity
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.semantics.heading
import androidx.compose.ui.semantics.semantics
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.Constraints
import androidx.compose.ui.unit.Density
import androidx.compose.ui.unit.Dp
import androidx.compose.ui.unit.IntSize
import androidx.compose.ui.unit.dp
import io.github.neoruaa.glasmio.core.GlasmioTheme
import io.github.neoruaa.glasmio.core.IosPageHorizontalPadding
import io.github.neoruaa.glasmio.core.IosTypography
import io.github.neoruaa.glasmio.glass.GlasmioBackdropProvider
import io.github.neoruaa.glasmio.glass.LocalGlassBackdrop
import io.github.neoruaa.glasmio.glass.progressiveBlurBackdrop
import io.github.neoruaa.glasmio.glass.render.backdrops.layerBackdrop
import io.github.neoruaa.glasmio.glass.render.backdrops.rememberLayerBackdrop
import io.github.neoruaa.glasmio.glass.trackBackdropPosition
import io.github.neoruaa.glasmio.icons.SfIcon
import io.github.neoruaa.glasmio.icons.SfSymbol
import io.github.neoruaa.glasmio.scaffold.GlasmioOverscrollHost
import io.github.neoruaa.glasmio.scaffold.GlasmioVerticalScrollBar
import io.github.neoruaa.glasmio.scaffold.rememberGlasmioHeaderCollapseState
import io.github.neoruaa.glasmio.scaffold.rememberGlasmioHeaderScrollEdgeState
import io.github.neoruaa.glasmio.ui.GlasmioIconButton
import io.github.neoruaa.glasmio.ui.GlasmioTopBar
import kotlin.math.ceil
import org.lunaris.dolby.R

/**
 * 场景的颜色。每个场景一种，页面顶部的环境光、主页的声场图和选中的场景块用同一种，换场景时一起变。
 * [tile] 是选中的场景块：上面有白字，比 [glow] 深，对比度都在 4.5:1 以上（tests/contrast.py）。
 */
class SceneColor(val glow: Color, val side: Color, val tile: Color)

private val SceneColors = mapOf(
    0 to SceneColor(Color(0xFF5E5CE6), Color(0xFF0A84FF), Color(0xFF5E5CE6)),   // 动态
    1 to SceneColor(Color(0xFFAF52DE), Color(0xFF5856D6), Color(0xFF9A3FCB)),   // 电影/视频
    2 to SceneColor(Color(0xFFFF2D55), Color(0xFFFF9500), Color(0xFFDB1F47)),   // 音乐
    3 to SceneColor(Color(0xFF34C759), Color(0xFF30B0C7), Color(0xFF1C7F3A)),   // 游戏
    4 to SceneColor(Color(0xFF0A84FF), Color(0xFF32ADE6), Color(0xFF006BE0)),   // 工作
    5 to SceneColor(Color(0xFFFF9500), Color(0xFFFFCC00), Color(0xFFB85600)),   // 休闲
    6 to SceneColor(Color(0xFF7D5CFF), Color(0xFFFF6482), Color(0xFF6C48F0)),   // 氛围
)
private val PlainScene = SceneColor(Color(0xFF8E8E93), Color(0xFFAEAEB2), Color(0xFF6E6E73))

/** Apple Music 风格下主色就是场景色，不再另外分 */
@Composable
fun sceneColor(profile: Int, enabled: Boolean = true): SceneColor = when {
    !enabled -> PlainScene
    UiStyle.music -> GlasmioTheme.colors.accent.let { SceneColor(it, it, MusicStyle.tile) }
    else -> SceneColors[profile] ?: PlainScene
}

/** 环境光现在的两种颜色，换场景时慢慢过渡；只在绘制时读，不引起重组 */
class AmbientTint(val glow: State<Color>, val side: State<Color>)

val LocalAmbientTint = staticCompositionLocalOf<AmbientTint?> { null }

@Composable
fun rememberAmbientTint(profile: Int, enabled: Boolean): AmbientTint {
    val c = if (enabled) SceneColors[profile] ?: PlainScene else PlainScene
    val glow = animateColorAsState(c.glow, tween(600), label = "ambientGlow")
    val side = animateColorAsState(c.side, tween(600), label = "ambientSide")
    return remember(glow, side) { AmbientTint(glow, side) }
}

fun ambientBase(dark: Boolean): Color = if (UiStyle.music) musicBase(dark) else if (dark) Color(0xFF050507) else Color(0xFFF2F2F7)

/**
 * 页面的环境光。页面自己那层和玻璃控件取样的那层要画得一模一样。
 * 默认风格：场景色从顶上照下来，不到半屏就淡完，列表那一片是干净的底色，字好认。
 * 自己选了背景图就画图。
 */
private fun DrawScope.drawAmbient(dark: Boolean, music: Boolean, tint: AmbientTint?, page: Size) {
    if (BackgroundImage.on) { with(BackgroundImage) { drawPhoto(dark, ambientBase(dark), page) }; return }
    if (music) { drawMusicBlobs(dark, page); return }
    drawRect(ambientBase(dark), size = page)
    val glow = tint?.glow?.value ?: return
    val side = tint.side.value
    val r = page.width * 1.05f
    fun spot(x: Float, y: Float, radius: Float, c: Color, alpha: Float) {
        val center = Offset(page.width * x, page.width * y)
        drawCircle(
            Brush.radialGradient(0f to c.copy(alpha = alpha), 0.45f to c.copy(alpha = alpha * 0.45f), 1f to c.copy(alpha = 0f), center = center, radius = radius),
            radius, center,
        )
    }
    spot(0.22f, -0.05f, r, glow, if (dark) 0.42f else 0.26f)
    spot(0.95f, 0.10f, r * 0.8f, side, if (dark) 0.30f else 0.18f)
}

/**
 * 背景的缓存图层：整屏的渐变只在颜色变了、光斑动了时画一次，存成一张图。
 * 滚动时页面、顶栏和底栏后面的渐隐都直接贴这张图，不用每帧把几层整屏渐变重画好几遍。
 * 图按一半的长宽画，贴的时候由 GPU 放大：全是平滑过渡，看不出区别，光斑流动时每次重画的像素只有四分之一。
 * 由 [GlassHost] 持有，换标签时还是同一张，不用重新分配和重画。
 */
private val LocalAmbient = staticCompositionLocalOf<Ambient> { error("页面要放在 GlassHost 里") }

private class Ambient(val layer: GraphicsLayer) {
    /** 背景本来有多大（[layer] 自己的尺寸是缩小后的） */
    var size = Size.Zero
        private set

    /** [draw] 按原来的尺寸画；右边和下边多画一点，放大时最边上那列像素才不会和空白混在一起 */
    fun DrawScope.record(base: Color, draw: DrawScope.(Size) -> Unit) {
        val full = this@record.size
        this@Ambient.size = full
        val scale = if (BackgroundImage.on) 1f else AmbientScale   // 照片有细节，按原大小存
        layer.pivotOffset = Offset.Zero
        layer.scaleX = 1f / scale
        layer.scaleY = 1f / scale
        layer.record(IntSize(ceil(full.width * scale).toInt() + 1, ceil(full.height * scale).toInt() + 1)) {
            drawRect(base)
            scale(scale, Offset.Zero) { draw(full) }
        }
    }

    /** 背景铺满的那一块的坐标，[ambientWindow] 靠它算自己在背景上的位置 */
    var bounds: LayoutCoordinates? = null
}

private const val AmbientScale = 0.5f

/** 页面的背景。自己单独一层：光斑流动时只重录这一层 */
@Composable
fun AmbientBackground(modifier: Modifier = Modifier) {
    val ambient = LocalAmbient.current
    val dark = GlasmioTheme.colors.isDark
    val tint = LocalAmbientTint.current
    val music = UiStyle.music
    Canvas(modifier.fillMaxSize().graphicsLayer()) {
        with(ambient) { record(ambientBase(dark)) { full -> drawAmbient(dark, music, tint, full) } }
        drawLayer(ambient.layer)
    }
}

/**
 * 页面和它上面的玻璃控件的底座：背景的缓存图层，和给玻璃取样的背景。
 * 开关、滑杆按住时和对话框里的玻璃折射的是取样那一层；页面自己有背景，所以它不显示，
 * 也不缓存成图（缓存了的话看不见也会照样重画）。
 */
@Composable
fun GlassHost(modifier: Modifier = Modifier, content: @Composable BoxScope.() -> Unit) {
    val dark = GlasmioTheme.colors.isDark
    val tint = LocalAmbientTint.current
    val music = UiStyle.music
    val behind = rememberLayerBackdrop()
    val layer = rememberGraphicsLayer().apply { compositingStrategy = LayerCompositing.Offscreen }
    val ambient = remember(layer) { Ambient(layer) }
    Box(modifier.fillMaxSize().onPlaced { ambient.bounds = it }) {
        Canvas(Modifier.fillMaxSize().alpha(0f).layerBackdrop(behind).trackBackdropPosition(behind)) { drawAmbient(dark, music, tint, size) }
        CompositionLocalProvider(LocalAmbient provides ambient) {
            GlasmioBackdropProvider(behind) { content() }
        }
    }
}

/**
 * 在 [shape] 这块里露出后面的背景光（卡片上的玻璃按钮透出来的是背景，不是卡片）。
 * 贴的是缓存好的那张背景图，位置变了只重录按钮自己这一小层，没有离屏和模糊。外面要有自己的 graphicsLayer。
 */
@Composable
fun Modifier.ambientWindow(shape: CornerBasedShape): Modifier = this then AmbientWindowElement(LocalAmbient.current, shape)

private data class AmbientWindowElement(val ambient: Ambient, val shape: CornerBasedShape) : ModifierNodeElement<AmbientWindowNode>() {
    override fun create() = AmbientWindowNode(ambient, shape)
    override fun update(node: AmbientWindowNode) { node.ambient = ambient; node.shape = shape; node.invalidateDraw() }
    override fun InspectorInfo.inspectableProperties() { name = "ambientWindow" }
}

private class AmbientWindowNode(var ambient: Ambient, var shape: CornerBasedShape) : Modifier.Node(), DrawModifierNode, GlobalPositionAwareModifierNode {
    private var at = Offset.Zero
    private val outline = Path()

    override fun onGloballyPositioned(coordinates: LayoutCoordinates) {
        val host = ambient.bounds?.takeIf { it.isAttached } ?: return
        val p = host.localPositionOf(coordinates, Offset.Zero)
        if (p != at) { at = p; invalidateDraw() }
    }

    override fun ContentDrawScope.draw() {
        outline.rewind()
        outline.addRoundRect(RoundRect(Rect(Offset.Zero, size), CornerRadius(shape.topStart.toPx(size, this))))
        clipPath(outline) { translate(-at.x, -at.y) { drawLayer(ambient.layer) } }
        drawContent()
    }
}

/** 把页面背景按 [mask] 再盖一遍，内容就在那里淡出。只画这一条，不用把整屏内容先画到另一张图上 */
private fun DrawScope.drawVeil(ambient: Ambient, top: Float, mask: Brush) {
    translate(top = top) { drawLayer(ambient.layer) }
    drawRect(mask, blendMode = BlendMode.DstIn)
}

/**
 * 底栏后面的渐隐（iOS 26 的滚动边缘效果）：内容滚到底栏底下时淡出，底栏上的字才看得清，又还能透出一点、在玻璃边缘折射。
 */
@Composable
fun BoxScope.DockVeil() {
    val ambient = LocalAmbient.current
    val height = WindowInsets.navigationBars.asPaddingValues().calculateBottomPadding() + DockPrefs.bottom + DockHeight + 34.dp
    Canvas(
        Modifier.align(Alignment.BottomCenter).fillMaxWidth().height(height)
            .graphicsLayer { compositingStrategy = CompositingStrategy.Offscreen },
    ) {
        val dockTop = 34.dp.toPx() / size.height
        drawVeil(
            ambient, size.height - ambient.size.height,
            Brush.verticalGradient(0f to Color.Transparent, dockTop to Color.Black.copy(alpha = 0.55f), 1f to Color.Black.copy(alpha = 0.92f)),
        )
    }
}

/** 顶栏后面的渐隐：往上滚时内容在状态栏那里淡到四分之一，标题才看得清。[edge] 只改这一层的透明度，不重画 */
@Composable
private fun BoxScope.HeaderVeil(edge: State<Float>, top: Dp, height: Dp) {
    val ambient = LocalAmbient.current
    Canvas(
        Modifier.align(Alignment.TopCenter).fillMaxWidth().height(height)
            .graphicsLayer { compositingStrategy = CompositingStrategy.Offscreen; alpha = edge.value },
    ) {
        drawVeil(ambient, 0f, Brush.verticalGradient(listOf(Color.Black.copy(alpha = 0.75f), Color.Transparent), startY = top.toPx(), endY = size.height))
    }
}

/** 系统顶栏以下、放标题和按钮的那一条的高度 */
private val HeaderHeight = 62.dp

/**
 * 每一页的框架：大标题、往上翻之后的小标题、顶栏按钮和返回。
 * 尺寸、动画和 Glasmio 的 GlasmioPinnedPage 一样，自己搭是因为它在滚动时每帧都把整屏内容先画到另一张图上再盖回来，
 * 内容还要录两遍。这里内容只录一遍（[layerBackdrop] 的 reuseContent），顶栏的模糊、按钮的玻璃都取这一份。
 *
 * @param dock 这一页下面有没有底栏（推入的子页面没有）：有的话下面多留出底栏的位置
 */
@Composable
fun DolbyPage(
    title: String,
    listState: LazyListState = rememberPageListState(),
    dock: Boolean = true,
    onBack: (() -> Unit)? = null,
    actions: @Composable RowScope.() -> Unit = {},
    content: LazyListScope.() -> Unit,
) {
    val collapse = rememberGlasmioHeaderCollapseState(listState)
    val edge = rememberGlasmioHeaderScrollEdgeState(listState)
    val scrolled by remember(edge) { derivedStateOf { edge.value > 0f } }
    val headerInsets = WindowInsets.statusBars.union(WindowInsets.captionBar.only(WindowInsetsSides.Top))
    val headerTop = headerInsets.asPaddingValues().calculateTopPadding()
    val header = headerTop + HeaderHeight
    val bottom = 24.dp + if (dock) pageBottomPadding() else WindowInsets.navigationBars.asPaddingValues().calculateBottomPadding()
    val padding = remember(header, bottom) { PaddingValues(start = IosPageHorizontalPadding, top = header + 10.dp, end = IosPageHorizontalPadding, bottom = bottom) }
    val page = rememberLayerBackdrop()
    Box(Modifier.fillMaxSize()) {
        Box(Modifier.fillMaxSize().layerBackdrop(page, reuseContent = true).trackBackdropPosition(page)) {
            AmbientBackground()
            GlasmioOverscrollHost {
                LazyColumn(
                    state = listState,
                    modifier = Modifier.fillInSteps().windowInsetsPadding(WindowInsets.safeDrawing.only(WindowInsetsSides.Horizontal)),
                    contentPadding = padding,
                    verticalArrangement = Arrangement.spacedBy(10.dp),
                ) {
                    item(key = "title") { LargeTitle(title, collapse) }
                    content()
                }
            }
            HeaderVeil(edge, headerTop, header)
        }
        Box(Modifier.fillMaxWidth().height(header + 34.dp).progressiveBlurBackdrop(page, active = scrolled, alpha = { edge.value }))
        // 滚动条每帧都在动：单独一层，不连累整页重录
        GlasmioVerticalScrollBar(
            listState,
            Modifier.align(Alignment.CenterEnd).fillMaxHeight().windowInsetsPadding(WindowInsets.safeDrawing.only(WindowInsetsSides.Horizontal)).graphicsLayer(),
            trackPadding = PaddingValues(top = header + 10.dp, bottom = bottom),
        )
        CompositionLocalProvider(LocalGlassBackdrop provides page, LocalContentColor provides GlasmioTheme.colors.content) {
            GlasmioTopBar(
                title = title,
                modifier = Modifier.align(Alignment.TopCenter).fillMaxWidth().windowInsetsPadding(headerInsets),
                collapseProgressProvider = remember(collapse) { { collapse.value } },
                navigation = onBack?.let { back ->
                    { GlasmioIconButton(back) { SfIcon(SfSymbol.ChevronBack, stringResource(R.string.appearance_back), mirrored = true) } }
                },
                // 顶栏的圆钮大小是固定的，图标不跟着系统字号无限放大，不然会撑出圆圈
                actions = {
                    val d = LocalDensity.current
                    CompositionLocalProvider(LocalDensity provides Density(d.density, d.fontScale.coerceAtMost(1.15f))) { actions() }
                },
            )
        }
    }
}

/**
 * 刚打开的页面分三帧从上往下搭出来：头两帧列表只量上面三分之一、三分之二，下面的卡片还不创建。
 * 一整页的开关、滑杆一起创建要占住好几帧，底栏的选中块、推入动画会跟着顿一下；分开以后每帧都赶得上，整页还是一眨眼就齐。
 */
@Composable
private fun Modifier.fillInSteps(): Modifier {
    val step = remember { mutableIntStateOf(1) }
    LaunchedEffect(Unit) { while (step.intValue < FillSteps) withFrameNanos { step.intValue++ } }
    return layout { measurable, constraints ->
        val h = constraints.maxHeight
        val now = if (step.intValue >= FillSteps) h else h * step.intValue / FillSteps
        val p = measurable.measure(Constraints.fixed(constraints.maxWidth, now))
        layout(constraints.maxWidth, h) { p.place(0, 0) }
    }
}

private const val FillSteps = 3

/** 列表里的大标题，往上翻时淡出，换成顶栏的小标题 */
@Composable
private fun LargeTitle(title: String, collapse: State<Float>) {
    Text(
        title,
        style = IosTypography.largeTitle,
        fontWeight = FontWeight.Bold,
        color = GlasmioTheme.colors.content,
        modifier = Modifier
            .graphicsLayer {
                val c = collapse.value.coerceIn(0f, 1f)
                alpha = 1f - c
                val s = 1f - 0.04f * c
                scaleX = s; scaleY = s
                transformOrigin = TransformOrigin(0f, 0.5f)
            }
            .offset(y = (-10).dp)
            .padding(horizontal = 4.dp, vertical = 6.dp)
            .semantics { heading() },
    )
}

/**
 * 页面列表的滚动状态。打开页面后，下面两屏的内容趁空闲先排好；滑过去的留三屏不丢，往回滑不用重新创建。
 * 一张卡片里有好几个开关、滑杆，滑到跟前才现建的话，那一帧会突然卡一下。
 */
@OptIn(ExperimentalFoundationApi::class)
@Composable
fun rememberPageListState(): LazyListState = rememberLazyListState(cacheWindow = PageCacheWindow)

@OptIn(ExperimentalFoundationApi::class)
private val PageCacheWindow = LazyLayoutCacheWindow(ahead = 2000.dp, behind = 3000.dp)   // 用固定长度：页面刚打开时列表的高度还没长全（见 fillInSteps）

/** 推入的子页面：自己带一层给玻璃控件取样的背景，没有底栏。[overlay] 放这一页的面板和对话框，它们也是玻璃，要在取样层里面 */
@Composable
fun SubPage(
    title: String,
    onBack: () -> Unit,
    listState: LazyListState = rememberPageListState(),
    actions: @Composable RowScope.() -> Unit = {},
    overlay: @Composable () -> Unit = {},
    content: LazyListScope.() -> Unit,
) {
    GlassHost {
        DolbyPage(title, listState, dock = false, onBack = onBack, actions = actions, content = content)
        overlay()
    }
}
