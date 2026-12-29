package org.lunaris.dolby.glass

import android.content.Context
import android.graphics.Bitmap
import android.graphics.BitmapFactory
import android.graphics.Canvas
import android.graphics.ColorSpace
import android.graphics.ImageDecoder
import android.graphics.Matrix
import android.graphics.Paint
import android.net.Uri
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.setValue
import androidx.compose.ui.geometry.Size
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.FilterQuality
import androidx.compose.ui.graphics.ImageBitmap
import androidx.compose.ui.graphics.asImageBitmap
import androidx.compose.ui.graphics.drawscope.DrawScope
import androidx.compose.ui.unit.IntOffset
import androidx.compose.ui.unit.IntSize
import java.io.File
import kotlin.math.ceil
import kotlin.math.max
import kotlin.math.min
import kotlin.math.pow
import kotlin.math.roundToInt
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.Job
import kotlinx.coroutines.SupervisorJob
import kotlinx.coroutines.ensureActive
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext

/**
 * 裁切：图先转 [turns] 个 90°，再放大到刚好盖满画框的 [zoom] 倍，画框中心对着图上 ([x], [y]) 这一点（0..1）。
 */
data class Crop(val x: Float = 0.5f, val y: Float = 0.5f, val zoom: Float = 1f, val turns: Int = 0) {
    fun width(w: Int, h: Int) = if (turns % 2 == 0) w else h
    fun height(w: Int, h: Int) = if (turns % 2 == 0) h else w

    /** 图上一个像素在画框里有多大 */
    fun scale(w: Int, h: Int, frame: Size) = max(frame.width / width(w, h), frame.height / height(w, h)) * zoom

    /** 画框不能露出图的外面 */
    fun inside(w: Int, h: Int, frame: Size): Crop {
        val c = copy(zoom = zoom.coerceIn(1f, MAX_ZOOM))
        val s = c.scale(w, h, frame)
        val mx = (frame.width / s / width(w, h) / 2f).coerceAtMost(0.5f)
        val my = (frame.height / s / height(w, h) / 2f).coerceAtMost(0.5f)
        return c.copy(x = x.coerceIn(mx, 1f - mx), y = y.coerceIn(my, 1f - my))
    }

    /** 右转 90°，画框里还是原来那一块的中心 */
    fun turned() = copy(x = 1f - y, y = x, turns = (turns + 1) % 4)

    /** 原图 → 画框（左上角是原点） */
    fun matrix(w: Int, h: Int, frame: Size) = Matrix().apply {
        val s = scale(w, h, frame)
        postTranslate(-w / 2f, -h / 2f)
        postRotate(90f * turns)
        postScale(s, s)
        postTranslate(frame.width / 2f + (0.5f - x) * width(w, h) * s, frame.height / 2f + (0.5f - y) * height(w, h) * s)
    }

    companion object { const val MAX_ZOOM = 6f }
}

/**
 * 自己选的背景图。存三样：缩到够用的原图（重新裁切用）、裁好的成品、裁切位置；都只在 App 自己的目录里。
 * 模糊在后台算好存成一张小图，画的时候只是贴图，不影响滑动。
 */
object BackgroundImage {
    /** 用着自选图。开机读图要一小会儿，这个先知道，免得界面颜色跳一下 */
    var on by mutableStateOf(false)
        private set
    /** 现在画到背景上的那张（已经模糊过）；还没读好时是 null */
    private var shown by mutableStateOf<ImageBitmap?>(null)
    /** 模糊 0..100 */
    var blur by mutableIntStateOf(0)
        private set
    private var fadeLight by mutableIntStateOf(AUTO)
    private var fadeDark by mutableIntStateOf(AUTO)
    /** 推荐的淡化：刚好让直接写在背景上的字看得清 */
    private var bestLight by mutableIntStateOf(50)
    private var bestDark by mutableIntStateOf(50)

    fun fade(dark: Boolean): Int = (if (dark) fadeDark else fadeLight).let { if (it == AUTO) (if (dark) bestDark else bestLight) else it }
    val isDefault: Boolean get() = blur == 0 && fadeLight == AUTO && fadeDark == AUTO

    private const val AUTO = -1
    const val MAX_FADE = 90
    private const val MAX_SOURCE = 3200
    private var clean: Bitmap? = null
    private var loaded = false
    private val scope = CoroutineScope(SupervisorJob() + Dispatchers.Main.immediate)
    private var job: Job? = null

    private fun prefs(c: Context) = c.getSharedPreferences("glass_ui", Context.MODE_PRIVATE)
    private fun dir(c: Context) = File(c.filesDir, "background").apply { mkdirs() }
    private fun source(c: Context) = File(dir(c), "source.jpg")
    private fun result(c: Context) = File(dir(c), "crop.jpg")

    fun load(c: Context) {
        if (loaded) return
        loaded = true
        val p = prefs(c)
        blur = p.getInt("bg_blur", 0).coerceIn(0, 100)
        fadeLight = p.getInt("bg_fade_light", AUTO)
        fadeDark = p.getInt("bg_fade_dark", AUTO)
        bestLight = p.getInt("bg_best_light", 50)
        bestDark = p.getInt("bg_best_dark", 50)
        on = p.getBoolean("bg_on", false) && result(c).exists()
        if (on) scope.launch {
            val b = withContext(Dispatchers.IO) { runCatching { BitmapFactory.decodeFile(result(c).path) }.getOrNull() }
            if (b == null) { on = false; return@launch }   // 文件坏了：退回自带的背景
            if (clean == null && on) { clean = b; refresh() }
        }
    }

    /** 读用户选的图：按 EXIF 摆正、换成 sRGB、缩到够用。读不了会抛异常 */
    suspend fun open(c: Context, uri: Uri): Bitmap = withContext(Dispatchers.IO) {
        ImageDecoder.decodeBitmap(ImageDecoder.createSource(c.contentResolver, uri)) { d, info, _ ->
            val long = max(info.size.width, info.size.height)
            if (long > MAX_SOURCE) d.setTargetSize(max(1, info.size.width * MAX_SOURCE / long), max(1, info.size.height * MAX_SOURCE / long))
            d.allocator = ImageDecoder.ALLOCATOR_SOFTWARE
            d.setTargetColorSpace(ColorSpace.get(ColorSpace.Named.SRGB))
        }
    }

    /** 上次选的原图，重新裁切用 */
    suspend fun reopen(c: Context): Bitmap? = withContext(Dispatchers.IO) { runCatching { BitmapFactory.decodeFile(source(c).path) }.getOrNull() }

    fun lastCrop(c: Context): Crop = runCatching {
        prefs(c).getString("bg_crop", null)!!.split(',').let { Crop(it[0].toFloat(), it[1].toFloat(), it[2].toFloat(), it[3].toInt()) }
    }.getOrDefault(Crop())

    /** 裁好并用上。[fresh] 是新选的图（不是重新裁切）：淡化回到推荐值 */
    suspend fun apply(c: Context, src: Bitmap, crop: Crop, screen: IntSize, fresh: Boolean) {
        val (cut, best) = withContext(Dispatchers.IO) {
            val cut = cut(src, crop, screen)
            if (fresh) write(source(c), src)
            write(result(c), cut)
            cut to recommend(cut)
        }
        bestLight = best.first
        bestDark = best.second
        if (fresh) { fadeLight = AUTO; fadeDark = AUTO }
        clean = cut
        on = true
        prefs(c).edit().putBoolean("bg_on", true).putInt("bg_best_light", bestLight).putInt("bg_best_dark", bestDark)
            .putString("bg_crop", "${crop.x},${crop.y},${crop.zoom},${crop.turns}").apply()
        commit(c)
        refresh()
    }

    fun changeBlur(v: Int) { if (v != blur) { blur = v.coerceIn(0, 100); refresh() } }
    fun changeFade(dark: Boolean, v: Int) { v.coerceIn(0, MAX_FADE).let { if (dark) fadeDark = it else fadeLight = it } }
    fun commit(c: Context) { prefs(c).edit().putInt("bg_blur", blur).putInt("bg_fade_light", fadeLight).putInt("bg_fade_dark", fadeDark).apply() }
    fun reset(c: Context) { fadeLight = AUTO; fadeDark = AUTO; changeBlur(0); commit(c) }

    fun remove(c: Context) {
        job?.cancel()
        on = false; shown = null; clean = null; blur = 0; fadeLight = AUTO; fadeDark = AUTO
        prefs(c).edit().remove("bg_on").remove("bg_crop").apply()
        commit(c)
        source(c).delete(); result(c).delete()
    }

    /** 按现在的模糊重新算；拖滑杆时只算最后一次的 */
    private fun refresh() {
        val from = clean ?: return
        job?.cancel()
        job = scope.launch {
            val out = if (blur == 0) from else withContext(Dispatchers.Default) { soften(from, blur) { ensureActive() } }
            shown = out.asImageBitmap()
        }
    }

    /** 画满 [page]：按短边放大居中，不变形；上面盖一层底色，把图压淡 */
    fun DrawScope.drawPhoto(dark: Boolean, base: Color, page: Size) {
        drawRect(base, size = page)
        val b = shown ?: return
        val s = max(page.width / b.width, page.height / b.height)
        val w = ceil(b.width * s).toInt(); val h = ceil(b.height * s).toInt()
        drawImage(b, dstOffset = IntOffset(((page.width - w) / 2f).roundToInt(), ((page.height - h) / 2f).roundToInt()), dstSize = IntSize(w, h), filterQuality = FilterQuality.Medium)
        drawRect((if (dark) Color.Black else Color.White).copy(alpha = fade(dark) / 100f), size = page)
    }

    private fun write(f: File, b: Bitmap) {
        val t = File(f.path + ".tmp")
        t.outputStream().use { check(b.compress(Bitmap.CompressFormat.JPEG, 93, it)) }
        check(t.renameTo(f))
    }

    /** 裁出和屏幕一样大的一张 */
    internal fun cut(src: Bitmap, crop: Crop, screen: IntSize): Bitmap {
        val out = Bitmap.createBitmap(screen.width, screen.height, Bitmap.Config.ARGB_8888)
        out.setHasAlpha(false)
        val c = crop.inside(src.width, src.height, Size(screen.width.toFloat(), screen.height.toFloat()))
        Canvas(out).drawBitmap(src, c.matrix(src.width, src.height, Size(screen.width.toFloat(), screen.height.toFloat())), Paint(Paint.FILTER_BITMAP_FLAG))
        return out
    }

    /**
     * 直接写在背景上的说明文字是七成五深的黑或白，要到 4.5:1：
     * 深色时背景最亮的地方不能超过 0.36，浅色时最暗的地方不能低于 0.55（sRGB 的灰度，最极端的 5% 不算）。
     * @return 浅色、深色各要盖多少（%）
     */
    internal fun recommend(b: Bitmap): Pair<Int, Int> {
        val t = shrink(b, 0.04f)
        val px = IntArray(t.width * t.height).also { t.getPixels(it, 0, t.width, 0, 0, t.width, t.height) }
        val gray = FloatArray(px.size) { i ->
            fun lin(v: Int) = (v / 255f).let { if (it <= 0.04045f) it / 12.92f else ((it + 0.055f) / 1.055f).pow(2.4f) }
            val y = 0.2126f * lin(px[i] shr 16 and 255) + 0.7152f * lin(px[i] shr 8 and 255) + 0.0722f * lin(px[i] and 255)
            if (y <= 0.0031308f) y * 12.92f else 1.055f * y.pow(1 / 2.4f) - 0.055f
        }.apply { sort() }
        val low = gray[(gray.size * 0.05f).toInt()]; val high = gray[((gray.size - 1) * 0.95f).toInt()]
        fun percent(a: Float) = ceil(a * 20f).toInt().times(5).coerceIn(10, MAX_FADE)
        return percent((0.55f - low) / (1f - low).coerceAtLeast(0.01f)) to percent(1f - 0.36f / high.coerceAtLeast(0.01f))
    }

    /** 每次缩一半，最后缩到位：一步缩太多会有锯齿 */
    private fun shrink(b: Bitmap, f: Float): Bitmap {
        val w = max(1, (b.width * f).roundToInt()); val h = max(1, (b.height * f).roundToInt())
        var t = b
        while (t.width > w * 2 && t.height > h * 2) t = Bitmap.createScaledBitmap(t, t.width / 2, t.height / 2, true)
        return if (t.width == w && t.height == h) t else Bitmap.createScaledBitmap(t, w, h, true)
    }

    /** 模糊：先缩小再做三遍方框模糊（接近高斯）。越糊缩得越小，所以都很快 */
    internal fun soften(b: Bitmap, amount: Int, check: () -> Unit = {}): Bitmap {
        val radius = b.width * 0.0007f * amount            // 100 时是屏幕宽的 7%
        val f = min(0.5f, 6f / radius)
        val t = shrink(b, f).let { if (it.isMutable && it !== b) it else it.copy(Bitmap.Config.ARGB_8888, true) }
        check()
        val w = t.width; val h = t.height
        val r = max(1, (radius * f).roundToInt())
        var a = IntArray(w * h).also { t.getPixels(it, 0, w, 0, 0, w, h) }
        var o = IntArray(w * h)
        repeat(3) {
            box(a, o, w, h, r); check()      // 横着糊，同时转置
            box(o, a, h, w, r); check()
        }
        t.setPixels(a, 0, w, 0, 0, w, h)
        return t
    }

    private fun box(a: IntArray, o: IntArray, w: Int, h: Int, r: Int) {
        val n = 2 * r + 1
        for (y in 0 until h) {
            val row = y * w
            var sr = 0; var sg = 0; var sb = 0
            for (i in -r..r) { val p = a[row + i.coerceIn(0, w - 1)]; sr += p shr 16 and 255; sg += p shr 8 and 255; sb += p and 255 }
            for (x in 0 until w) {
                o[x * h + y] = (255 shl 24) or ((sr + r) / n shl 16) or ((sg + r) / n shl 8) or ((sb + r) / n)
                val p = a[row + min(x + r + 1, w - 1)]; val q = a[row + max(x - r, 0)]
                sr += (p shr 16 and 255) - (q shr 16 and 255); sg += (p shr 8 and 255) - (q shr 8 and 255); sb += (p and 255) - (q and 255)
            }
        }
    }
}
