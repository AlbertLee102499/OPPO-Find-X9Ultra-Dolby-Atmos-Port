package org.lunaris.dolby.glass

import android.content.Context
import android.net.Uri
import android.provider.OpenableColumns
import java.util.Locale
import kotlin.math.PI
import kotlin.math.abs
import kotlin.math.cos
import kotlin.math.log10
import kotlin.math.pow
import kotlin.math.roundToInt
import kotlin.math.sin
import org.lunaris.dolby.R
import org.lunaris.dolby.domain.models.BandGain
import org.lunaris.dolby.domain.models.BandMode
import org.lunaris.dolby.domain.models.EqualizerPreset

/**
 * 导入 ViPER 的 DDC 文件（.vdc）。
 * 里面每行是“SR_采样率:”加一串二阶滤波器，五个数一组：b0 b1 b2 a1 a2，a 已经取反（y = b0·x + b1·x₁ + b2·x₂ + a1·y₁ + a2·y₂）。
 * 杜比只收每个频点的增益，所以算出整条频响，取各频点附近的平均。整体音量那一部分去掉：加到每个频点上只会把余量吃光、触发限幅。
 */
object VdcImport {
    class Curve(val gains: List<Float>, val level: Float)

    /** [text] 不是这种格式时返回 null；[freqs] 是要的频点（Hz） */
    fun curve(text: String, freqs: List<Int>): Curve? {
        val sets = text.lineSequence().mapNotNull { Regex("""^\s*SR_(\d{4,6})\s*:(.+)$""").find(it) }.associate { it.groupValues[1].toInt() to it.groupValues[2] }
        if (sets.isEmpty()) return null
        val rate = sets.keys.minByOrNull { abs(it - 48000) }!!
        val c = sets.getValue(rate).split(',').map { it.trim().toDoubleOrNull() ?: return null }
        if (c.isEmpty() || c.size % 5 != 0 || c.size > 5000 || c.any { !it.isFinite() }) return null
        fun dB(f: Double): Double {
            val w = 2 * PI * f / rate
            var sum = 0.0
            for (i in c.indices step 5) {
                fun mag(p: Double, q: Double, r: Double): Double {
                    val re = p + q * cos(w) + r * cos(2 * w); val im = q * sin(w) + r * sin(2 * w)
                    return (re * re + im * im).coerceAtLeast(1e-24)
                }
                sum += 10 * log10(mag(c[i], c[i + 1], c[i + 2]) / mag(1.0, -c[i + 3], -c[i + 4]))
            }
            return sum
        }
        // 每个频点取上下六分之一倍频程内的平均，窄的尖峰不会正好踩中或漏掉
        val all = freqs.map { f -> (-2..2).map { dB((f * 2.0.pow(it / 12.0)).coerceAtMost(rate * 0.49)) }.average() }
        val level = all.average()
        return Curve(all.map { (it - level).toFloat() }, level.toFloat())
    }

    /** 不是 .vdc 返回 null，交给原来的导入；是 .vdc 但用不了就抛出说得明白的原因 */
    fun read(context: Context, uri: Uri, mode: BandMode, freqs: List<Int>): EqualizerPreset? {
        val name = nameOf(context, uri)
        val head = context.contentResolver.openInputStream(uri)?.use { input -> input.readNBytes(256 * 1024).toString(Charsets.UTF_8) }?.trimStart('\uFEFF', ' ', '\n', '\r') ?: return null
        if (!name.endsWith(".vdc", true) && !head.startsWith("SR_")) return null
        val c = curve(head, freqs) ?: throw IllegalArgumentException(context.getString(R.string.vdc_bad))
        if (c.gains.max() - c.gains.min() < 1f) throw IllegalArgumentException(context.getString(R.string.vdc_flat, String.format(Locale.ROOT, "%+.0f", c.level)))
        val title = name.replace(Regex("""\.vdc$""", RegexOption.IGNORE_CASE), "").trim().ifEmpty { "ViPER DDC" }.take(50)
        return EqualizerPreset(title, freqs.zip(c.gains) { f, g -> BandGain(f, (g * GAIN_UNIT).roundToInt().coerceIn(-GAIN_LIMIT, GAIN_LIMIT)) }, true, true, mode)
    }

    private fun nameOf(context: Context, uri: Uri): String = runCatching {
        context.contentResolver.query(uri, arrayOf(OpenableColumns.DISPLAY_NAME), null, null, null)?.use { if (it.moveToFirst()) it.getString(0) else null }
    }.getOrNull() ?: uri.lastPathSegment.orEmpty().substringAfterLast('/')
}
