package org.lunaris.dolby.glass

import android.content.Context
import androidx.compose.foundation.Canvas
import androidx.compose.foundation.background
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.width
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableFloatStateOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.unit.dp
import com.kyant.capsule.ContinuousRoundedRectangle
import io.github.neoruaa.glasmio.core.GlasmioTheme
import io.github.neoruaa.glasmio.core.IosTypography
import io.github.neoruaa.glasmio.icons.SfIcon
import io.github.neoruaa.glasmio.ui.GlasmioListRow
import io.github.neoruaa.glasmio.ui.GlasmioSegmentedControl
import io.github.neoruaa.glasmio.ui.GlasmioSlider
import io.github.neoruaa.glasmio.ui.GlasmioSwitch
import kotlin.math.roundToInt

/** 玻璃透明度：0（最磨砂）到 100（最通透），默认 50 对应系统原生的扩散量 0.5。 */
class GlassPrefs(context: Context) {
    private val prefs = context.getSharedPreferences("glass_ui", Context.MODE_PRIVATE)
    var transparency: Int
        get() = prefs.getInt(KEY, DEFAULT).coerceIn(0, 100)
        set(value) { prefs.edit().putInt(KEY, value.coerceIn(0, 100)).apply() }

    companion object {
        const val KEY = "glass_transparency"
        const val DEFAULT = 50
        /** 透明度越高，玻璃的扩散（着色）越少。 */
        fun diffusion(transparency: Int): Float = 1f - transparency.coerceIn(0, 100) / 100f
    }
}

/** 玻璃后面的背景：几团很淡的暖、紫、蓝光斑，玻璃需要透出东西才有质感。 */
@Composable
fun AmbientBackground(dark: Boolean, modifier: Modifier = Modifier) {
    if (UiStyle.music) { MusicBackground(dark, modifier); return }
    val base = if (dark) Color(0xFF08080C) else Color(0xFFEEF0F6)
    val blobs = if (dark) {
        listOf(Color(0xFF5A2414), Color(0xFF2C2470), Color(0xFF0D3A5C))
    } else {
        listOf(Color(0xFFFFC9B8), Color(0xFFC7C3FF), Color(0xFFB9E2FF))
    }
    Canvas(modifier.fillMaxSize().background(base)) {
        val w = size.width
        val h = size.height
        val spots = listOf(
            Triple(Offset(w * 0.15f, h * 0.12f), w * 0.75f, blobs[0]),
            Triple(Offset(w * 0.92f, h * 0.30f), w * 0.70f, blobs[1]),
            Triple(Offset(w * 0.40f, h * 0.80f), w * 0.90f, blobs[2]),
        )
        for ((center, radius, color) in spots) {
            drawCircle(Brush.radialGradient(listOf(color, color.copy(alpha = 0f)), center, radius), radius, center)
        }
    }
}

/** 列表行左侧的彩色小方块图标（iOS 设置的样式）。 */
@Composable
fun IconTile(symbol: String, tint: Color, size: Int = 30) {
    Box(
        Modifier.size(size.dp).clip(ContinuousRoundedRectangle((size * 0.3f).dp)).background(tint),
        contentAlignment = Alignment.Center,
    ) {
        SfIcon(symbol, null, tint = Color.White, size = (size * 0.6f).dp)
    }
}

/** 开关行；打开时下面可以接一个强度滑杆。 */
@Composable
fun SwitchRow(
    title: String,
    subtitle: String?,
    symbol: String,
    tint: Color,
    checked: Boolean,
    onCheckedChange: (Boolean) -> Unit,
    first: Boolean = false,
    enabled: Boolean = true,
    resetKey: Any? = null,
) {
    // 先按点击结果显示；杜比回读到新值（或别处改了）时再跟上。没改成功时回读值不变，靠 [resetKey] 变化弹回去
    var shown by remember(checked, resetKey) { mutableStateOf(checked) }
    val haptic = rememberHaptics()
    GlasmioListRow(
        title = title,
        subtitle = subtitle,
        leading = { IconTile(symbol, tint) },
        trailing = {
            GlasmioSwitch(checked = shown, onCheckedChange = { haptic.toggle(it); shown = it; onCheckedChange(it) }, enabled = enabled)
        },
        showTopSeparator = !first,
        enabled = enabled,
    )
}

/**
 * 强度滑杆：拖动时只更新本地显示，松手才写给杜比，避免每一帧都去设参数。
 * [value] 来自杜比当前状态；拖动中以本地值为准。
 */
@Composable
fun LevelSlider(
    label: String,
    value: Int,
    range: IntRange,
    onCommit: (Int) -> Unit,
    enabled: Boolean = true,
    resetKey: Any? = null,
    format: (Int) -> String = { it.toString() },
) {
    var dragging by remember { mutableFloatStateOf(Float.NaN) }
    // 松手后先停在新位置，不等杜比回读；回读值变了再以它为准
    var committed by remember(value, resetKey) { mutableStateOf<Int?>(null) }
    val shown = if (!dragging.isNaN()) dragging else (committed ?: value).toFloat()
    Column(Modifier.fillMaxWidth().padding(start = 54.dp, end = 16.dp, bottom = 12.dp)) {
        Row(Modifier.fillMaxWidth(), verticalAlignment = Alignment.CenterVertically) {
            Text(label, style = IosTypography.footnote, color = GlasmioTheme.colors.secondaryContent, modifier = Modifier.weight(1f))
            Text(
                format(shown.roundToInt()),
                style = IosTypography.footnote,
                color = GlasmioTheme.colors.content,
                textAlign = TextAlign.End,
                modifier = Modifier.width(56.dp),
            )
        }
        GlasmioSlider(
            value = shown.coerceIn(range.first.toFloat(), range.last.toFloat()),
            onValueChange = { dragging = it },
            valueRange = range.first.toFloat()..range.last.toFloat(),
            enabled = enabled,
            onValueChangeFinished = {
                if (!dragging.isNaN()) {
                    val v = dragging.roundToInt()
                    committed = v
                    onCommit(v)
                }
                dragging = Float.NaN
            },
            modifier = Modifier.fillMaxWidth(),
        )
    }
}

/** 分组标题（小号灰字），和 iOS 分组列表上方的标题一致。 */
@Composable
fun SectionHeader(text: String) {
    if (UiStyle.music) { MusicSectionHeader(text); return }
    Text(
        text,
        style = IosTypography.footnote,
        color = GlasmioTheme.colors.secondaryContent,
        modifier = Modifier.padding(start = 16.dp, top = 12.dp, bottom = 2.dp),
    )
}

object TileColors {
    /** 主色：默认 iOS 蓝；Apple Music 风格下是 Apple Music 红（跟着设置即时变化） */
    val accent: Color get() = if (UiStyle.music) MusicStyle.redLight else Color(0xFF0A84FF)
    val bass = Color(0xFFFF6B3D)
    val treble = Color(0xFFFFB340)
    val mid = Color(0xFF34C759)
    val dialogue = Color(0xFF30B0C7)
    val surround = Color(0xFF7A5CFF)
    val leveler = Color(0xFF8E8E93)
    val apps = Color(0xFF5856D6)
    val device = Color(0xFF636366)
}

/**
 * 分段选择：点一下就把指示块移过去并写给杜比。
 * Glasmio 的分段控件只在 [selected] 变了才移动指示块；杜比回读慢或没变时，点击看起来像没反应，
 * 所以这里先记住点到的值，等 [value] 真正变化时再以它为准。
 */
@Composable
fun <T> PickSegmented(
    items: List<Pair<T, String>>,
    value: T,
    onPick: (T) -> Unit,
    modifier: Modifier = Modifier,
    enabled: Boolean = true,
    resetKey: Any? = null,
) {
    var picked by remember(value, resetKey) { mutableStateOf(value) }
    val haptic = rememberHaptics()
    GlasmioSegmentedControl(
        items = items,
        selected = picked,
        onSelected = { if (it != picked) { haptic.tick(); picked = it; onPick(it) } },
        enabled = enabled,
        modifier = modifier.glassGlow(CapsuleShape, enabled = enabled),
    )
}
