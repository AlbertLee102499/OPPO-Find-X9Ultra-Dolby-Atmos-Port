package org.lunaris.dolby.glass

import android.content.Context
import androidx.compose.foundation.layout.heightIn
import androidx.compose.foundation.text.BasicTextField
import androidx.compose.foundation.text.KeyboardActions
import androidx.compose.foundation.text.KeyboardOptions
import androidx.compose.ui.graphics.SolidColor
import androidx.compose.ui.platform.LocalSoftwareKeyboardController
import androidx.compose.ui.text.input.ImeAction
import androidx.compose.foundation.background
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.ColumnScope
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.text.BasicText
import androidx.compose.foundation.text.TextAutoSize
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
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.platform.LocalDensity
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.semantics.Role
import androidx.compose.ui.semantics.clearAndSetSemantics
import androidx.compose.ui.semantics.contentDescription
import androidx.compose.ui.semantics.heading
import androidx.compose.ui.semantics.semantics
import androidx.compose.ui.semantics.stateDescription
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import com.kyant.capsule.ContinuousRoundedRectangle
import io.github.neoruaa.glasmio.core.GlasmioTheme
import io.github.neoruaa.glasmio.core.IosTypography
import io.github.neoruaa.glasmio.core.segmentedControlBackground
import io.github.neoruaa.glasmio.icons.SfIcon
import io.github.neoruaa.glasmio.ui.GlasmioListRow
import io.github.neoruaa.glasmio.ui.GlasmioSegmentedControl
import io.github.neoruaa.glasmio.ui.GlasmioSlider
import io.github.neoruaa.glasmio.ui.GlasmioSwitch
import org.lunaris.dolby.R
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
    GlasmioListRow(
        title = title,
        subtitle = subtitle,
        leading = { IconTile(symbol, tint) },
        trailing = { RowSwitch(title, shown, { shown = it; onCheckedChange(it) }, enabled) },
        showTopSeparator = !first,
        enabled = enabled,
    )
}

/** 行右边的开关。[label] 给读屏用：开关自己只会念“已打开”，不说是哪一个 */
@Composable
fun RowSwitch(label: String, checked: Boolean, onCheckedChange: (Boolean) -> Unit, enabled: Boolean = true) {
    val haptic = rememberHaptics()
    GlasmioSwitch(
        checked = checked, onCheckedChange = { haptic.toggle(it); onCheckedChange(it) }, enabled = enabled,
        modifier = Modifier.semantics { contentDescription = label },
    )
}

/**
 * 强度滑杆：拖动时只更新本地显示，松手才写给杜比，避免每一帧都去设参数。
 * [value] 来自杜比当前状态；拖动中以本地值为准。
 * [owner] 是它所属的那一项的名字，读屏时一起念：一页里有好几个“强度”。
 */
@Composable
fun LevelSlider(
    label: String,
    value: Int,
    range: IntRange,
    onCommit: (Int) -> Unit,
    enabled: Boolean = true,
    resetKey: Any? = null,
    owner: String? = null,
    format: (Int) -> String = { it.toString() },
) {
    var dragging by remember { mutableFloatStateOf(Float.NaN) }
    // 松手后先停在新位置，不等杜比回读；回读值变了再以它为准
    var committed by remember(value, resetKey) { mutableStateOf<Int?>(null) }
    val shown = if (!dragging.isNaN()) dragging else (committed ?: value).toFloat()
    // 名字和数值读屏时都由滑杆自己报，上面这行字不再单独报一遍
    val spoken = format(shown.roundToInt())
    Column(Modifier.fillMaxWidth().padding(start = 54.dp, end = 16.dp, bottom = 12.dp)) {
        Row(Modifier.fillMaxWidth().clearAndSetSemantics {}, verticalAlignment = Alignment.CenterVertically) {
            Text(label, style = IosTypography.footnote, color = GlasmioTheme.colors.secondaryContent, modifier = Modifier.weight(1f))
            Text(spoken, style = IosTypography.footnote.copy(fontFeatureSettings = "tnum"), color = GlasmioTheme.colors.content)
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
            modifier = Modifier.fillMaxWidth().semantics { contentDescription = if (owner == null) label else "$owner $label"; stateDescription = spoken },
        )
    }
}

/** 分组标题：iOS 26 分组列表的规格，17 磅半粗、次要色；Apple Music 风格是粗体大标题 */
@Composable
fun SectionHeader(text: String) {
    if (UiStyle.music) { MusicSectionHeader(text); return }
    Text(
        text,
        style = IosTypography.headline,
        color = GlasmioTheme.colors.secondaryContent,
        modifier = Modifier.semantics { heading() }.padding(start = 16.dp, top = 14.dp),
    )
}

/** 卡片下面的说明。列表本身已经有间距，这里不再加上边距，说明才贴着它解释的那张卡片 */
@Composable
fun Footer(text: String) {
    Text(
        text,
        style = IosTypography.footnote,
        color = GlasmioTheme.colors.secondaryContent,
        modifier = Modifier.fillMaxWidth().padding(start = 16.dp, end = 16.dp, bottom = 4.dp),
    )
}

/** 放在同一个列表项里的“标题 + 卡片 + 说明”，间距和分开放的一样 */
@Composable
fun SectionBlock(content: @Composable ColumnScope.() -> Unit) {
    Column(Modifier.fillMaxWidth(), verticalArrangement = Arrangement.spacedBy(10.dp), content = content)
}

/** 设置还没读出来时 */
@Composable
fun LoadingText(text: String) {
    Text(
        text,
        style = IosTypography.body,
        color = GlasmioTheme.colors.secondaryContent,
        modifier = Modifier.fillMaxWidth().padding(24.dp),
        textAlign = TextAlign.Center,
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
    GlassSegments(items, picked, { if (it != picked) { haptic.tick(); picked = it; onPick(it) } }, modifier, enabled)
}

/**
 * 分段控件本体。底色就是系统的浅灰，不加光晕和高光：以前加了，整条发灰发暗，像脏了一层，字也不好认。
 * 系统字号调大时跟着变高，字放不下就缩小，不截断。
 */
@Composable
fun <T> GlassSegments(items: List<Pair<T, String>>, selected: T?, onSelected: (T) -> Unit, modifier: Modifier = Modifier, enabled: Boolean = true) {
    val scale = LocalDensity.current.fontScale
    val large = scale > 1.1f
    GlasmioSegmentedControl(
        items = items,
        selected = selected,
        onSelected = onSelected,
        enabled = enabled,
        height = 32.dp * scale.coerceIn(1f, 1.5f),
        modifier = modifier,
        itemContent = if (!large) null else { value, on ->
            val style = IosTypography.footnote.copy(fontWeight = if (on) FontWeight.SemiBold else FontWeight.Medium, color = GlasmioTheme.colors.content, textAlign = TextAlign.Center)
            BasicText(
                items.first { it.first == value }.second,
                style = style,
                maxLines = 1,
                autoSize = TextAutoSize.StepBased(minFontSize = 9.sp, maxFontSize = style.fontSize, stepSize = 0.5.sp),
                modifier = Modifier.padding(horizontal = 4.dp),
            )
        },
    )
}

/** 搜索框：放大镜和占位字，输入后右边出现清除按钮 */
@Composable
fun SearchField(query: String, onQuery: (String) -> Unit, hint: String, modifier: Modifier = Modifier) {
    val c = GlasmioTheme.colors
    val keyboard = LocalSoftwareKeyboardController.current
    Row(
        modifier.fillMaxWidth().heightIn(min = 44.dp).clip(CapsuleShape).background(c.segmentedControlBackground).padding(start = 14.dp),
        verticalAlignment = Alignment.CenterVertically,
    ) {
        SfIcon("magnifyingglass", null, tint = c.secondaryContent, size = 17.dp)
        BasicTextField(
            value = query,
            onValueChange = onQuery,
            singleLine = true,
            textStyle = IosTypography.body.copy(color = c.content),
            cursorBrush = SolidColor(c.accent),
            keyboardOptions = KeyboardOptions(imeAction = ImeAction.Search),
            keyboardActions = KeyboardActions(onSearch = { keyboard?.hide() }),
            modifier = Modifier.weight(1f).padding(horizontal = 8.dp).semantics { contentDescription = hint },
            decorationBox = { field ->
                Box(contentAlignment = Alignment.CenterStart) {
                    if (query.isEmpty()) Text(hint, style = IosTypography.body, color = c.secondaryContent, maxLines = 1)
                    field()
                }
            },
        )
        if (query.isNotEmpty()) Box(
            Modifier.size(44.dp).clip(CapsuleShape).clickable(role = Role.Button) { onQuery("") },
            contentAlignment = Alignment.Center,
        ) { SfIcon("xmark.circle.fill", stringResource(R.string.clear), tint = c.secondaryContent, size = 17.dp) }
    }
}

/** “添加”“重新自检”这类点了就做的行：没有右边的箭头，箭头只给会进下一页的行 */
@Composable
fun ActionRow(title: String, symbol: String, onClick: () -> Unit, first: Boolean = false, subtitle: String? = null, tint: Color = TileColors.accent, enabled: Boolean = true) {
    GlasmioListRow(
        title = title, subtitle = subtitle,
        leading = { IconTile(symbol, tint) },
        onClick = onClick, showDisclosure = false, showTopSeparator = !first, enabled = enabled,
    )
}

/** 行右边的移除按钮：只有它能点，整行不能点，免得手滑删掉；触摸范围 44dp */
@Composable
fun RemoveButton(label: String, onClick: () -> Unit) {
    Box(
        Modifier.size(44.dp).clip(CapsuleShape).clickable(role = Role.Button, onClick = onClick),
        contentAlignment = Alignment.Center,
    ) {
        SfIcon("minus.circle.fill", stringResource(R.string.music_remove_app, label), tint = GlasmioTheme.colors.destructive, size = 21.dp)
    }
}

/** 清掉、重置这类破坏性的行：居中的红字，自己一组，不和别的放在一起 */
@Composable
fun DestructiveRow(title: String, onClick: () -> Unit) {
    GlassGroup {
        GlasmioListRow(
            title = title, titleColor = GlasmioTheme.colors.destructive, titleAlignment = TextAlign.Center,
            onClick = onClick, showDisclosure = false, showTopSeparator = false,
        )
    }
}
