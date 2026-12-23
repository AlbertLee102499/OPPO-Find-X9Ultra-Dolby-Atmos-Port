package org.lunaris.dolby.info;

import java.util.ArrayList;
import java.util.List;

/** 外放保护：耳机断开重连、切换编码时不碰空间音频开关；真的外放放歌才关，停下来或戴上耳机放回去。 */
public final class SpkGuardTest {
    static int pass, fail;
    static void ok(String n, boolean c) { if (c) pass++; else fail++; System.out.println((c ? "通过  " : "失败  ") + n); }

    /** 照 2026-12-23 日志模拟的系统：restoreMisses 为“放回去”头几次不起作用（真机上第一次就没起作用）。 */
    static final class Phone {
        boolean on = true; int misses; int offs, ons;
        long t = 100000; int dev = SpkGuard.HEADPHONE; boolean playing, manual;
        final SpkGuard g; final List<String> log = new ArrayList<>();
        Phone(boolean mark) { g = new SpkGuard(mark); }
        void run(long ms) throws Exception {
            for (long end = t + ms; t < end; t += 150) switch (g.step(t, dev, playing && dev == SpkGuard.SPEAKER, manual, () -> on)) {
                case SpkGuard.TURN_OFF: on = false; offs++; log.add("off@" + t); break;
                case SpkGuard.TURN_ON: ons++; if (misses > 0) misses--; else on = true; log.add("on@" + t); break;
                default:
            }
        }
        void go(int d, boolean play, long ms) throws Exception { dev = d; playing = play; run(ms); }
    }
    static final int H = SpkGuard.HEADPHONE, S = SpkGuard.SPEAKER, O = SpkGuard.OTHER;

    public static void main(String[] a) throws Exception {
        Phone p = new Phone(false); p.go(H, true, 5000); p.go(S, false, 4000);
        ok("耳机断开重连 4 秒（20:30:54 那次）：开关没动过", p.offs == 0 && p.on);
        p.go(H, true, 5000); ok("  连回来也不用放回去", p.ons == 0 && p.on);

        p = new Phone(false); int[] gaps = {1000, 1000, 1000, 6000, 1000, 2000, 4000, 3000, 3000, 4000};   // 当天 19:31 到 20:30 的十次
        for (int g : gaps) { p.go(H, true, 20000); p.go(S, false, g); }
        p.go(H, true, 5000); ok("把当天晚上的十次短暂切换放一遍：一次都不动开关", p.offs == 0 && p.ons == 0);

        p = new Phone(false); p.go(H, true, 3000); p.go(S, true, 1500); p.go(H, true, 3000);
        ok("断开时播放器慢了 1.5 秒才停：不动开关", p.offs == 0);

        p = new Phone(false); p.go(S, false, 10 * 60000); ok("放着扬声器不出声：开关一直开着", p.offs == 0 && p.on);
        p.go(S, true, 300); ok("外放开始放歌：立刻关", p.offs == 1 && !p.on);
        p.on = true; p.run(1800); ok("外放期间系统自己又打开：再关", p.offs == 2 && !p.on);
        p.go(S, false, 5000); ok("暂停 5 秒：先不放回去", !p.on && p.g.owed());
        p.go(S, true, 2000); p.go(S, false, 11000); ok("停了 8 秒以上：放回去并核对", p.on && !p.g.owed());
        p.go(H, true, 3000); ok("这时连耳机：开关已经是开的", p.on && p.ons == 1);

        p = new Phone(false); p.go(H, true, 3000); p.go(S, true, 60000); ok("拔掉耳机继续外放：2 秒后关", p.offs == 1 && p.log.get(0).equals("off@105100"));
        p.misses = 1; p.go(H, true, 5000); ok("外放放着歌换到耳机，第一次没放回去：会再开一次", p.on && p.ons == 2 && !p.g.owed());
        p.on = false; p.run(60000); ok("放回去之后用户自己关掉：不再打开", !p.on && p.ons == 2);

        p = new Phone(false); p.on = false; p.go(S, true, 60000); p.go(S, false, 60000); p.go(H, true, 60000);
        ok("用户本来就关着：任何时候都不替他打开", p.ons == 0 && p.offs == 0 && !p.on);

        p = new Phone(false); p.manual = true; p.go(S, true, 60000); ok("用户在杜比 App 里外放时手动打开：不关", p.offs == 0 && p.on);

        p = new Phone(true); p.on = false; p.go(H, false, 3000); ok("上次开机留下的标记：戴着耳机时放回去", p.on && !p.g.owed());
        p = new Phone(true); p.on = false; p.go(S, false, 12000); ok("上次开机留下的标记：外放没声音也放回去", p.on && !p.g.owed());
        p = new Phone(true); p.on = false; p.misses = 99; p.go(H, false, 60000); ok("一直放不回去：试 4 次就停", p.ons == 4 && !p.g.owed());

        p = new Phone(false); p.go(H, true, 3000); p.go(O, true, 60000); p.go(H, true, 3000); ok("打电话切到听筒：不动", p.offs == 0 && p.ons == 0);

        SpkGuard g = new SpkGuard(false); g.step(0, S, true, false, () -> true);
        ok("省电：刚到扬声器在放歌，睡到该关的时候", g.sleep(500, true, 10000) == 1500);
        g = new SpkGuard(false); g.step(0, H, false, false, () -> true); ok("省电：没事时一直睡", g.sleep(0, false, 10000) == 10000);
        System.out.println("合计：通过 " + pass + "，失败 " + fail);
        System.exit(fail > 0 ? 1 : 0);
    }
}
