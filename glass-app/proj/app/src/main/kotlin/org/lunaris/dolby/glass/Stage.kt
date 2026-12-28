package org.lunaris.dolby.glass

import androidx.compose.animation.core.Animatable
import androidx.compose.animation.core.animateFloatAsState
import androidx.compose.animation.core.tween
import androidx.compose.foundation.Canvas
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.State
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Modifier
import androidx.compose.ui.geometry.CornerRadius
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.geometry.Size
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.Path
import androidx.compose.ui.graphics.StrokeCap
import androidx.compose.ui.graphics.drawscope.DrawScope
import androidx.compose.ui.graphics.drawscope.Stroke
import androidx.compose.ui.graphics.drawscope.scale
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.semantics.clearAndSetSemantics
import androidx.compose.ui.text.TextMeasurer
import androidx.compose.ui.text.drawText
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.rememberTextMeasurer
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.unit.dp
import io.github.neoruaa.glasmio.core.GlasmioTheme
import io.github.neoruaa.glasmio.core.IosTypography
import org.lunaris.dolby.R
import org.lunaris.dolby.domain.models.ProfileSettings
import org.lunaris.dolby.fix.SoundField
import kotlin.math.cos
import kotlin.math.min
import kotlin.math.sin

/**
 * 声场图画的东西，全都从当前设置算出来，不是装饰：
 * 声音在耳边还是在前方、左右拉多开、有没有侧后方和头顶的虚拟声道、对白和低音多强。
 * 只是示意，角度不等于真实的声像位置。
 */
data class Stage(
    val on: Boolean,
    val speaker: Boolean,
    /** 左右声道离正前方的角度 */
    val angle: Float,
    /** 离头多远：0.3 贴着耳朵，1 在外圈上 */
    val reach: Float,
    /** 侧面和后面的虚拟声道，0..1 */
    val surround: Float = 0f,
    /** 头顶的虚拟声道，0..1 */
    val height: Float = 0f,
    /** 对白增强，0..1 */
    val center: Float = 0f,
    /** 低音，0..1 */
    val bass: Float = 0f,
)

/** 把设置换成图。[spatial] 手机的空间音频在渲染声场；[dynamic] “动态”场景由杜比自己调，不按设置画 */
fun stageOf(enabled: Boolean, speaker: Boolean, dynamic: Boolean, spatial: Boolean, ps: ProfileSettings, field: SoundFieldState): Stage {
    val width = field.level(if (speaker) SoundField.SPEAKER else SoundField.HEADPHONE)
    val plain = if (speaker) Stage(enabled, true, 13f, 1f) else Stage(enabled, false, 90f, 0.30f)
    if (!enabled) return plain
    val bass = if (dynamic) 0.4f else ps.bassLevel / 100f * 0.8f + if (speaker && field.bass) 0.2f else 0f
    val center = if (dynamic || !ps.dialogueEnhancerEnabled || (!speaker && spatial)) 0f else 0.45f + ps.dialogueEnhancerAmount / 12f * 0.55f
    return when {
        speaker && field.crosstalk -> plain.copy(angle = 64f, surround = 0.35f, center = center, bass = bass)
        speaker && ps.speakerVirtualizerEnabled -> plain.copy(angle = 34f + 9f * width, surround = 0.5f, center = center, bass = bass)
        speaker -> plain.copy(angle = 13f + 9f * width, center = center, bass = bass)
        spatial -> plain.copy(angle = 30f, reach = 1f, surround = 1f, height = 1f, bass = bass)
        ps.headphoneVirtualizerEnabled -> plain.copy(
            angle = 30f + 9f * width, reach = 1f, center = center, bass = bass,
            surround = when (field.level(SoundField.STYLE)) { 1 -> 0.35f; 2 -> 0.85f; else -> 0.55f },
        )
        else -> plain.copy(reach = 0.30f + 0.13f * width, center = center, bass = bass)
    }
}

/** 图下面那句话：现在声场是谁做的、多宽 */
@Composable
fun stageCaption(enabled: Boolean, speaker: Boolean, dynamic: Boolean, spatial: Boolean, ps: ProfileSettings, field: SoundFieldState): String {
    val width = field.level(if (speaker) SoundField.SPEAKER else SoundField.HEADPHONE)
    val wide = when (width) {
        1 -> stringResource(R.string.stage_wide)
        2 -> stringResource(R.string.stage_wider)
        3 -> stringResource(R.string.stage_widest)
        else -> null
    }
    val virtual = if (speaker) ps.speakerVirtualizerEnabled else ps.headphoneVirtualizerEnabled
    return when {
        !enabled -> stringResource(R.string.stage_off)
        !speaker && spatial -> stringResource(R.string.stage_spatial)
        dynamic -> stringResource(R.string.stage_dynamic)
        speaker && field.crosstalk -> stringResource(R.string.stage_crosstalk)
        virtual -> listOfNotNull(stringResource(R.string.stage_virtual), wide).joinToString(" · ")
        wide != null -> wide
        else -> stringResource(if (speaker) R.string.stage_plain_speaker else R.string.stage_plain_headphones)
    }
}

/** 图和下面那句话。设置变了，图用弹簧变过去，并从头那里荡出一圈波，表示已经生效 */
@Composable
fun StageView(stage: Stage, caption: String, color: Color, modifier: Modifier = Modifier) {
    val spec = IosMotion.smooth(0.001f)
    @Composable fun follow(v: Float): State<Float> = animateFloatAsState(v, spec, label = "stage")
    val on = follow(if (stage.on) 1f else 0f)
    val angle = animateFloatAsState(stage.angle, IosMotion.smooth(0.05f), label = "stageAngle")
    val reach = follow(stage.reach)
    val surround = follow(stage.surround)
    val height = follow(stage.height)
    val center = follow(stage.center)
    val bass = follow(stage.bass)
    val phone = follow(if (stage.speaker) 1f else 0f)

    val ripple = remember { Animatable(1f) }
    var last by remember { mutableStateOf(stage) }
    LaunchedEffect(stage) {
        if (stage != last && stage.on) { last = stage; ripple.snapTo(0f); ripple.animateTo(1f, tween(900)) } else last = stage
    }

    val dark = GlasmioTheme.colors.isDark
    val ink = GlasmioTheme.colors.content
    val measurer = rememberTextMeasurer()
    val label = IosTypography.caption2.copy(fontWeight = FontWeight.Bold)
    Canvas(modifier.fillMaxWidth().height(150.dp).clearAndSetSemantics {}) {
        drawStage(on.value, angle.value, reach.value, surround.value, height.value, center.value, bass.value, phone.value, ripple.value, color, ink, dark, measurer, label)
    }
    Text(
        caption, style = IosTypography.footnote, color = GlasmioTheme.colors.secondaryContent, textAlign = TextAlign.Center,
        modifier = Modifier.fillMaxWidth().padding(start = 16.dp, end = 16.dp, bottom = 14.dp),
    )
}

/** 从斜上方往下看：头在中间，外圈是一个压扁的圆，上边是前方，下边是身后 */
private fun DrawScope.drawStage(
    on: Float, angle: Float, reach: Float, surround: Float, height: Float, center: Float, bass: Float, phone: Float, ripple: Float,
    color: Color, ink: Color, dark: Boolean, measurer: TextMeasurer, label: androidx.compose.ui.text.TextStyle,
) {
    val c = Offset(size.width / 2f, size.height * 0.60f)
    val a = min(size.width * 0.37f, 150.dp.toPx())
    val b = a * 0.40f
    val lit = androidx.compose.ui.graphics.lerp(ink.copy(alpha = 0.45f), color, on)
    fun at(az: Float, r: Float, up: Float = 0f): Offset {
        val t = Math.toRadians(az.toDouble()).toFloat()
        return Offset(c.x + a * r * sin(t), c.y - b * r * cos(t) - up * size.height * 0.36f)
    }
    fun flat(block: DrawScope.() -> Unit) = scale(1f, b / a, c) { block() }

    // 声场：头周围的一片光，拉得越开越宽，低音越多中间越浓
    val spread = (sin(Math.toRadians(angle.coerceIn(0f, 90f).toDouble())).toFloat() * reach).coerceIn(0.2f, 1f)
    if (on > 0.01f) flat {
        val r = a * (0.85f + 0.45f * spread + 0.15f * surround)
        drawCircle(Brush.radialGradient(0f to color.copy(alpha = (if (dark) 0.40f else 0.26f) * on), 0.55f to color.copy(alpha = (if (dark) 0.16f else 0.10f) * on), 1f to color.copy(alpha = 0f), center = c, radius = r), r, c)
        val rb = a * (0.30f + 0.38f * bass)
        if (bass > 0.01f) drawCircle(Brush.radialGradient(0f to color.copy(alpha = 0.55f * bass * on), 1f to color.copy(alpha = 0f), center = c, radius = rb), rb, c)
    }
    // 三圈：前面（上边）亮，身后淡
    for ((r, k) in listOf(0.52f to 0.6f, 0.76f to 0.8f, 1f to 1f)) {
        val s = Size(2 * a * r, 2 * b * r)
        val top = c.y - b * r
        drawOval(
            Brush.verticalGradient(listOf(lit.copy(alpha = 0.55f * k), lit.copy(alpha = 0.14f * k)), startY = top, endY = top + s.height),
            topLeft = Offset(c.x - a * r, top), size = s, style = Stroke(1.dp.toPx()),
        )
    }
    // 设置刚变时荡出去的一圈
    if (ripple < 1f) {
        val r = 0.2f + 1.05f * ripple
        drawOval(color.copy(alpha = 0.7f * (1f - ripple)), topLeft = Offset(c.x - a * r, c.y - b * r), size = Size(2 * a * r, 2 * b * r), style = Stroke((3f - 2f * ripple).dp.toPx()))
    }

    // 虚拟声道：小点，越靠前越小
    fun dot(p: Offset, r: Float, strength: Float) {
        if (strength <= 0.01f) return
        val glow = r * 3.2f
        drawCircle(Brush.radialGradient(listOf(color.copy(alpha = 0.45f * strength), color.copy(alpha = 0f)), p, glow), glow, p)
        drawCircle(color.copy(alpha = strength.coerceIn(0f, 1f)), r, p)
    }
    if (height > 0.01f) for (az in floatArrayOf(-42f, 42f, -138f, 138f)) {
        val p = at(az, 0.72f, height)
        val foot = at(az, 0.72f)
        drawLine(Brush.verticalGradient(listOf(color.copy(alpha = 0.35f * height), color.copy(alpha = 0f)), p.y, foot.y), p, foot, 1.dp.toPx())
        dot(p, 3.dp.toPx(), 0.75f * height)
    }
    if (surround > 0.01f) for (az in floatArrayOf(-100f, 100f)) dot(at(az, 1f), 4.dp.toPx(), surround * 0.8f)
    // 前方的手机：外放时声音从这里出来
    if (phone > 0.01f) {
        val p = at(0f, 1f)
        val w = 38.dp.toPx(); val h = 15.dp.toPx()
        drawRoundRect(ink.copy(alpha = 0.16f * phone), Offset(p.x - w / 2, p.y - h / 2), Size(w, h), CornerRadius(5.dp.toPx()))
        drawRoundRect(ink.copy(alpha = 0.55f * phone), Offset(p.x - w / 2, p.y - h / 2), Size(w, h), CornerRadius(5.dp.toPx()), style = Stroke(1.5.dp.toPx()))
    }
    if (center > 0.01f) dot(at(0f, if (phone > 0.5f) 0.70f else 1f), (3f + 2.5f * center).dp.toPx(), center)

    drawHead(c, on, phone, color, ink)

    if (surround > 0.01f) for (az in floatArrayOf(-142f, 142f)) dot(at(az, 1f), 5.dp.toPx(), surround * 0.9f)
    // 左右声道：带字的大点，画在最上面
    for ((az, t) in listOf(-angle to "L", angle to "R")) {
        val p = at(az, reach)
        val r = 9.5f.dp.toPx()
        if (on > 0.01f) drawCircle(Brush.radialGradient(listOf(color.copy(alpha = 0.40f * on), color.copy(alpha = 0f)), p, r * 2.6f), r * 2.6f, p)
        drawCircle(androidx.compose.ui.graphics.lerp(if (dark) Color(0xFF636366) else Color(0xFF8E8E93), color, on), r, p)
        val m = measurer.measure(t, label.copy(fontSize = label.fontSize / fontScale))
        drawText(m, Color.White, Offset(p.x - m.size.width / 2f, p.y - m.size.height / 2f))
    }
}

/** 中间的听音人：头和肩膀；戴耳机时加上头梁和耳罩 */
private fun DrawScope.drawHead(c: Offset, on: Float, phone: Float, color: Color, ink: Color) {
    val r = 11.dp.toPx()
    val head = Offset(c.x, c.y - 13.dp.toPx())
    val w2 = 19.dp.toPx(); val top = c.y + 1.dp.toPx(); val h2 = 15.dp.toPx()
    drawOval(Color.Black.copy(alpha = 0.12f), Offset(c.x - w2 * 1.15f, top + h2 * 0.62f), Size(w2 * 2.3f, h2 * 0.62f))
    drawPath(
        Path().apply {
            moveTo(c.x - w2, top + h2)
            cubicTo(c.x - w2, top + h2 * 0.30f, c.x - w2 * 0.52f, top, c.x, top)
            cubicTo(c.x + w2 * 0.52f, top, c.x + w2, top + h2 * 0.30f, c.x + w2, top + h2)
            cubicTo(c.x + w2 * 0.55f, top + h2 * 1.28f, c.x - w2 * 0.55f, top + h2 * 1.28f, c.x - w2, top + h2)
            close()
        },
        ink,
    )
    drawOval(ink, Offset(head.x - r * 0.92f, head.y - r * 1.04f), Size(r * 1.84f, r * 2.08f))
    val worn = 1f - phone
    if (worn > 0.01f) {
        val cup = androidx.compose.ui.graphics.lerp(Color(0xFF8E8E93), color, on).copy(alpha = worn)
        val w = 6.5f.dp.toPx(); val h = 13.dp.toPx()
        drawArc(cup, 180f, 180f, false, Offset(head.x - r * 1.12f, head.y - r * 1.28f), Size(r * 2.24f, r * 2.3f), style = Stroke(3.dp.toPx(), cap = StrokeCap.Round))
        for (s in floatArrayOf(-1f, 1f)) drawRoundRect(cup, Offset(head.x + s * r * 1.12f - w / 2, head.y - h / 2 + 1.dp.toPx()), Size(w, h), CornerRadius(w / 2))
    }
}
