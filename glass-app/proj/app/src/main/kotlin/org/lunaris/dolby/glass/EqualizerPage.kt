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
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.width
import androidx.compose.material3.Text
import androidx.compose.animation.togetherWith
import androidx.compose.animation.core.VisibilityThreshold
import androidx.compose.runtime.Composable
import kotlinx.coroutines.launch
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
import androidx.compose.ui.semantics.selected
import androidx.compose.ui.text.drawText
import androidx.compose.ui.text.input.TextFieldValue
import androidx.compose.ui.text.rememberTextMeasurer
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.dp
import androidx.lifecycle.compose.collectAsStateWithLifecycle
import io.github.neoruaa.glasmio.core.GlasmioTheme
import io.github.neoruaa.glasmio.core.IosTypography
import io.github.neoruaa.glasmio.icons.SfIcon
import io.github.neoruaa.glasmio.ui.GlasmioAlertButtonRole
import io.github.neoruaa.glasmio.ui.GlasmioAlertButtonSpec
import io.github.neoruaa.glasmio.ui.GlasmioAlertDialog
import io.github.neoruaa.glasmio.ui.GlasmioAlertTextField
import io.github.neoruaa.glasmio.ui.GlasmioIconButton
import io.github.neoruaa.glasmio.ui.GlasmioListRow
import java.util.Locale
import kotlin.math.abs
import kotlin.math.log10
import kotlin.math.roundToInt
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.withContext
import org.lunaris.dolby.R
import org.lunaris.dolby.domain.models.BandGain
import org.lunaris.dolby.fix.EffectFix
import org.lunaris.dolby.domain.models.BandMode
import org.lunaris.dolby.domain.models.EqualizerPreset
import org.lunaris.dolby.domain.models.EqualizerUiState
import org.lunaris.dolby.ui.viewmodel.EqualizerViewModel

/** 增益以 1/16 dB 为单位（杜比核心的单位，见 app/src/org/lunaris/dolby/fix/EqBands.java），范围 ±12 dB。 */
internal const val GAIN_UNIT = 16
internal const val GAIN_LIMIT = 12 * GAIN_UNIT
private const val GAIN_STEP = GAIN_UNIT / 2   // 拖一格 0.5 dB

private fun dB(gain: Int) = if (gain == 0) "0.0" else String.format(Locale.ROOT, "%+.1f", gain / GAIN_UNIT.toFloat()).replace('-', '−')

private fun freqLabel(hz: Int) = if (hz >= 1000) {
    val k = hz / 1000f
    if (k == k.toInt().toFloat()) "${k.toInt()}k" else String.format(Locale.ROOT, "%.1fk", k)
} else hz.toString()

@OptIn(ExperimentalLayoutApi::class)
@Composable
fun EqualizerPage(vm: EqualizerViewModel, onImportExport: () -> Unit, listState: LazyListState = rememberPageListState()) {
    val context = LocalContext.current
    val state by vm.uiState.collectAsStateWithLifecycle()
    val appliedAutoEq by vm.currentAppliedAutoEqId.collectAsStateWithLifecycle()
    var sliders by androidx.compose.runtime.saveable.rememberSaveable { mutableStateOf(false) }
    var newPreset by remember { mutableStateOf(false) }
    var presetName by remember { mutableStateOf(TextFieldValue()) }
    var confirmReset by remember { mutableStateOf(false) }
    var confirmDelete by remember { mutableStateOf<EqualizerPreset?>(null) }

    LaunchedEffect(Unit) { vm.initAutoEq(context) }
    // 点过的预设：写进去没有要读回来才知道。没写进去就再试一次，还不行就把原因摆出来，不能让人觉得“点了没反应”
    val latest by rememberUpdatedState(state)
    var tapped by remember { mutableStateOf<EqualizerPreset?>(null) }
    var before by remember { mutableStateOf(emptyList<BandGain>()) }
    var taps by remember { mutableStateOf(0) }
    var failure by remember { mutableStateOf<Int?>(null) }
    var detail by remember { mutableStateOf("") }
    LaunchedEffect(Unit) {
        failure = EqDoctor.blocked(context)
        // 音频服务重启过，手里的连接就断了，读出来全是 0：先连回去再显示
        if (failure == null && withContext(Dispatchers.IO) { EffectFix.dead(vm) && EffectFix.reconnect(vm) }) vm.loadEqualizer()
    }
    LaunchedEffect(taps) {
        val want = tapped ?: return@LaunchedEffect
        val old = before
        fun ok() = (latest as? EqualizerUiState.Success)?.let { !EqDoctor.ignored(it, want, old) } == true
        kotlinx.coroutines.delay(600)
        // 连接断着时读回来全是 0，看着像“变了”，不能当成写进去了
        suspend fun done() = ok() && !withContext(Dispatchers.IO) { EffectFix.dead(vm) }
        if (!done()) { DbgLog.w("DolbyGlass", "eq: preset ${want.name} not applied, reconnect"); withContext(Dispatchers.IO) { EffectFix.reconnect(vm) }; vm.setPreset(want); kotlinx.coroutines.delay(900) }
        val fine = done()
        detail = if (fine) "" else withContext(Dispatchers.IO) { EffectFix.describe(vm) }
        failure = if (fine) null else EqDoctor.blocked(context) ?: R.string.eq_fail_busy
        DbgLog.i("DolbyGlass", "eq: preset ${want.name} applied=$fine")
    }
    val choose: (EqualizerPreset) -> Unit = { before = (latest as? EqualizerUiState.Success)?.bandGains.orEmpty(); tapped = it; taps++; vm.setPreset(it) }
    var showAutoEq by remember { mutableStateOf(false) }
    var appliedName by remember { mutableStateOf<String?>(null) }
    val autoEqNames = rememberAutoEqNames(vm)

    DolbyPage(
        title = stringResource(R.string.equalizer),
        listState = listState,
        actions = {
            GlasmioIconButton(onClick = onImportExport) {
                SfIcon("square.and.arrow.up.on.square", stringResource(R.string.presets_title), size = 20.dp)
            }
        },
    ) {
        val ui = state as? EqualizerUiState.Success
        if (ui == null) {
            // 读取出错时原来一直停在“正在加载”
            val error = state as? EqualizerUiState.Error
            if (error == null) item { LoadingText(stringResource(R.string.loading)) }
            else item { EqFailure(stringResource(failure ?: R.string.eq_fail_read) + "\n" + error.message) { vm.loadEqualizer() } }
            return@DolbyPage
        }
        failure?.let { why -> item(key = "eqFailure") { EqFailure(stringResource(why) + if (detail.isEmpty()) "" else "\n" + stringResource(R.string.eq_fail_detail, detail)) { val t = tapped; if (t != null) choose(t) else { failure = EqDoctor.blocked(context); vm.loadEqualizer() } } } }
        val editable = vm.canEditCurrentPreset()
        val current = ui.currentPreset

        // 预设：一行横向滑动，自动滚到当前那个
        item {
            val rowState = rememberLazyListState()
            // 几个预设的增益一样时，按增益只认得出排在前面的那个：刚点的那个也对得上，就算它
            val sel = tapped?.takeIf { EqDoctor.applied(ui, it) }?.let { t -> ui.presets.indexOfFirst { it.name == t.name } }?.takeIf { it >= 0 }
                ?: ui.presets.indexOfFirst { it.name == current.name }
            LaunchedEffect(sel) { if (sel >= 0) rowState.animateScrollToItem((sel - 1).coerceAtLeast(0)) }
            LazyRow(
                state = rowState,
                horizontalArrangement = Arrangement.spacedBy(8.dp),
                contentPadding = androidx.compose.foundation.layout.PaddingValues(horizontal = GlowBleed, vertical = 2.dp + GlowBleed),   // 柔光不被裁掉
                modifier = Modifier.fillMaxWidth().glowBleed(),
            ) {
                items(ui.presets.size) { i ->
                    val p = ui.presets[i]
                    GlassChip(
                        onClick = { choose(p) },
                        prominent = i == sel,
                        modifier = Modifier.glassGlow(CapsuleShape, tint = if (i == sel) TileColors.accent else null).semantics { selected = i == sel },
                    ) {
                        Text(p.name, maxLines = 1)
                    }
                }
            }
        }

        // 当前预设是别的段数存的：原 App 这时只读，给出原因和切换按钮
        if (!editable) {
            item {
                GlassGroup {
                    GlasmioListRow(
                        title = stringResource(R.string.eq_readonly_title, stringResource(R.string.eq_bands, current.bandMode.bandCount)),
                        subtitle = stringResource(R.string.eq_readonly_summary, stringResource(R.string.eq_bands, ui.bandMode.bandCount)),
                        leading = { IconTile("lock.fill", TileColors.treble) },
                        showTopSeparator = false,
                    )
                    GlassChip(
                        onClick = { vm.setBandMode(current.bandMode) },
                        prominent = true,
                        modifier = Modifier.fillMaxWidth().padding(start = 16.dp, end = 16.dp, bottom = 14.dp),
                    ) {
                        Text(stringResource(R.string.eq_switch_bands, stringResource(R.string.eq_bands, current.bandMode.bandCount)))
                    }
                }
            }
        }

        // 这一页的主角：预设名和正在调的数值、曲线（或滑杆）、切换
        item {
            GlassGroup {
                var reading by remember { mutableStateOf<String?>(null) }
                Row(
                    Modifier.fillMaxWidth().padding(start = 16.dp, end = 12.dp, top = 12.dp),
                    verticalAlignment = Alignment.CenterVertically,
                ) {
                    Column(Modifier.weight(1f)) {
                        Text(current.name, style = IosTypography.headline, color = GlasmioTheme.colors.content, maxLines = 1, overflow = TextOverflow.Ellipsis)
                        // 拖动时这一行换成频点和增益，不另外加一行，卡片高度不会跳
                        Text(
                            reading ?: stringResource(R.string.eq_bands, ui.bandMode.bandCount),
                            style = IosTypography.subheadline.copy(fontFeatureSettings = "tnum"),
                            color = if (reading != null) GlasmioTheme.colors.content else GlasmioTheme.colors.secondaryContent, maxLines = 1,
                        )
                    }
                    Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                        GlassRound(onClick = { presetName = TextFieldValue(); newPreset = true }) {
                            SfIcon("plus", stringResource(R.string.dolby_geq_new_preset), size = 19.dp)
                        }
                        GlassRound(onClick = { confirmReset = true }, enabled = editable) {
                            SfIcon("arrow.counterclockwise", stringResource(R.string.dolby_geq_reset_gains), size = 19.dp)
                        }
                        if (current.isUserDefined) {
                            GlassRound(onClick = { confirmDelete = current }) {
                                SfIcon("trash", stringResource(R.string.dolby_geq_delete_preset), tint = GlasmioTheme.colors.destructive, size = 19.dp)
                            }
                        }
                    }
                }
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
                        Column(Modifier.fillMaxWidth().padding(top = 8.dp, bottom = 4.dp)) {
                            ui.bandGains.forEachIndexed { i, band ->
                                BandSlider(band, editable) { vm.setBandGain(i, it) }
                            }
                        }
                    } else {
                        ResponseCurve(ui.bandGains, editable, { reading = it }) { index, gain -> vm.setBandGain(index, gain) }
                    }
                }
                GlassSegments(
                    items = listOf(false to stringResource(R.string.equalizer_curve), true to stringResource(R.string.equalizer_sliders)),
                    selected = sliders,
                    onSelected = { sliders = it },
                    modifier = Modifier.fillMaxWidth().padding(start = 16.dp, end = 16.dp, top = 6.dp, bottom = 16.dp),
                )
            }
        }
        item { Footer(stringResource(if (!editable) R.string.eq_readonly_hint else if (sliders) R.string.eq_slider_hint else R.string.eq_curve_hint)) }

        // AutoEQ：点开弹出列表（和原版一样可浏览全部配置）
        item {
            AutoEqCard(
                appliedId = appliedAutoEq,
                appliedName = appliedAutoEq?.let { appliedName ?: autoEqNames[it] },
                onOpen = { showAutoEq = true },
            )
        }

        // 频段数
        item { SectionHeader(stringResource(R.string.eq_band_count)) }
        item {
            GlassGroup {
                GlassSegments(
                    items = BandMode.entries.map { it to stringResource(R.string.eq_bands, it.bandCount) },
                    selected = ui.bandMode,
                    onSelected = { vm.setBandMode(it) },
                    modifier = Modifier.fillMaxWidth().padding(16.dp),
                )
            }
        }
        item { Footer(stringResource(R.string.eq_band_hint)) }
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

/** 均衡器写不进杜比、或读不出来：说清原因，给一个重试 */
@Composable
private fun EqFailure(why: String, onRetry: () -> Unit) {
    GlassGroup {
        GlasmioListRow(
            title = stringResource(R.string.eq_fail_title),
            subtitle = why,
            leading = { IconTile("exclamationmark.triangle.fill", TileColors.treble) },
            showTopSeparator = false,
        )
        GlassChip(onClick = onRetry, prominent = true, modifier = Modifier.fillMaxWidth().padding(start = 16.dp, end = 16.dp, bottom = 14.dp)) {
            Text(stringResource(R.string.eq_fail_retry))
        }
    }
}

/** 滑杆模式的一行：频率、滑杆、当前增益。拖动时只改显示，松手才写入。 */
@Composable
private fun BandSlider(band: BandGain, editable: Boolean, onCommit: (Int) -> Unit) {
    var dragging by remember(band.frequency) { mutableFloatStateOf(Float.NaN) }
    var committed by remember(band.frequency, band.gain) { mutableStateOf<Int?>(null) }
    val shown = if (!dragging.isNaN()) dragging else (committed ?: band.gain) / GAIN_UNIT.toFloat()
    Row(
        Modifier.fillMaxWidth().padding(horizontal = 16.dp, vertical = 4.dp),
        verticalAlignment = Alignment.CenterVertically,
    ) {
        Text(freqLabel(band.frequency), style = IosTypography.footnote, color = GlasmioTheme.colors.secondaryContent,
            modifier = Modifier.width(44.dp))
        LiquidSlider(
            value = shown.coerceIn(-12f, 12f),
            onValueChange = { dragging = (it * 2).roundToInt() / 2f },
            valueRange = -12f..12f,
            enabled = editable,
            onValueChangeFinished = {
                if (!dragging.isNaN()) {
                    val g = (dragging * GAIN_UNIT).roundToInt()
                    committed = g
                    onCommit(g)
                }
                dragging = Float.NaN
            },
            modifier = Modifier.weight(1f).semantics { contentDescription = "${freqLabel(band.frequency)} Hz" },
        )
        Text(dB((shown * GAIN_UNIT).roundToInt()), style = IosTypography.footnote, color = GlasmioTheme.colors.content,
            textAlign = TextAlign.End, modifier = Modifier.width(48.dp))
    }
}

/**
 * 频响曲线：横轴按对数频率排，纵轴 ±12 dB；颜色填在曲线和 0 dB 之间，一眼看出哪里加了、哪里减了。
 * 按住曲线上下拖就能改最近的频点，松手才写入；正在调的频点和数值由 [onReading] 交给卡片标题那一行显示。
 */
@Composable
private fun ResponseCurve(bands: List<BandGain>, editable: Boolean, onReading: (String?) -> Unit, onCommit: (Int, Int) -> Unit) {
    val colors = GlasmioTheme.colors
    val accent = colors.accent
    val view = LocalView.current
    // 拖动中和刚松手时的增益；同一个表在手势协程里一直用，杜比回读到新曲线后清掉
    val overrides = remember { mutableStateMapOf<Int, Int>() }
    var active by remember { mutableStateOf(-1) }
    val currentBands by rememberUpdatedState(bands)
    val currentCommit by rememberUpdatedState(onCommit)
    val currentReading by rememberUpdatedState(onReading)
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
    val measurer = rememberTextMeasurer()
    val axis = IosTypography.caption2.copy(color = colors.secondaryContent, fontFeatureSettings = "tnum")
    val grid = colors.separator
    // 读屏：念出最高和最低的频点；要逐段调，用“滑杆”
    val high = bands.maxByOrNull { it.gain }
    val low = bands.minByOrNull { it.gain }
    val spoken = if (high == null || low == null) "" else stringResource(R.string.eq_curve_spoken, "${freqLabel(high.frequency)} Hz ${dB(high.gain)} dB", "${freqLabel(low.frequency)} Hz ${dB(low.gain)} dB")

    Canvas(
        Modifier
            .fillMaxWidth()
            .padding(start = 12.dp, end = 16.dp, top = 10.dp, bottom = 8.dp)
            .height(236.dp)
            .semantics { contentDescription = spoken }
            .pointerInput(editable, bands.size) {
                if (!editable) return@pointerInput
                val plot = EqPlot(size.width.toFloat(), size.height.toFloat(), density, fontScale)
                // 手指按下就选中最近的频点，上下拖直接改增益；曲线区域里的拖动不再滚动页面
                awaitEachGesture {
                    val down = awaitFirstDown(requireUnconsumed = false)
                    down.consume()
                    val idx = currentBands.indices.minByOrNull { abs(plot.x(currentBands, it) - down.position.x) } ?: return@awaitEachGesture
                    active = idx
                    fun read() = currentReading("${freqLabel(currentBands[idx].frequency)} Hz   ${dB(overrides[idx] ?: currentBands[idx].gain)} dB")
                    read()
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
                        val g = plot.gain(change.position.y)
                        if (overrides[idx] != g) {
                            overrides[idx] = g
                            read()
                            view.performHapticFeedback(HapticFeedbackConstants.CLOCK_TICK)
                        }
                    }
                    overrides[idx]?.let { currentCommit(idx, it) }
                    active = -1
                    currentReading(null)
                }
            },
    ) {
        val plot = EqPlot(size.width, size.height, density, fontScale)
        // 纵轴：+12 / 0 / −12 dB
        for ((g, t) in listOf(GAIN_LIMIT to "+12", 0 to "0", -GAIN_LIMIT to "−12")) {
            val y = plot.y(g.toFloat())
            drawLine(grid, Offset(plot.left, y), Offset(size.width, y), strokeWidth = if (g == 0) 1.5.dp.toPx() else 1f)
            val m = measurer.measure(t, axis)
            drawText(m, topLeft = Offset(plot.left - 8.dp.toPx() - m.size.width, y - m.size.height / 2f))
        }
        if (bands.isEmpty()) return@Canvas
        // 横轴：每个刻度都在它那个频点的正下方，挤不下的跳过
        var edge = -1f
        val marks = ArrayList<Int>()
        val lastText = measurer.measure(freqLabel(bands.last().frequency), axis)
        val lastLeft = (plot.x(bands, bands.lastIndex) - lastText.size.width / 2f).coerceAtMost(size.width - lastText.size.width)
        bands.forEachIndexed { i, b ->
            val m = if (i == bands.lastIndex) lastText else measurer.measure(freqLabel(b.frequency), axis)
            val x = plot.x(bands, i)
            val left = if (i == bands.lastIndex) lastLeft else x - m.size.width / 2f
            val fits = left > edge + 9.dp.toPx() && (i == bands.lastIndex || left + m.size.width + 9.dp.toPx() < lastLeft)
            if (i == 0 || i == bands.lastIndex || fits) {
                drawText(m, topLeft = Offset(left, size.height - m.size.height))
                edge = left + m.size.width
                marks += i
            }
        }
        for (i in marks) plot.x(bands, i).let { drawLine(grid.copy(alpha = grid.alpha * 0.6f), Offset(it, plot.top), Offset(it, plot.bottom), 1f) }

        val pts = bands.mapIndexed { i, b -> Offset(plot.x(bands, i), plot.y(overrides[i]?.toFloat() ?: anims.getOrNull(i)?.value ?: b.gain.toFloat())) }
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
        val zero = plot.y(0f)
        val area = Path().apply {
            addPath(line)
            lineTo(pts.last().x, zero)
            lineTo(pts.first().x, zero)
            close()
        }
        drawPath(area, Brush.verticalGradient(0f to accent.copy(alpha = 0.34f), 0.5f to accent.copy(alpha = 0.06f), 1f to accent.copy(alpha = 0.34f), startY = plot.top, endY = plot.bottom))
        if (active in pts.indices) drawLine(accent.copy(alpha = 0.5f), Offset(pts[active].x, zero), pts[active], 1.5.dp.toPx())
        drawPath(line, accent, style = Stroke(width = 2.5.dp.toPx(), cap = StrokeCap.Round))
        val r = if (bands.size > 12) 4.5.dp.toPx() else 6.dp.toPx()
        pts.forEachIndexed { i, p ->
            val k = if (i == active) 1.6f else 1f
            if (i == active) drawCircle(accent.copy(alpha = 0.22f), r * 3f, p)
            drawCircle(Color.White, r * k, p)
            drawCircle(accent, r * k, p, style = Stroke(2.5.dp.toPx()))
        }
    }
}

/** 频响图的坐标：手势和绘制用同一套换算 */
private class EqPlot(width: Float, height: Float, density: Float, fontScale: Float) {
    private val dp = density
    val left = 30f * dp * fontScale.coerceAtMost(1.6f)
    private val x0 = left + 12f * dp
    private val x1 = width - 12f * dp
    val top = 12f * dp
    val bottom = height - 26f * dp * fontScale.coerceAtMost(1.6f)
    private val mid = (top + bottom) / 2f
    private val span = (bottom - top) / 2f

    fun x(bands: List<BandGain>, i: Int): Float {
        val lo = log10(bands.first().frequency.toFloat()); val hi = log10(bands.last().frequency.toFloat())
        return if (hi == lo) (x0 + x1) / 2f else x0 + (log10(bands[i].frequency.toFloat()) - lo) / (hi - lo) * (x1 - x0)
    }
    fun y(gain: Float): Float = mid - gain / GAIN_LIMIT * span
    /** 0.5 dB 一档 */
    fun gain(y: Float): Int = ((mid - y) / span * GAIN_LIMIT / GAIN_STEP).roundToInt().times(GAIN_STEP).coerceIn(-GAIN_LIMIT, GAIN_LIMIT)
}
