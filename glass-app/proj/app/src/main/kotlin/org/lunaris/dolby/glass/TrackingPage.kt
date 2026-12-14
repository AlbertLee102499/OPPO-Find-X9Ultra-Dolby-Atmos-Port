package org.lunaris.dolby.glass

import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.padding
import androidx.compose.runtime.getValue
import androidx.compose.runtime.setValue
import androidx.compose.ui.unit.dp
import androidx.compose.runtime.Composable
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.toArgb
import androidx.compose.ui.viewinterop.AndroidView
import io.github.neoruaa.glasmio.core.GlasmioTheme
import org.lunaris.dolby.headtrack.HeadTrackPageView

/**
 * 头部追踪页：页面本身（3D 头像、角度、声道、校准、模拟/演示开关）还是原 App 的，
 * 这里换成玻璃风格的配色、卡片和 iOS 开关，背景透出和其他三页一样的环境光。
 */
@Composable
fun TrackingPage(selected: Boolean, scrollToTop: Int = 0, onScrolled: (Int) -> Unit = {}) {
    val c = GlasmioTheme.colors
    val dark = c.isDark
    val content = c.content
    val accent = TileColors.accent
    val orange = Color(0xFFFF9F0A)
    val green = TileColors.mid
    fun Color.a(alpha: Float) = copy(alpha = alpha).toArgb()

    // 卡片做成半透明的玻璃色，背景的颜色能透过来，边上一圈亮边当玻璃高光（和其他页的玻璃卡片一致）
    val diffusion = io.github.neoruaa.glasmio.core.LocalGlassAppearance.current.resolvedGlassDiffusion
    val card = (if (dark) Color(0xFF1C1C1E).copy(alpha = 0.28f + 0.42f * diffusion)
        else Color.White.copy(alpha = 0.30f + 0.45f * diffusion)).toArgb()
    val inner = content.a(if (dark) 0.07f else 0.05f)      // 卡片里的小底（角度框、视角切换）
    val raised = content.a(if (dark) 0.14f else 0.09f)     // 徽标、进度条底、次要按钮
    val stroke = (if (dark) Color.White.copy(alpha = 0.14f) else Color.White.copy(alpha = 0.85f)).toArgb()

    val parentComposition = androidx.compose.runtime.rememberCompositionContext()
    val currentOnScrolled = androidx.compose.runtime.rememberUpdatedState(onScrolled)
    val extraPx = with(androidx.compose.ui.platform.LocalDensity.current) { LocalBottomExtra.current.roundToPx() }
    AndroidView(
        modifier = Modifier.fillMaxSize(),
        factory = { ctx ->
            HeadTrackPageView(ctx).also { v ->
                installCamSegment(v, parentComposition)
                v.setTag(0x7f0c0d02, scrollToTop)
                // 往下翻时底栏一起收起（和其他三页一样）
                v.setOnScrollChangeListener { _, _, y, _, oldY -> currentOnScrolled.value(y - oldY) }
            }
        },
        update = { v ->
            v.setThemeColors(
                inner,                         // surfaceContainer
                card,                          // surfaceHigh：卡片、3D 舞台、圆形按钮
                raised,                        // surfaceHighest
                accent.toArgb(),               // primary
                Color.White.toArgb(),          // onPrimary
                accent.a(0.22f),               // primaryContainer（主声道标签）
                accent.toArgb(),               // onPrimaryContainer
                green.a(0.22f),                // secondaryContainer（LFE 标签）
                green.toArgb(),                // onSecondaryContainer
                orange.toArgb(),               // tertiary（3D 里的顶部声道）
                orange.a(0.22f),               // tertiaryContainer（顶部声道标签）
                orange.toArgb(),               // onTertiaryContainer
                content.toArgb(),              // onSurface
                c.secondaryContent.toArgb(),   // onSurfaceVariant
                c.separator.toArgb(),          // outlineVariant
                dark,
            )
            GlassSkin.restyle(v, card, stroke, green.toArgb(), content.a(if (dark) 0.24f else 0.16f))
            v.setPageSelected(selected)
            addScrollBottom(v, extraPx)
            // 再点一次底栏的“追踪”：滚回顶部
            if (v.getTag(0x7f0c0d02) != scrollToTop) {
                v.setTag(0x7f0c0d02, scrollToTop)
                v.smoothScrollTo(0, 0)
            }
        },
    )
}

/**
 * 视角切换（正面中置 / 后上听音 / 顶视雷达）：原版是三个手绘 TextView，换成和其他页一样的分段控件
 * （滑动的玻璃选中块 + 柔光）。原版那排藏起来，点选时调原版的 setCameraPreset，切视角的逻辑不变。
 * 新控件接在外层的组合上下文上，主题、玻璃背景和柔光强度都和外面一致。
 */
private fun installCamSegment(v: HeadTrackPageView, parent: androidx.compose.runtime.CompositionContext) {
    try {
        val cls = HeadTrackPageView::class.java
        fun field(n: String) = cls.getDeclaredField(n).apply { isAccessible = true }
        val seg = field("camSegmentBg").get(v) as? android.view.ViewGroup ?: return
        @Suppress("UNCHECKED_CAST")
        val btns = field("camBtns").get(v) as? Array<android.widget.TextView> ?: return
        val labels = btns.map { it.text?.toString().orEmpty() }
        if (labels.any { it.isEmpty() }) return
        val preset = field("camPreset")
        val setPreset = cls.getDeclaredMethod("setCameraPreset", Int::class.javaPrimitiveType).apply { isAccessible = true }
        val host = seg.parent as? android.view.ViewGroup ?: return
        val lp = seg.layoutParams
        val newLp = when (lp) {
            is android.widget.LinearLayout.LayoutParams -> android.widget.LinearLayout.LayoutParams(lp)
            is android.view.ViewGroup.MarginLayoutParams -> android.view.ViewGroup.MarginLayoutParams(lp)
            else -> android.view.ViewGroup.LayoutParams(lp)
        }
        newLp.height = android.view.ViewGroup.LayoutParams.WRAP_CONTENT
        // ComposeView 会把柔光裁在自己的矩形里（浅色主题下是一块灰框）：画布四周各放大 GlowBleed，再用负边距抵消
        val bleedPx = (GlowBleed.value * v.resources.displayMetrics.density).toInt()
        if (newLp is android.view.ViewGroup.MarginLayoutParams) {
            newLp.setMargins(newLp.leftMargin - bleedPx, newLp.topMargin - bleedPx, newLp.rightMargin - bleedPx, newLp.bottomMargin - bleedPx)
        }
        host.clipChildren = false; host.clipToPadding = false
        (host.parent as? android.view.ViewGroup)?.let { it.clipChildren = false; it.clipToPadding = false }
        val cv = androidx.compose.ui.platform.ComposeView(v.context).apply {
            setParentCompositionContext(parent)
            setViewCompositionStrategy(androidx.compose.ui.platform.ViewCompositionStrategy.DisposeOnDetachedFromWindow)
            setContent {
                var cur by androidx.compose.runtime.remember { androidx.compose.runtime.mutableIntStateOf(preset.getInt(v)) }
                PickSegmented(
                    items = labels.mapIndexed { i, s -> i to s },
                    value = cur,
                    onPick = { runCatching { setPreset.invoke(v, it) }; cur = it },
                    modifier = Modifier.fillMaxSize().padding(GlowBleed).padding(vertical = 6.dp),
                )
            }
        }
        seg.visibility = android.view.View.GONE
        host.addView(cv, host.indexOfChild(seg) + 1, newLp)
    } catch (t: Throwable) {
        DbgLog.w("DolbyGlass", "tracking: camera segment not replaced: $t")
    }
}

/** Apple Music 风格下底栏上面多了迷你播放器条：给原页面里的滚动区底部多留出这段，最后一张卡片不被挡住。 */
private fun addScrollBottom(root: android.view.View, extra: Int) {
    fun find(v: android.view.View): android.view.ViewGroup? {
        if (v is android.widget.ScrollView || v.javaClass.name.endsWith("NestedScrollView")) return v as android.view.ViewGroup
        if (v is android.view.ViewGroup) for (i in 0 until v.childCount) find(v.getChildAt(i))?.let { return it }
        return null
    }
    val sv = find(root) ?: return
    val base = (sv.getTag(0x7f0c0d01) as? Int) ?: sv.paddingBottom.also { sv.setTag(0x7f0c0d01, it) }
    if (sv.paddingBottom != base + extra) {
        sv.clipToPadding = false
        sv.setPadding(sv.paddingLeft, sv.paddingTop, sv.paddingRight, base + extra)
    }
}
