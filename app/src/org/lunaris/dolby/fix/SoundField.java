package org.lunaris.dolby.fix;

import android.content.SharedPreferences;
import android.util.Log;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import org.lunaris.dolby.audio.DolbyAudioEffect;
import org.lunaris.dolby.data.DolbyRepository;

/**
 * 声场扩展和虚拟低音（1.7.0-pma120.2 新增）。
 *
 * 虚拟低音：杜比给手机小喇叭做的，喇叭放不出的低频换成 2～4 次谐波，听起来像有低音。服务里是 112 号参数，只认扬声器。
 * 原 App 没有单独的开关：写“低音增强”（111 号）时服务会顺带把它写成同样的值。用户单独设过以后，这里每次都再写一遍，两个开关互不影响。
 * 杜比自己的那份很轻，几乎听不出来；“较强”以上由核心里另外加的低音谐波来做（patch/swdap_field.c），开关关着时强度按 0 送。
 *
 * 声场宽度和虚拟低音强度：杜比服务没有对应的参数，借 113 号按输出分别带给核心，由 patch/swdap_field.c 处理（编码见那里的说明）。
 * 服务要用 patch_libs.patch_service 补过的，否则 113 号会被它改写到别处，到不了核心。
 * 耳机空间风格（1.7.0-pma120.7 新增）：杜比耳机虚拟环绕的房间参数，和耳机宽度放在同一个数里。
 * 没设过的场景什么都不写，和原来完全一样。
 */
public final class SoundField {
    public static final String BASS = "dolby_virtual_bass", BASS_LEVEL = "dolby_virtual_bass_level",
            SPEAKER = "dolby_speaker_width", HEADPHONE = "dolby_headphone_width",
            /** 耳机空间风格：0 标准，1 清澈，2 房间。只在虚拟沉浸音频开着时有意义 */
            STYLE = "dolby_headphone_style",
            /** 横屏环绕（开关，只在外放）：开着时不用声场宽度，也不和扬声器虚拟沉浸音频叠加 */
            CROSSTALK = "dolby_speaker_crosstalk";
    /** 宽度 0～3，低音强度 0～3（0 是原厂） */
    public static final int WIDTHS = 4, STYLES = 3, BASS_LEVELS = 4;
    static final int VIRTUAL_BASS = 112, CARRIER = 113;
    /** 杜比服务的端口号：手机扬声器；耳机（有线、蓝牙、USB 共用一份） */
    static final int PORT_SPEAKER = 0, PORT_HEADPHONE = 3;
    static final int CODE_SPEAKER = 100, CODE_HEADPHONE = 120, CODE_CROSSTALK = 132;
    /** 调音文件里扬声器默认开着虚拟低音的场景：动态、视频、音乐。测试会和文件核对 */
    static final int BASS_SCENES = 3;

    private SoundField() {}

    /** 虚拟低音现在开没开：单独设过的 → 选过强度就算开 → 跟着低音增强 → 场景出厂值 */
    public static boolean bassOn(SharedPreferences s, int profile) {
        return s.getBoolean(BASS, level(s, BASS_LEVEL) > 0 || s.getBoolean("dolby_bass", profile < BASS_SCENES));
    }

    public static int level(SharedPreferences s, String key) {
        int max = BASS_LEVEL.equals(key) ? BASS_LEVELS : STYLE.equals(key) ? STYLES : WIDTHS;
        return Math.max(0, Math.min(max - 1, s.getInt(key, 0)));
    }

    /** 由改过的 setBassEnhancerEnabled / setStereoWideningAmount 调用（它们会盖掉这里的值），SceneFix 也用它。返回写了哪些。 */
    public static String apply(DolbyAudioEffect fx, SharedPreferences s, int profile) {
        StringBuilder w = new StringBuilder();
        boolean bass = bassOn(s, profile);
        if (s.contains(BASS) || level(s, BASS_LEVEL) > 0) {
            fx.setDapPort(VIRTUAL_BASS, bass ? 1 : 0, profile, PORT_SPEAKER);
            w.append(" vbass");
        }
        if (s.contains(SPEAKER) || s.contains(BASS_LEVEL) || s.contains(CROSSTALK)) {
            int width = s.getBoolean(CROSSTALK, false) ? CODE_CROSSTALK : CODE_SPEAKER + level(s, SPEAKER) * 4;
            fx.setDapPort(CARRIER, width + (bass ? level(s, BASS_LEVEL) : 0), profile, PORT_SPEAKER);
            w.append(" spkfield");
        }
        if (s.contains(HEADPHONE) || s.contains(STYLE)) {
            fx.setDapPort(CARRIER, CODE_HEADPHONE + level(s, STYLE) * 4 + level(s, HEADPHONE), profile, PORT_HEADPHONE);
            w.append(" hpfield");
        }
        return w.toString();
    }

    /** 界面用：存下来并立即生效。vm 是 DolbyViewModel。没成功返回 false，设置仍然存着，下次套用场景时会再写。 */
    public static boolean set(Object vm, SharedPreferences s, int profile, String key, Object value) {
        save(s, key, value);
        try {
            DolbyRepository repo = (DolbyRepository) field(vm, "repository");
            Method check = repo.getClass().getDeclaredMethod("checkEffect");
            check.setAccessible(true);
            check.invoke(repo);
            apply((DolbyAudioEffect) field(repo, "dolbyEffect"), s, profile);
            return true;
        } catch (Throwable x) {
            Log.w(SceneFix.TAG, "sound field: " + x);
            return false;
        }
    }

    /** 选强度等于单独打开虚拟低音；第一次手动打开时从“较强”开始，原厂那档几乎听不出来 */
    static void save(SharedPreferences s, String key, Object value) {
        SharedPreferences.Editor e = s.edit();
        if (value instanceof Boolean) e.putBoolean(key, (Boolean) value); else e.putInt(key, (Integer) value);
        if (BASS_LEVEL.equals(key)) e.putBoolean(BASS, true);
        if (BASS.equals(key) && (Boolean) value && !s.contains(BASS_LEVEL)) e.putInt(BASS_LEVEL, 1);
        e.apply();
    }

    private static Object field(Object o, String name) throws Exception {
        Field f = o.getClass().getDeclaredField(name);
        f.setAccessible(true);
        return f.get(o);
    }
}
