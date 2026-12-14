package org.lunaris.dolby.glass

import androidx.compose.foundation.lazy.LazyListState

import androidx.compose.foundation.lazy.LazyRow
import androidx.compose.foundation.lazy.rememberLazyListState
import android.view.HapticFeedbackConstants
import android.widget.Toast
import androidx.compose.foundation.Canvas
import androidx.compose.foundation.gestures.awaitEachGesture
import androidx.compose.foundation.gestures.awaitFirstDown
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.ExperimentalLayoutApi
import androidx.compose.foundation.layout.FlowRow
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.WindowInsets
import androidx.compose.foundation.layout.asPaddingValues
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.navigationBars
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.width
import androidx.compose.material3.Text
import androidx.compose.animation.togetherWith
import androidx.compose.animation.core.VisibilityThreshold
import androidx.compose.runtime.Composable
import kotlinx.coroutines.launch
import androidx.compose.foundation.layout.Box
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableFloatStateOf
import androidx.compose.runtime.mutableStateMapOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.rememberUpdatedState
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.Path
import androidx.compose.ui.graphics.StrokeCap
import androidx.compose.ui.graphics.drawscope.Stroke
import androidx.compose.ui.input.pointer.pointerInput
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.platform.LocalView
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.semantics.contentDescription
import androidx.compose.ui.semantics.semantics
import androidx.compose.ui.text.input.TextFieldValue
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.unit.dp
import androidx.lifecycle.compose.collectAsStateWithLifecycle
import io.github.neoruaa.glasmio.core.GlasmioTheme
import io.github.neoruaa.glasmio.core.IosTypography
import io.github.neoruaa.glasmio.glass.GlassEmphasis
import io.github.neoruaa.glasmio.icons.SfIcon
import io.github.neoruaa.glasmio.scaffold.GlasmioPinnedListPage
import io.github.neoruaa.glasmio.ui.GlasmioAlertButtonRole
import io.github.neoruaa.glasmio.ui.GlasmioAlertButtonSpec
import io.github.neoruaa.glasmio.ui.GlasmioAlertDialog
import io.github.neoruaa.glasmio.ui.GlasmioAlertTextField
import io.github.neoruaa.glasmio.ui.GlasmioButton
import io.github.neoruaa.glasmio.ui.GlasmioButtonSize
import io.github.neoruaa.glasmio.ui.GlasmioGroupedList
import io.github.neoruaa.glasmio.ui.GlasmioGroupedTableFooter
import io.github.neoruaa.glasmio.ui.GlasmioIconButton
import io.github.neoruaa.glasmio.ui.GlasmioListRow
import io.github.neoruaa.glasmio.ui.GlasmioSegmentedControl
import io.github.neoruaa.glasmio.ui.GlasmioSlider
import io.github.neoruaa.glasmio.ui.GlasmioTextField
import java.util.Locale
import kotlin.math.abs
import kotlin.math.log10
import kotlin.math.roundToInt
import org.lunaris.dolby.R
import org.lunaris.dolby.domain.models.BandGain
import org.lunaris.dolby.domain.models.BandMode
import org.lunaris.dolby.domain.models.EqualizerPreset
import org.lunaris.dolby.domain.models.EqualizerUiState
import org.lunaris.dolby.ui.viewmodel.EqualizerViewModel

/** 增益在原 App 里以 0.1 dB 为单位，范围 ±15 dB。 */
private const val GAIN_LIMIT = 150

private fun dB(gain: Int) = String.format(Locale.ROOT, "%+.1f", gain / 10f)

private fun freqLabel(hz: Int) = if (hz >= 1000) {
    val k = hz / 1000f
    if (k == k.toInt().toFloat()) "${k.toInt()}k" else String.format(Locale.ROOT, "%.1fk", k)
} else hz.toString()

@OptIn(ExperimentalLayoutApi::class)
@Composable
fun EqualizerPage(vm: EqualizerViewModel, onImportExport: () -> Unit, listState: LazyListState = rememberLazyListState()) {
    val context = LocalContext.current
    val state by vm.uiState.collectAsStateWithLifecycle()
    val appliedAutoEq by vm.currentAppliedAutoEqId.collectAsStateWithLifecycle()
    var sliders by androidx.compose.runtime.saveable.rememberSaveable { mutableStateOf(false) }
    var newPreset by remember { mutableStateOf(false) }
    var presetName by remember { mutableStateOf(TextFieldValue()) }
    var confirmReset by remember { mutableStateOf(false) }
    var confirmDelete by remember { mutableStateOf<EqualizerPreset?>(null) }
    val bottom = pageBottomPadding(WindowInsets.navigationBars.asPaddingValues().calculateBottomPadding())

    LaunchedEffect(Unit) { vm.initAutoEq(context) }
    var showAutoEq by remember { mutableStateOf(false) }
    var appliedName by remember { mutableStateOf<String?>(null) }
    val autoEqNames = rememberAutoEqNames(vm)

    GlasmioPinnedListPage(
        title = stringResource(R.string.equalizer),
        listState = listState,
        bottomPadding = bottom,
        backgroundColor = Color.Transparent,
        actions = {
            GlasmioIconButton(onClick = onImportExport, modifier = Modifier.glassGlow(GlowCircle)) {
                SfIcon("square.and.arrow.up.on.square", stringResource(R.string.import_export_presets))
            }
        },
    ) {
        val ui = state as? EqualizerUiState.Success
        if (ui == null) {
            item {
                Text(stringResource(R.string.loading), style = IosTypography.body, color = GlasmioTheme.colors.secondaryContent,
                    modifier = Modifier.fillMaxWidth().padding(24.dp), textAlign = TextAlign.Center)
            }
            return@GlasmioPinnedListPage
        }
        val editable = vm.canEditCurrentPreset()
        val current = ui.currentPreset

        // 当前预设 + 视图切换
        item {
            GlassGroup {
                GlasmioListRow(
                    title = current.name,
                    subtitle = stringResource(R.string.dolby_geq_preset),
                    leading = { IconTile("slider.vertical.3", TileColors.accent) },
                    trailing = {
                        Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                            GlasmioIconButton(onClick = { presetName = TextFieldValue(); newPreset = true }, modifier = Modifier.glassGlow(GlowCircle)) {
                                SfIcon("plus", stringResource(R.string.dolby_geq_new_preset))
                            }
                            GlasmioIconButton(onClick = { confirmReset = true }, enabled = editable, modifier = Modifier.glassGlow(GlowCircle, enabled = editable)) {
                                SfIcon("arrow.counterclockwise", stringResource(R.string.dolby_geq_reset_gains))
                            }
                            if (current.isUserDefined) {
                                GlasmioIconButton(onClick = { confirmDelete = current }, modifier = Modifier.glassGlow(GlowCircle)) {
                                    SfIcon("trash", stringResource(R.string.dolby_geq_delete_preset))
                                }
                            }
                        }
                    },
                    showTopSeparator = false,
                )
            }
        }
        // AutoEQ：单独一张卡片，点开弹出列表（和原版一样可浏览全部配置）
        item {
            AutoEqCard(
                appliedId = appliedAutoEq,
                appliedName = appliedAutoEq?.let { appliedName ?: autoEqNames[it] },
                onOpen = { showAutoEq = true },
            )
        }

        // 预设
        item { SectionHeader(stringResource(R.string.dolby_preset)) }
        item {
            // 一行横向滑动，曲线不会被挤到下面；自动滚到当前预设
            val rowState = rememberLazyListState()
            val sel = ui.presets.indexOfFirst { it.name == current.name }
            LaunchedEffect(sel) { if (sel >= 0) rowState.animateScrollToItem(sel) }
            LazyRow(
                state = rowState,
                horizontalArrangement = Arrangement.spacedBy(8.dp),
                contentPadding = androidx.compose.foundation.layout.PaddingValues(horizontal = 6.dp + GlowBleed, vertical = 12.dp + GlowBleed),   // 柔光不被裁掉
                modifier = Modifier.fillMaxWidth().glowBleed(),
            ) {
                items(ui.presets.size) { i ->
                    val p = ui.presets[i]
                    GlasmioButton(
                        onClick = { vm.setPreset(p) },
                        size = GlasmioButtonSize.Medium,
                        emphasis = if (i == sel) GlassEmphasis.Prominent else GlassEmphasis.Regular,
                        modifier = Modifier.glassGlow(CapsuleShape, tint = if (i == sel) TileColors.accent else null),
                    ) {
                        Text(p.name, maxLines = 1)
                    }
                }
            }
        }

        item {
            GlasmioSegmentedControl(
                items = listOf(false to stringResource(R.string.equalizer_curve), true to stringResource(R.string.equalizer_sliders)),
                selected = sliders,
                onSelected = { sliders = it },
                modifier = Modifier.fillMaxWidth().glassGlow(CapsuleShape),
            )
        }

        // 当前预设是别的段数存的：原 App 这时只读，给出原因和切换按钮
        if (!editable) {
            item {
                GlassGroup {
                    GlasmioListRow(
                        title = stringResource(R.string.eq_readonly_title, current.bandMode.displayName),
                        subtitle = stringResource(R.string.eq_readonly_summary, ui.bandMode.displayName),
                        leading = { IconTile("lock.fill", TileColors.treble) },
                        showTopSeparator = false,
                    )
                    Box(Modifier.fillMaxWidth().padding(horizontal = 16.dp, vertical = 10.dp)) {
                        GlasmioButton(
                            onClick = { vm.setBandMode(current.bandMode) },
                            size = GlasmioButtonSize.Medium,
                            emphasis = GlassEmphasis.Prominent,
                            modifier = Modifier.fillMaxWidth().glassGlow(CapsuleShape, tint = TileColors.accent),
                        ) {
                            Text(stringResource(R.string.eq_switch_bands, current.bandMode.displayName))
                        }
                    }
                }
            }
        }

        // 曲线或滑杆
        item {
            GlassGroup {
                // 曲线 ↔ 滑杆：内容交叉淡化，卡片高度用弹簧跟过去（iOS 切换视图的做法）
                androidx.compose.animation.AnimatedContent(
                    targetState = sliders,
                    transitionSpec = {
                        (androidx.compose.animation.fadeIn(androidx.compose.animation.core.tween(220, delayMillis = 70)) togetherWith
                            androidx.compose.animation.fadeOut(androidx.compose.animation.core.tween(120))) using
                            androidx.compose.animation.SizeTransform(clip = false) { _, _ -> IosMotion.smooth<androidx.compose.ui.unit.IntSize>(androidx.compose.ui.unit.IntSize.VisibilityThreshold) }
                    },
                    modifier = Modifier.fillMaxWidth(),
                    label = "eqView",
                ) { showSliders ->
                    if (showSliders) {
                        Column(Modifier.fillMaxWidth().padding(vertical = 8.dp)) {
                            ui.bandGains.forEachIndexed { i, band ->
                                BandSlider(band, editable) { vm.setBandGain(i, it) }
                            }
                        }
                    } else {
                        ResponseCurve(ui.bandGains, editable) { index, gain -> vm.setBandGain(index, gain) }
                    }
                }
            }
        }
        item {
            GlasmioGroupedTableFooter(
                if (editable) stringResource(R.string.eq_long_press_hint, ui.bandMode.displayName)
                else stringResource(R.string.frequency_response_read_only_summary),
            )
        }

        // 频段数
        item { SectionHeader(stringResource(R.string.band_configuration)) }
        item {
            GlasmioSegmentedControl(
                items = BandMode.entries.map { it to it.displayName },
                selected = ui.bandMode,
                onSelected = { vm.setBandMode(it) },
                modifier = Modifier.fillMaxWidth().glassGlow(CapsuleShape),
            )
        }
        item { GlasmioGroupedTableFooter(stringResource(R.string.choose_equalizer_precision)) }

    }

    GlasmioAlertDialog(
        visible = newPreset,
        onDismissRequest = { newPreset = false },
        title = stringResource(R.string.dolby_geq_new_preset),
        buttons = listOf(
            GlasmioAlertButtonSpec(stringResource(R.string.cancel), { newPreset = false }, role = GlasmioAlertButtonRole.Cancel),
            GlasmioAlertButtonSpec(stringResource(R.string.dolby_geq_new_preset), {
                val error = vm.savePreset(presetName.text.trim())
                if (error != null) Toast.makeText(context, error, Toast.LENGTH_SHORT).show() else newPreset = false
            }, enabled = presetName.text.isNotBlank()),
        ),
    ) {
        GlasmioAlertTextField(
            value = presetName,
            onValueChange = { presetName = it },
            placeholder = stringResource(R.string.dolby_geq_preset_name),
        )
    }
    GlasmioAlertDialog(
        visible = confirmReset,
        onDismissRequest = { confirmReset = false },
        title = stringResource(R.string.dolby_geq_reset_gains),
        message = stringResource(R.string.dolby_geq_reset_gains_prompt),
        buttons = listOf(
            GlasmioAlertButtonSpec(stringResource(R.string.cancel), { confirmReset = false }, role = GlasmioAlertButtonRole.Cancel),
            GlasmioAlertButtonSpec(stringResource(R.string.dolby_geq_reset_gains), {
                confirmReset = false
                vm.resetGains()
            }, role = GlasmioAlertButtonRole.Destructive),
        ),
    )
    GlasmioAlertDialog(
        visible = confirmDelete != null,
        onDismissRequest = { confirmDelete = null },
        title = stringResource(R.string.dolby_geq_delete_preset),
        message = stringResource(R.string.dolby_geq_delete_preset_prompt),
        buttons = listOf(
            GlasmioAlertButtonSpec(stringResource(R.string.cancel), { confirmDelete = null }, role = GlasmioAlertButtonRole.Cancel),
            GlasmioAlertButtonSpec(stringResource(R.string.dolby_geq_delete_preset), {
                confirmDelete?.let { vm.deletePreset(it) }
                confirmDelete = null
            }, role = GlasmioAlertButtonRole.Destructive),
        ),
    )

    // 放在最后：叠在页面和其他对话框上面
    AutoEqSheet(
        vm = vm,
        visible = showAutoEq,
        appliedId = appliedAutoEq,
        onApplied = { appliedName = it.name; showAutoEq = false; vm.updateSearchQuery("") },
        onDismiss = { showAutoEq = false; vm.updateSearchQuery("") },
    )
}

/** 滑杆模式的一行：频率、滑杆、当前增益。拖动时只改显示，松手才写入。 */
@Composable
private fun BandSlider(band: BandGain, editable: Boolean, onCommit: (Int) -> Unit) {
    var dragging by remember(band.frequency) { mutableFloatStateOf(Float.NaN) }
    var committed by remember(band.frequency, band.gain) { mutableStateOf<Int?>(null) }
    val shown = if (!dragging.isNaN()) dragging else (committed ?: band.gain) / 10f
    Row(
        Modifier.fillMaxWidth().padding(horizontal = 16.dp, vertical = 4.dp),
        verticalAlignment = Alignment.CenterVertically,
    ) {
        Text(freqLabel(band.frequency), style = IosTypography.footnote, color = GlasmioTheme.colors.secondaryContent,
            modifier = Modifier.width(44.dp))
        GlasmioSlider(
            value = shown.coerceIn(-15f, 15f),
            onValueChange = { dragging = (it * 2).roundToInt() / 2f },
            valueRange = -15f..15f,
            enabled = editable,
            onValueChangeFinished = {
                if (!dragging.isNaN()) {
                    val g = (dragging * 10).roundToInt()
                    committed = g
                    onCommit(g)
                }
                dragging = Float.NaN
            },
            modifier = Modifier.weight(1f).semantics { contentDescription = "${freqLabel(band.frequency)} Hz" },
        )
        Text(dB((shown * 10).roundToInt()), style = IosTypography.footnote, color = GlasmioTheme.colors.content,
            textAlign = TextAlign.End, modifier = Modifier.width(48.dp))
    }
}

/**
 * 频响曲线：横轴按对数频率排，纵轴 ±15 dB。
 * 按住曲线上下拖就能改最近的频点，松手才写入。
 */
@Composable
private fun ResponseCurve(bands: List<BandGain>, editable: Boolean, onCommit: (Int, Int) -> Unit) {
    val colors = GlasmioTheme.colors
    val accent = colors.accent
    val view = LocalView.current
    // 拖动中和刚松手时的增益；同一个表在手势协程里一直用，杜比回读到新曲线后清掉
    val overrides = remember { mutableStateMapOf<Int, Int>() }
    var active by remember { mutableStateOf(-1) }
    val currentBands by rememberUpdatedState(bands)
    val currentCommit by rememberUpdatedState(onCommit)
    // 换预设、重置时曲线平滑变形到新形状（iOS 默认弹簧）；自己拖完松手的那个点直接停在新位置，不回弹
    val anims = remember(bands.size) { List(bands.size) { androidx.compose.animation.core.Animatable(bands[it].gain.toFloat()) } }
    LaunchedEffect(bands) {
        bands.forEachIndexed { i, b ->
            val a = anims.getOrNull(i) ?: return@forEachIndexed
            val target = b.gain.toFloat()
            if (a.targetValue != target) {
                if (overrides.containsKey(i)) a.snapTo(target)
                else launch { a.animateTo(target, IosMotion.smooth(0.5f)) }
            }
        }
        if (active < 0) overrides.clear()
    }
    val labelStyle = IosTypography.caption2

    Column(Modifier.fillMaxWidth().padding(horizontal = 12.dp, vertical = 12.dp)) {
        Canvas(
            Modifier
                .fillMaxWidth()
                .height(200.dp)
                .pointerInput(editable, bands.size) {
                    if (!editable) return@pointerInput
                    fun xOf(i: Int, w: Float): Float {
                        val f = currentBands.map { log10(it.frequency.toFloat()) }
                        val lo = f.first(); val hi = f.last()
                        return if (hi == lo) w / 2 else 14f + (f[i] - lo) / (hi - lo) * (w - 28f)
                    }
                    fun gainAt(y: Float, h: Float): Int {
                        val g = ((h / 2 - y) / (h / 2 - 14f) * GAIN_LIMIT).roundToInt()
                        return (g / 5 * 5).coerceIn(-GAIN_LIMIT, GAIN_LIMIT)   // 0.5 dB 一档
                    }
                    // 手指按下就选中最近的频点，上下拖直接改增益；曲线区域里的拖动不再滚动页面
                    awaitEachGesture {
                        val down = awaitFirstDown(requireUnconsumed = false)
                        down.consume()
                        val idx = currentBands.indices.minByOrNull { abs(xOf(it, size.width.toFloat()) - down.position.x) }
                            ?: return@awaitEachGesture
                        active = idx
                        view.performHapticFeedback(HapticFeedbackConstants.CLOCK_TICK)
                        val startY = down.position.y
                        var moved = false
                        while (true) {
                            val event = awaitPointerEvent()
                            val change = event.changes.firstOrNull { it.id == down.id } ?: break
                            if (!change.pressed) { change.consume(); break }
                            if (!moved && abs(change.position.y - startY) < viewConfiguration.touchSlop / 2) continue
                            moved = true
                            change.consume()
                            val g = gainAt(change.position.y, size.height.toFloat())
                            if (overrides[idx] != g) {
                                overrides[idx] = g
                                view.performHapticFeedback(HapticFeedbackConstants.CLOCK_TICK)
                            }
                        }
                        overrides[idx]?.let { currentCommit(idx, it) }
                        active = -1
                    }
                },
        ) {
            val w = size.width
            val h = size.height
            val mid = h / 2
            val span = mid - 14f
            // 网格：+15 / 0 / −15 dB
            for (y in listOf(mid - span, mid, mid + span)) {
                drawLine(colors.separator, Offset(0f, y), Offset(w, y), strokeWidth = 1f)
            }
            if (bands.isEmpty()) return@Canvas
            val logs = bands.map { log10(it.frequency.toFloat()) }
            val lo = logs.first(); val hi = logs.last()
            val pts = bands.mapIndexed { i, b ->
                val x = if (hi == lo) w / 2 else 14f + (logs[i] - lo) / (hi - lo) * (w - 28f)
                val g = overrides[i]?.toFloat() ?: anims.getOrNull(i)?.value ?: b.gain.toFloat()
                Offset(x, mid - g / GAIN_LIMIT * span)
            }
            val line = Path().apply {
                moveTo(pts[0].x, pts[0].y)
                for (i in 0 until pts.size - 1) {
                    val p0 = pts.getOrElse(i - 1) { pts[i] }
                    val p1 = pts[i]; val p2 = pts[i + 1]
                    val p3 = pts.getOrElse(i + 2) { p2 }
                    cubicTo(
                        p1.x + (p2.x - p0.x) / 6, p1.y + (p2.y - p0.y) / 6,
                        p2.x - (p3.x - p1.x) / 6, p2.y - (p3.y - p1.y) / 6,
                        p2.x, p2.y,
                    )
                }
            }
            val area = Path().apply {
                addPath(line)
                lineTo(pts.last().x, h)
                lineTo(pts.first().x, h)
                close()
            }
            drawPath(area, Brush.verticalGradient(listOf(accent.copy(alpha = 0.30f), accent.copy(alpha = 0f))))
            drawPath(line, accent, style = Stroke(width = 3.dp.toPx(), cap = StrokeCap.Round))
            pts.forEachIndexed { i, p ->
                val big = i == active
                drawCircle(Color.White, if (big) 9.dp.toPx() else 6.dp.toPx(), p)
                drawCircle(accent, if (big) 9.dp.toPx() else 6.dp.toPx(), p, style = Stroke(2.5.dp.toPx()))
            }
        }
        // 频率刻度：只标几个，避免 20 段时挤在一起
        Row(Modifier.fillMaxWidth().padding(top = 4.dp)) {
            val step = maxOf(1, bands.size / 5)
            bands.forEachIndexed { i, b ->
                if (i % step == 0 || i == bands.lastIndex) {
                    Text(freqLabel(b.frequency), style = labelStyle, color = colors.secondaryContent,
                        modifier = Modifier.weight(1f), textAlign = TextAlign.Center)
                }
            }
        }
        if (active >= 0) {
            val b = bands[active]
            Text(
                "${freqLabel(b.frequency)} Hz  ${dB(overrides[active] ?: b.gain)} dB",
                style = IosTypography.footnote, color = colors.content,
                modifier = Modifier.fillMaxWidth().padding(top = 6.dp), textAlign = TextAlign.Center,
            )
        }
    }
}
