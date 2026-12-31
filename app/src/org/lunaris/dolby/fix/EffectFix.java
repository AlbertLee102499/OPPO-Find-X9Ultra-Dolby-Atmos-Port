package org.lunaris.dolby.fix;

import android.content.SharedPreferences;
import android.util.Log;
import java.lang.reflect.Field;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import org.lunaris.dolby.DolbyConstants.DsParam;
import org.lunaris.dolby.audio.DolbyAudioEffect;
import org.lunaris.dolby.data.DolbyRepository;

/**
 * 音频服务重启后重新连上杜比（2.2.0 新增）。
 *
 * 原 App 的 checkEffect 先放掉旧连接再建新的。这时杜比要是还没起来，新的建不出来，手里就只剩一个已经放掉的连接；
 * 以后每次检查都先在它身上出错退出，再也走不到重建那一步，直到 App 进程重启。表现是均衡器怎么点都是平直，也没有提示。
 * 临时 root 每次补应用都要重启音频服务，很容易碰上。另外，重建出来的音效默认是关着的，原 App 也没有再打开。
 */
public final class EffectFix {
    /** 同一个音效只有优先级最高的 App 能改。原来是 100，被别的音效 App 占住时，均衡器这些设置全都写不进去，也没有提示 */
    private static final int PRIORITY = 10000;
    private static volatile String last = "", broken = "";   // broken：最近一次重建失败的原因，建成了就清掉

    private EffectFix() {}

    /**
     * 第一次连杜比（代替原 App 的 createDolbyEffect，2.2.1 起）。系统里没有杜比时，原来直接抛出去，App 一启动就闪退：
     * 临时 root 的手机每次开机都这样——App 会自己启动，而模块要等拿到 root 才加载。现在给一个没连上的，以后每次用到都会再试（见 ensure）。
     */
    public static DolbyAudioEffect first() {
        try {
            return new DolbyAudioEffect(PRIORITY, 0);
        } catch (Throwable x) {
            note("create", x);
            broken = last;
            return new DolbyAudioEffect();
        }
    }

    /** 连接能用就原样返回；不能用就建一个新的。新的也建不出来时返回旧的，下次再试。 */
    public static DolbyAudioEffect ensure(DolbyAudioEffect old) {
        try {
            if (old.hasControl()) return old;
        } catch (Throwable x) {
            note("check", x);
        }
        DolbyAudioEffect fresh;
        try {
            fresh = new DolbyAudioEffect(PRIORITY, 0);
        } catch (Throwable x) {
            note("create", x);
            broken = last;
            return old;
        }
        broken = "";
        try { old.release(); } catch (Throwable ignored) { }
        return fresh;
    }

    /** 要恢复的场景：没在 App 里选过场景的，用杜比现在的那个，不然重连后调过的均衡器回不来 */
    public static Integer profile(DolbyAudioEffect fx, Integer saved) {
        if (saved != null) return saved;
        try {
            return fx.getProfile();
        } catch (Throwable x) {
            note("profile", x);
            return null;
        }
    }

    /** 新建的音效是关着的：总开关开着就打开 */
    public static void restored(DolbyAudioEffect fx, SharedPreferences prefs) {
        try {
            if (prefs.getBoolean("dolby_enable", false)) fx.setDsOn(true);
        } catch (Throwable x) {
            note("enable", x);
        }
    }

    /** 连接已经断了（音频服务重启过）。只是控制权在 App 自己的另一个连接手里不算 */
    public static boolean dead(Object vm) {
        try {
            effect(vm).getProfile();
            return false;
        } catch (Throwable x) {
            note("read", x);
            return true;
        }
    }

    /** 断开再连：vm 是带 repository 的 ViewModel。返回连上没有 */
    public static boolean reconnect(Object vm) {
        try {
            DolbyRepository repo = (DolbyRepository) get(vm, "repository");
            try { ((DolbyAudioEffect) get(repo, "dolbyEffect")).release(); } catch (Throwable ignored) { }
            Method check = DolbyRepository.class.getDeclaredMethod("checkEffect");
            check.setAccessible(true);
            check.invoke(repo);
            return !dead(vm);
        } catch (Throwable x) {
            note("reconnect", x);
            return false;
        }
    }

    /** 写不进去时给人看的原因：把读到的均衡器原样写回去，看卡在哪一步、错误码是多少 */
    public static String describe(Object vm) {
        if (!broken.isEmpty()) return broken;
        last = "";
        String step = "check";
        try {
            DolbyAudioEffect fx = effect(vm);
            boolean control = fx.hasControl();
            step = "read";
            int profile = fx.getProfile();
            int[] gains = fx.getDapParameter(DsParam.GEQ_BAND_GAINS, profile);
            step = "write";
            fx.setDapParameter(DsParam.GEQ_BAND_GAINS, gains, profile);
            return "ok control=" + control + " on=" + fx.getDsOn() + " profile=" + profile + " bands=" + (gains == null ? 0 : gains.length);
        } catch (Throwable x) {
            note(step, x);
            return last;
        }
    }

    private static DolbyAudioEffect effect(Object vm) throws Exception {
        return (DolbyAudioEffect) get(get(vm, "repository"), "dolbyEffect");
    }

    private static void note(String step, Throwable x) {
        while (x instanceof InvocationTargetException && x.getCause() != null) x = x.getCause();
        last = step + ": " + (x.getMessage() == null ? x.getClass().getSimpleName() : x.getMessage());
        Log.w(SceneFix.TAG, "dolby effect " + last);
    }

    private static Object get(Object o, String name) throws Exception {
        Field f = o.getClass().getDeclaredField(name);
        f.setAccessible(true);
        return f.get(o);
    }
}
