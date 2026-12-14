package org.lunaris.dolby.glass;

import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.util.TypedValue;
import android.view.View;
import android.widget.TextView;

import java.lang.reflect.Field;

/**
 * 头部追踪页（原 App 用普通 View 手写的）换成液态玻璃风格：
 * 配色由 TrackingPage 传进来；卡片换成和其他页一样的圆角卡片；
 * 开关由打包时的 smali 补丁改为调用 {@link #drawSwitch}，画成 iOS 样式。
 * 只改外观，页面里的校准、模拟、演示等逻辑都还是原 App 的。
 */
public final class GlassSkin {
    private GlassSkin() {}

    static volatile int switchOn = 0xFF34C759;
    static volatile int switchOff = 0x3D787880;
    private static final Paint P = new Paint(Paint.ANTI_ALIAS_FLAG);
    private static final RectF R = new RectF();

    /**
     * 原 M3Switch.onDraw 的替身：iOS 开关（满高胶囊轨道 + 白色圆钮）。
     * frac 是当前动画进度，返回下一帧的进度；没到位时继续请求重绘。
     */
    public static float drawSwitch(View v, Canvas c, float frac, boolean checked) {
        float w = v.getWidth(), h = v.getHeight();
        if (w <= 0 || h <= 0) return frac;
        float target = checked ? 1f : 0f;
        if (Math.abs(frac - target) > 0.01f) {
            frac += (target - frac) * 0.3f;
            v.postInvalidateOnAnimation();
        } else {
            frac = target;
        }
        // 轨道按 iOS 比例 51×31 放在 View 中间
        float th = Math.min(h, w * 31f / 51f);
        float tw = th * 51f / 31f;
        float left = (w - tw) / 2f, top = (h - th) / 2f;
        R.set(left, top, left + tw, top + th);
        P.setStyle(Paint.Style.FILL);
        P.setShadowLayer(0, 0, 0, 0);
        P.setColor(blend(switchOff, switchOn, frac));
        c.drawRoundRect(R, th / 2f, th / 2f, P);
        float pad = th * 2f / 31f;
        float r = th / 2f - pad;
        float cx = left + pad + r + frac * (tw - 2 * pad - 2 * r);
        float cy = top + th / 2f;
        P.setColor(Color.WHITE);
        P.setShadowLayer(th * 0.1f, 0, th * 0.05f, 0x33000000);
        c.drawCircle(cx, cy, r, P);
        P.setShadowLayer(0, 0, 0, 0);
        return frac;
    }

    private static int blend(int a, int b, float t) {
        t = Math.max(0f, Math.min(1f, t));
        int aa = Color.alpha(a), ar = Color.red(a), ag = Color.green(a), ab = Color.blue(a);
        return Color.argb(
                Math.round(aa + (Color.alpha(b) - aa) * t),
                Math.round(ar + (Color.red(b) - ar) * t),
                Math.round(ag + (Color.green(b) - ag) * t),
                Math.round(ab + (Color.blue(b) - ab) * t));
    }

    private static Object field(Object o, String name) {
        try {
            Field f = o.getClass().getDeclaredField(name);
            f.setAccessible(true);
            return f.get(o);
        } catch (Throwable t) {
            return null;
        }
    }

    /**
     * setThemeColors 之后调用：页面背景透明（露出玻璃页的环境光），三张大卡片换成连续圆角 + 细描边，
     * 标题换成和其他页一样的大标题。
     */
    public static void restyle(View page, int card, int stroke, int switchOnColor, int switchOffColor) {
        switchOn = switchOnColor;
        switchOff = switchOffColor;
        page.setBackgroundColor(Color.TRANSPARENT);
        float dp = page.getResources().getDisplayMetrics().density;
        for (String name : new String[] {"heroCard", "channelCard", "ctrlCard"}) {
            Object o = field(page, name);
            if (o instanceof View) {
                GradientDrawable g = new GradientDrawable();
                g.setColor(card);
                g.setCornerRadius(26 * dp);
                g.setStroke(Math.max(1, Math.round(0.6f * dp)), stroke);
                ((View) o).setBackground(g);
            }
        }
        Object title = field(page, "titleView");
        if (title instanceof TextView) {
            TextView t = (TextView) title;
            t.setTextSize(TypedValue.COMPLEX_UNIT_SP, 34);
            t.setTypeface(Typeface.create(Typeface.DEFAULT, Typeface.BOLD));
        }
        for (String name : new String[] {"swSim", "swDemo", "swDriveAudio", "swLock"}) {
            Object o = field(page, name);
            if (o instanceof View) ((View) o).invalidate();
        }
    }
}
