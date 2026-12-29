package org.lunaris.dolby.glass

import android.app.Activity
import android.graphics.Bitmap
import android.widget.Toast
import androidx.activity.compose.rememberLauncherForActivityResult
import androidx.activity.result.PickVisualMediaRequest
import androidx.activity.result.contract.ActivityResultContracts
import androidx.compose.foundation.Canvas
import androidx.compose.foundation.background
import androidx.compose.foundation.clickable
import androidx.compose.foundation.gestures.awaitEachGesture
import androidx.compose.foundation.gestures.awaitFirstDown
import androidx.compose.foundation.gestures.calculateCentroid
import androidx.compose.foundation.gestures.calculatePan
import androidx.compose.foundation.gestures.calculateZoom
import androidx.compose.foundation.gestures.detectTapGestures
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.BoxWithConstraints
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.heightIn
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.safeDrawingPadding
import androidx.compose.foundation.layout.size
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.DisposableEffect
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.rememberCoroutineScope
import androidx.compose.runtime.rememberUpdatedState
import androidx.compose.runtime.saveable.listSaver
import androidx.compose.runtime.saveable.rememberSaveable
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.draw.clipToBounds
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.geometry.Size
import androidx.compose.ui.graphics.ClipOp
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.drawscope.Stroke
import androidx.compose.ui.graphics.drawscope.clipRect
import androidx.compose.ui.graphics.drawscope.drawIntoCanvas
import androidx.compose.ui.graphics.nativeCanvas
import androidx.compose.ui.input.pointer.changedToUp
import androidx.compose.ui.input.pointer.pointerInput
import androidx.compose.ui.input.pointer.positionChanged
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.platform.LocalView
import androidx.compose.ui.platform.LocalWindowInfo
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.semantics.CustomAccessibilityAction
import androidx.compose.ui.semantics.Role
import androidx.compose.ui.semantics.contentDescription
import androidx.compose.ui.semantics.customActions
import androidx.compose.ui.semantics.heading
import androidx.compose.ui.semantics.semantics
import androidx.compose.ui.semantics.stateDescription
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.unit.dp
import androidx.core.view.WindowCompat
import io.github.neoruaa.glasmio.core.GlassAppearance
import io.github.neoruaa.glasmio.core.GlasmioTheme
import io.github.neoruaa.glasmio.core.IosTypography
import io.github.neoruaa.glasmio.core.glasmioColorScheme
import io.github.neoruaa.glasmio.glass.GlasmioBackdropProvider
import io.github.neoruaa.glasmio.glass.render.backdrops.layerBackdrop
import io.github.neoruaa.glasmio.glass.render.backdrops.rememberLayerBackdrop
import io.github.neoruaa.glasmio.glass.trackBackdropPosition
import io.github.neoruaa.glasmio.icons.SfIcon
import kotlin.math.ln
import kotlin.math.min
import kotlin.math.pow
import kotlin.math.roundToInt
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.launch
import org.lunaris.dolby.R

/** 正在裁的那张；[fresh] 是刚从相册选的，取消就当没选过 */
class CropJob(val image: Bitmap, val start: Crop, val fresh: Boolean) {
    companion object { var current: CropJob? = null }
}

/** “外观”页的背景：选图、重新裁切、模糊、淡化、移除。整页的背景就是效果，不另外放预览 */
@Composable
fun androidx.compose.foundation.layout.ColumnScope.BackgroundRows(onCrop: () -> Unit) {
    val context = LocalContext.current
    val scope = rememberCoroutineScope()
    val dark = GlasmioTheme.colors.isDark
    var busy by remember { mutableStateOf(false) }
    fun crop(get: suspend () -> CropJob?) {
        if (busy) return
        busy = true
        scope.launch(Dispatchers.Main) {
            val job = runCatching { get() }.getOrNull()
            busy = false
            if (job == null) Toast.makeText(context, context.getString(R.string.bg_failed), Toast.LENGTH_SHORT).show()
            else { CropJob.current = job; onCrop() }
        }
    }
    val picker = rememberLauncherForActivityResult(ActivityResultContracts.PickVisualMedia()) { uri ->
        if (uri != null) crop { CropJob(BackgroundImage.open(context, uri), Crop(), true) }
    }
    val on = BackgroundImage.on
    ActionRow(
        stringResource(if (on) R.string.bg_change else R.string.bg_pick), "photo.fill",
        { if (!busy) picker.launch(PickVisualMediaRequest(ActivityResultContracts.PickVisualMedia.ImageOnly)) },
        first = true, tint = TileColors.dialogue,
    )
    Reveal(on) {
        ActionRow(stringResource(R.string.bg_recrop), "crop", {
            crop { BackgroundImage.reopen(context)?.let { CropJob(it, BackgroundImage.lastCrop(context), false) } }
        }, tint = TileColors.surround)
        LookSlider(
            stringResource(R.string.bg_blur), "${BackgroundImage.blur}%", BackgroundImage.blur, 100,
            stringResource(R.string.bg_blur_low), stringResource(R.string.bg_blur_high), { BackgroundImage.changeBlur(it) }, { BackgroundImage.commit(context) },
        )
        LookSlider(
            stringResource(R.string.bg_fade), "${BackgroundImage.fade(dark)}%", BackgroundImage.fade(dark), BackgroundImage.MAX_FADE,
            stringResource(R.string.bg_fade_low), stringResource(R.string.bg_fade_high), { BackgroundImage.changeFade(dark, it) }, { BackgroundImage.commit(context) },
        )
        ActionRow(
            stringResource(R.string.bg_reset), "arrow.counterclockwise", { BackgroundImage.reset(context) },
            tint = TileColors.leveler, enabled = !BackgroundImage.isDefault,
        )
    }
}

private val CropSaver = listSaver<Crop, Any>({ listOf(it.x, it.y, it.zoom, it.turns) }, { Crop(it[0] as Float, it[1] as Float, it[2] as Float, it[3] as Int) })

/**
 * 裁切：画框和屏幕一个形状，框里是什么，背景就是什么。拖动、双指缩放、双击放大；缩放也有滑杆，移动另有读屏操作。
 * 和系统相册的编辑页一样始终是深色，看图不受界面颜色影响。
 */
@Composable
fun BackgroundCropPage(onDone: () -> Unit) {
    val job = remember { CropJob.current }
    if (job == null) { LaunchedEffect(Unit) { onDone() }; return }   // 进程被系统收回后重进来，图已经不在了
    val context = LocalContext.current
    val haptic = rememberHaptics()
    val scope = rememberCoroutineScope()
    val screen = LocalWindowInfo.current.containerSize
    var crop by rememberSaveable(stateSaver = CropSaver) { mutableStateOf(job.start) }
    var touching by remember { mutableStateOf(false) }
    var saving by remember { mutableStateOf(false) }

    // 这一页是黑的，状态栏图标要用白的；离开时还原
    val view = LocalView.current
    val light = !GlasmioTheme.colors.isDark
    DisposableEffect(Unit) {
        val bars = (view.context as? Activity)?.window?.let { WindowCompat.getInsetsController(it, view) }
        fun set(v: Boolean) { bars?.isAppearanceLightStatusBars = v; bars?.isAppearanceLightNavigationBars = v }
        set(false)
        onDispose {
            set(light)
            if ((view.context as? Activity)?.isChangingConfigurations != true) CropJob.current = null   // 只是转了屏幕的话还要接着裁
        }
    }

    val accent = GlasmioTheme.colors.accent
    GlasmioTheme(isDark = true, colorScheme = remember(accent) { glasmioColorScheme(true, accent) }, appearance = GlassAppearance(glassDiffusion = 0.5f)) {
        val behind = rememberLayerBackdrop()
        Box(Modifier.fillMaxSize().background(Color.Black)) {
            Column(Modifier.fillMaxSize().safeDrawingPadding(), horizontalAlignment = Alignment.CenterHorizontally) {
                Row(Modifier.fillMaxWidth().padding(horizontal = 16.dp, vertical = 8.dp), verticalAlignment = Alignment.CenterVertically) {
                    CropButton(stringResource(R.string.cancel), { if (!saving) onDone() })
                    Text(
                        stringResource(R.string.bg_crop_title), style = IosTypography.headline, color = Color.White, textAlign = TextAlign.Center,
                        maxLines = 1, modifier = Modifier.weight(1f).semantics { heading() },
                    )
                    CropButton(stringResource(R.string.bg_done), {
                        if (!saving) {
                            saving = true
                            scope.launch(Dispatchers.Main) {
                                val r = runCatching { BackgroundImage.apply(context, job.image, crop, screen, job.fresh) }
                                saving = false
                                if (r.isSuccess) { haptic.confirm(); onDone() }
                                else Toast.makeText(context, context.getString(R.string.bg_failed), Toast.LENGTH_SHORT).show()
                            }
                        }
                    }, main = true)
                }
                BoxWithConstraints(Modifier.weight(1f).fillMaxWidth().clipToBounds()) {
                    val w = constraints.maxWidth.toFloat(); val h = constraints.maxHeight.toFloat()
                    val k = min(w * 0.86f / screen.width, h * 0.94f / screen.height)
                    val frame = Size(screen.width * k, screen.height * k)
                    val iw = job.image.width; val ih = job.image.height
                    LaunchedEffect(frame) { crop = crop.inside(iw, ih, frame) }
                    val now by rememberUpdatedState(frame)

                    /** 手指从 [at]（离画框中心多远）移动 [pan]、放大 [zoom] 倍；手指下面的那一点跟着手指走 */
                    fun move(at: Offset, pan: Offset, zoom: Float) {
                        val s = crop.scale(iw, ih, now)
                        val z = (crop.zoom * zoom).coerceIn(1f, Crop.MAX_ZOOM)
                        val s2 = s * z / crop.zoom
                        val rw = crop.width(iw, ih); val rh = crop.height(iw, ih)
                        val before = at - pan
                        crop = crop.copy(
                            x = crop.x + (before.x / s - at.x / s2) / rw, y = crop.y + (before.y / s - at.y / s2) / rh, zoom = z,
                        ).inside(iw, ih, now)
                    }
                    val step = frame.width * 0.15f
                    val moves = listOf(
                        R.string.bg_move_left to Offset(step, 0f), R.string.bg_move_right to Offset(-step, 0f),
                        R.string.bg_move_up to Offset(0f, step), R.string.bg_move_down to Offset(0f, -step),
                    ).map { (name, by) -> CustomAccessibilityAction(stringResource(name)) { move(Offset.Zero, by, 1f); true } }
                    val spoken = stringResource(R.string.bg_crop_area)
                    Canvas(
                        Modifier.fillMaxSize().layerBackdrop(behind).trackBackdropPosition(behind)
                            .semantics { contentDescription = spoken; customActions = moves }
                            .pointerInput(Unit) {
                                detectTapGestures(onDoubleTap = { p ->
                                    val at = p - Offset(size.width / 2f, size.height / 2f)
                                    haptic.tick()
                                    move(at, Offset.Zero, if (crop.zoom > 1.05f) 1f / crop.zoom else 2f)
                                })
                            }
                            .pointerInput(Unit) {
                                awaitEachGesture {
                                    awaitFirstDown(requireUnconsumed = false)
                                    touching = true
                                    try {
                                        do {
                                            val e = awaitPointerEvent()
                                            val pan = e.calculatePan(); val zoom = e.calculateZoom()
                                            if (pan != Offset.Zero || zoom != 1f) {
                                                move(e.calculateCentroid(useCurrent = true) - Offset(size.width / 2f, size.height / 2f), pan, zoom)
                                                e.changes.forEach { if (it.positionChanged()) it.consume() }
                                            }
                                        } while (e.changes.any { it.pressed && !it.changedToUp() })
                                    } finally { touching = false }
                                }
                            },
                    ) {
                        val at = Offset((size.width - frame.width) / 2f, (size.height - frame.height) / 2f)
                        val m = crop.matrix(iw, ih, frame).apply { postTranslate(at.x, at.y) }
                        drawIntoCanvas { it.nativeCanvas.drawBitmap(job.image, m, android.graphics.Paint(android.graphics.Paint.FILTER_BITMAP_FLAG)) }
                        // 框外压暗，看得到还剩哪些；手指按着时淡一点，方便找位置
                        clipRect(at.x, at.y, at.x + frame.width, at.y + frame.height, ClipOp.Difference) { drawRect(Color.Black.copy(alpha = if (touching) 0.5f else 0.7f)) }
                        if (touching) for (i in 1..2) {
                            val line = Color.White.copy(alpha = 0.45f)
                            drawLine(line, at + Offset(frame.width * i / 3f, 0f), at + Offset(frame.width * i / 3f, frame.height), 0.75.dp.toPx())
                            drawLine(line, at + Offset(0f, frame.height * i / 3f), at + Offset(frame.width, frame.height * i / 3f), 0.75.dp.toPx())
                        }
                        val edge = 1.5.dp.toPx()
                        drawRect(Color.White, at - Offset(edge / 2, edge / 2), Size(frame.width + edge, frame.height + edge), style = Stroke(edge))
                    }
                }
                GlasmioBackdropProvider(behind) {
                    Row(
                        Modifier.fillMaxWidth().padding(start = 20.dp, end = 12.dp, top = 8.dp),
                        horizontalArrangement = Arrangement.spacedBy(10.dp), verticalAlignment = Alignment.CenterVertically,
                    ) {
                        SfIcon("minus.magnifyingglass", null, tint = Color.White, size = 20.dp)
                        // 滑杆按倍数的比例走，放大一倍在哪里拖都是一样长
                        val zoomName = stringResource(R.string.bg_zoom)
                        LiquidSlider(
                            value = ln(crop.zoom) / ln(Crop.MAX_ZOOM),
                            onValueChange = { v ->
                                crop = crop.copy(zoom = Crop.MAX_ZOOM.pow(v)).inside(job.image.width, job.image.height, Size(screen.width.toFloat(), screen.height.toFloat()))
                            },
                            modifier = Modifier.weight(1f).semantics { contentDescription = zoomName; stateDescription = "${(crop.zoom * 100).roundToInt()}%" },
                        )
                        SfIcon("plus.magnifyingglass", null, tint = Color.White, size = 20.dp)
                        Box(
                            Modifier.size(44.dp).clip(CapsuleShape).background(Color(0xFF2C2C2E))
                                .clickable(role = Role.Button) { haptic.tick(); crop = crop.turned().inside(job.image.width, job.image.height, Size(screen.width.toFloat(), screen.height.toFloat())) },
                            contentAlignment = Alignment.Center,
                        ) { SfIcon("rotate.right", stringResource(R.string.bg_rotate), tint = Color.White, size = 20.dp) }
                    }
                }
                Text(
                    stringResource(R.string.bg_crop_hint), style = IosTypography.footnote, color = Color.White.copy(alpha = 0.75f),
                    textAlign = TextAlign.Center, modifier = Modifier.padding(horizontal = 24.dp, vertical = 10.dp),
                )
            }
        }
    }
}

/** 顶上的“取消”“完成”：完成是这一页唯一的主操作，实色；触摸范围 44dp */
@Composable
private fun CropButton(text: String, onClick: () -> Unit, main: Boolean = false) {
    Box(
        Modifier.heightIn(min = 44.dp).clip(CapsuleShape).background(if (main) GlasmioTheme.colors.prominentContainer.copy(alpha = 1f) else Color(0xFF2C2C2E))
            .clickable(role = Role.Button, onClick = onClick).padding(horizontal = 18.dp, vertical = 10.dp),
        contentAlignment = Alignment.Center,
    ) { Text(text, style = IosTypography.body.copy(fontWeight = if (main) FontWeight.SemiBold else FontWeight.Normal), color = Color.White, maxLines = 1) }
}
