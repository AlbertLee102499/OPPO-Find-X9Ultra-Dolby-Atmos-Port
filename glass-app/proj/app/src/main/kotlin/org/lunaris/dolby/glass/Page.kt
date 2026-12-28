package org.lunaris.dolby.glass

import androidx.compose.animation.animateColorAsState
import androidx.compose.animation.core.tween
import androidx.compose.foundation.Canvas
import androidx.compose.foundation.background
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.BoxScope
import androidx.compose.foundation.layout.RowScope
import androidx.compose.foundation.layout.WindowInsets
import androidx.compose.foundation.layout.asPaddingValues
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.navigationBars
import androidx.compose.foundation.layout.offset
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.LazyListScope
import androidx.compose.foundation.lazy.LazyListState
import androidx.compose.foundation.lazy.rememberLazyListState
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.CompositionLocalProvider
import androidx.compose.runtime.State
import androidx.compose.runtime.remember
import androidx.compose.runtime.staticCompositionLocalOf
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.geometry.Size
import androidx.compose.ui.graphics.BlendMode
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.CompositingStrategy
import androidx.compose.ui.graphics.TransformOrigin
import androidx.compose.ui.graphics.drawscope.DrawScope
import androidx.compose.ui.graphics.drawscope.translate
import androidx.compose.ui.graphics.graphicsLayer
import androidx.compose.ui.platform.LocalDensity
import androidx.compose.ui.platform.LocalWindowInfo
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.semantics.heading
import androidx.compose.ui.semantics.semantics
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.Density
import androidx.compose.ui.unit.dp
import io.github.neoruaa.glasmio.core.GlasmioTheme
import io.github.neoruaa.glasmio.core.IosTypography
import io.github.neoruaa.glasmio.scaffold.GlasmioPinnedPage
import io.github.neoruaa.glasmio.scaffold.rememberGlasmioHeaderCollapseState
import io.github.neoruaa.glasmio.scaffold.rememberGlasmioHeaderScrollEdgeState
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
 * 页面的环境光。三个地方要画得一模一样：玻璃控件取样的那层、页面自己那层、底栏后面的渐隐。
 * 默认风格：场景色从顶上照下来，不到半屏就淡完，列表那一片是干净的底色，字好认。
 */
private fun DrawScope.drawAmbient(dark: Boolean, music: Boolean, tint: AmbientTint?, page: Size) {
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

/** 玻璃后面的背景 */
@Composable
fun AmbientBackground(dark: Boolean, modifier: Modifier = Modifier) {
    val tint = LocalAmbientTint.current
    val music = UiStyle.music
    Canvas(modifier.fillMaxSize()) { drawAmbient(dark, music, tint, size) }
}

/**
 * 底栏后面的渐隐（iOS 26 的滚动边缘效果）：内容滚到底栏底下时淡出，底栏上的字才看得清，又还能透出一点、在玻璃边缘折射。
 * 做法是把页面背景按渐变再盖一遍，只画这一条，不用整屏离屏。
 */
@Composable
fun BoxScope.DockVeil() {
    val dark = GlasmioTheme.colors.isDark
    val tint = LocalAmbientTint.current
    val music = UiStyle.music
    val window = LocalWindowInfo.current.containerSize
    val height = WindowInsets.navigationBars.asPaddingValues().calculateBottomPadding() + DockPrefs.bottom + DockHeight + 34.dp
    Canvas(
        Modifier.align(Alignment.BottomCenter).fillMaxWidth().height(height)
            .graphicsLayer { compositingStrategy = CompositingStrategy.Offscreen },
    ) {
        val full = Size(size.width, window.height.toFloat().coerceAtLeast(size.height))
        translate(top = size.height - full.height) { drawAmbient(dark, music, tint, full) }
        val dockTop = 34.dp.toPx() / size.height
        drawRect(
            Brush.verticalGradient(0f to Color.Transparent, dockTop to Color.Black.copy(alpha = 0.55f), 1f to Color.Black.copy(alpha = 0.92f)),
            blendMode = BlendMode.DstIn,
        )
    }
}

/**
 * 每一页的框架：大标题、往上翻之后的小标题、顶栏按钮和返回。
 *
 * 背景画在页面自己那一层里（[GlasmioPinnedPage] 的 background）：顶栏的渐进模糊取的就是这一层，
 * 背景透明的话，模糊后的内容盖不住下面清楚的内容，标题会和滚上来的字叠在一起，看不清。
 *
 * @param dock 这一页下面有没有底栏（推入的子页面没有）
 */
@Composable
fun DolbyPage(
    title: String,
    listState: LazyListState = rememberLazyListState(),
    dock: Boolean = true,
    onBack: (() -> Unit)? = null,
    actions: @Composable RowScope.() -> Unit = {},
    content: LazyListScope.() -> Unit,
) {
    val dark = GlasmioTheme.colors.isDark
    val collapse = rememberGlasmioHeaderCollapseState(listState)
    val edge = rememberGlasmioHeaderScrollEdgeState(listState)
    val nav = WindowInsets.navigationBars.asPaddingValues().calculateBottomPadding()
    GlasmioPinnedPage(
        title = title,
        scrollBarState = listState,
        bottomPadding = if (dock) pageBottomPadding() else nav,
        onNavigateBack = onBack,
        navigateBackContentDescription = stringResource(R.string.appearance_back),
        // 顶栏的圆钮大小是固定的，图标不跟着系统字号无限放大，不然会撑出圆圈
        actions = {
            val d = LocalDensity.current
            CompositionLocalProvider(LocalDensity provides Density(d.density, d.fontScale.coerceAtMost(1.15f))) { actions() }
        },
        collapseProgressProvider = remember(collapse) { { collapse.value } },
        topBarBlurProgressProvider = remember(edge) { { edge.value } },
        backgroundColor = ambientBase(dark),
        background = { AmbientBackground(dark) },
    ) { padding ->
        LazyColumn(
            state = listState,
            modifier = Modifier.fillMaxSize(),
            contentPadding = padding,
            verticalArrangement = Arrangement.spacedBy(10.dp),
        ) {
            item(key = "title") {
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
            content()
        }
        if (dock) DockVeil()
    }
}

/** 推入的子页面：自己带一层给玻璃控件取样的背景，没有底栏。[overlay] 放这一页的面板和对话框，它们也是玻璃，要在取样层里面 */
@Composable
fun SubPage(
    title: String,
    onBack: () -> Unit,
    listState: LazyListState = rememberLazyListState(),
    actions: @Composable RowScope.() -> Unit = {},
    overlay: @Composable () -> Unit = {},
    content: LazyListScope.() -> Unit,
) {
    val dark = GlasmioTheme.colors.isDark
    io.github.neoruaa.glasmio.glass.GlasmioBackdropHost(
        modifier = Modifier.fillMaxSize(),
        sampledContent = { AmbientBackground(dark) },
        overlayContent = {
            DolbyPage(title, listState, dock = false, onBack = onBack, actions = actions, content = content)
            overlay()
        },
    )
}
