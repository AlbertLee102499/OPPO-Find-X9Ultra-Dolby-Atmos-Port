package org.lunaris.dolby.info;

import java.util.ArrayList;
import java.util.List;

/** 外放保护：耳机断开重连、切换编码时不碰空间音频开关；真的外放放歌才关，停下来或戴上耳机放回去。 */
public final class SpkGuardTest {
    static int pass, fail;
    static void ok(String n, boolean c) { if (c) pass++; else fail++; System.out.println((c ? "通过  " : "失败  ") + n); }

    /** 照 2026-12-23 日志模拟的系统：restoreMisses 为“放回去”头几次不起作用（真机上第一次就没起作用）。 */
    static final class Phone {
        boolean on = true; int misses; int offs, ons, dumps;
        /** 耳机在不在送转头数据；resend：关再开一次就会重新送。 */
        boolean tracking = false, data = true, resend = true, spatialized = true;
        long t = 100000; int dev = SpkGuard.HEADPHONE; boolean playing, manual, call;
        final SpkGuard g; final List<String> log = new ArrayList<>();
        Phone(boolean mark) { g = new SpkGuard(mark); }
        final SpkGuard.Switch sw = new SpkGuard.Switch() {
            public boolean enabled() { return on; }
            public int head() {
                dumps++;
                if (!tracking) return SpkGuard.HEAD_UNWANTED;
                return !playing || !spatialized ? SpkGuard.HEAD_IDLE : data ? SpkGuard.HEAD_DATA : SpkGuard.HEAD_NODATA;
            }
        };
        void run(long ms) throws Exception {
            for (long end = t + ms; t < end; t += 150) switch (g.step(t, dev, playing, manual, call, sw)) {
                case SpkGuard.TURN_OFF: if (dev == SpkGuard.HEADPHONE && resend) data = true; on = false; offs++; log.add("off@" + t); break;
                case SpkGuard.TURN_ON: ons++; if (misses > 0) misses--; else on = true; log.add("on@" + t); break;
                default:
            }
        }
        /** 最近一次起播时空间音频是不是开着：播放器和解码器只在这一刻看。 */
        boolean startedSpatial;
        void go(int d, boolean play, long ms) throws Exception {
            if (play && (!playing || d != dev)) startedSpatial = on;
            dev = d; playing = play; run(ms);
        }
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

        p = new Phone(false); p.go(S, false, 9000); ok("刚到扬声器 9 秒、没出声：不动", p.offs == 0 && p.on);
        p.run(2000); ok("稳定 10 秒：没放歌也先关好", p.offs == 1 && !p.on && p.g.owed());
        p.go(S, true, 5000); ok("外放第一首：起播时已经是关的，杜比按扬声器处理", !p.startedSpatial && p.offs == 1);
        p.on = true; p.run(1800); ok("外放期间系统自己又打开：再关", p.offs == 2 && !p.on);
        p.go(S, false, 10 * 60000); ok("暂停十分钟：一直关着", !p.on && p.ons == 0);
        p.go(S, true, 5000); ok("过很久再放：起播时仍是关的", !p.startedSpatial && p.offs == 2);
        p.go(H, true, 5000); ok("换到耳机：放回去并核对", p.on && p.ons == 1 && !p.g.owed());
        p = new Phone(false); p.go(H, true, 3000); p.tracking = true; p.go(S, false, 60000); p.data = false; p.go(H, false, 12000);
        ok("外放很久后连耳机：打开，并重新通知耳机送转头数据", p.on && p.data && !p.g.owed() && p.offs == 2 && p.ons == 2);

        p = new Phone(false); p.go(H, true, 3000); p.go(S, true, 60000); ok("拔掉耳机继续外放：2 秒后关", p.offs == 1 && p.log.get(0).equals("off@105100"));
        p.misses = 1; p.go(H, true, 5000); ok("外放放着歌换到耳机，第一次没放回去：会再开一次", p.on && p.ons == 2 && !p.g.owed());
        p.on = false; p.run(60000); ok("放回去之后用户自己关掉：不再打开", !p.on && p.ons == 2);

        p = new Phone(false); p.on = false; p.go(S, true, 60000); p.go(S, false, 60000); p.go(H, true, 60000);
        ok("用户本来就关着：任何时候都不替他打开", p.ons == 0 && p.offs == 0 && !p.on);

        p = new Phone(false); p.manual = true; p.go(S, true, 60000); ok("用户在杜比 App 里外放时手动打开：不关", p.offs == 0 && p.on);

        p = new Phone(true); p.on = false; p.go(H, false, 3000); ok("上次开机留下的标记：戴着耳机时放回去", p.on && !p.g.owed());
        p = new Phone(true); p.on = false; p.go(S, false, 60000); ok("上次开机留下的标记：外放时先留着", !p.on && p.g.owed());
        p.go(H, false, 3000); ok("  连上耳机就放回去", p.on && !p.g.owed());
        p = new Phone(true); p.on = false; p.misses = 99; p.go(H, false, 60000); ok("一直放不回去：试 4 次就停", p.ons == 4 && !p.g.owed());

        p = new Phone(false); p.go(H, true, 3000); p.go(O, true, 60000); p.go(H, true, 3000); ok("打电话切到听筒：不动", p.offs == 0 && p.ons == 0);

        // 耳机重连后要关一下再打开才送转头数据（用户发现；日志 preMode = true）
        p = new Phone(false); p.tracking = true; p.data = false; p.go(H, false, 6000);
        ok("连上耳机头 7 秒不动", p.offs == 0);
        p.run(6000); ok("没放歌：7 秒时自动关再开一次，耳机重新送数据", p.offs == 1 && p.ons == 1 && p.on && p.data && !p.g.owed());
        p.go(H, true, 3600000); ok("  之后放一小时歌：不再动", p.offs == 1);
        p.data = false; p.go(S, false, 4000); p.go(H, true, 30000); ok("断开重连后马上放歌：再通知一次", p.offs == 2 && p.on && p.data);
        int n0 = p.offs; p.go(S, false, 4000); p.go(H, true, 60000); ok("重连后数据本来就正常：不打断播放", p.offs == n0);
        p = new Phone(false); p.tracking = true; p.data = false; p.resend = false; p.go(H, true, 3600000);
        ok("怎么通知都没数据（例如耳机放着不戴）：最多两次", p.offs == 2 && p.on && !p.g.owed());
        p = new Phone(false); p.go(H, true, 3600000); ok("没开头部跟踪或耳机不支持：不动，只看一次", p.offs == 0 && p.dumps == 1);
        p = new Phone(false); p.tracking = true; p.data = false; p.on = false; p.go(H, true, 3600000); ok("用户关着空间音频：不动", p.offs == 0 && p.ons == 0);
        p = new Phone(false); p.tracking = true; p.spatialized = false; p.go(H, false, 12000); p.go(H, true, 3600000);
        ok("一直放直通的歌：不动开关，查询越来越稀", p.offs == 1 && p.dumps < 75);
        p = new Phone(false); p.tracking = true; p.go(H, true, 20000); p.go(O, true, 30000); p.go(H, true, 30000); ok("打完电话回来：不算重连", p.offs == 0);

        // 打电话（用户反馈：打电话会自动打开空间音频）
        p = new Phone(false); p.go(S, false, 20000); p.call = true; p.on = true; p.go(O, false, 1000);
        ok("外放时接电话切到听筒，系统自己打开：马上关回去", !p.on && p.ons == 0 && p.offs == 2);
        p.on = true; p.go(S, false, 2000); ok("  通话中开免提，系统又打开：再关", !p.on && p.ons == 0);
        p.go(O, false, 600000); p.call = false; p.on = true; p.go(S, false, 1000); ok("  挂断回到扬声器又被打开：不用等 10 秒，马上关", !p.on && p.ons == 0);
        p.go(H, false, 5000); ok("  之后连上耳机：照常放回去", p.on && p.ons == 1);

        p = new Phone(false); p.tracking = true; p.go(H, true, 30000); p.call = true; p.go(S, false, 300); p.go(O, false, 1000); p.go(S, false, 300); p.go(O, false, 600000);
        ok("戴蓝牙耳机通话（扬声器、听筒、通话通道来回跳）：一次都不碰", p.offs == 0 && p.ons == 0);
        p.call = false; p.go(S, false, 600); p.go(H, true, 60000); ok("  挂断后切回音乐：不算重连，也不碰", p.offs == 0 && p.ons == 0);
        p = new Phone(false); p.tracking = true; p.go(H, true, 30000); p.go(S, false, 300); p.call = true; p.go(O, false, 60000); p.call = false; p.go(H, true, 60000);
        ok("来电前一瞬间先落到扬声器：也不碰", p.offs == 0 && p.ons == 0);
        p = new Phone(false); p.go(H, true, 30000); p.on = false; p.call = true; p.go(O, false, 60000); p.call = false; p.go(H, true, 60000);
        ok("用户关着空间音频，戴耳机通话：始终关着", p.ons == 0 && !p.on);

        p = new Phone(false); p.go(S, false, 20000); p.call = true; p.go(H, false, 60000); ok("外放时接电话，通话中才连上耳机：通话中不打开", !p.on && p.ons == 0);
        p.call = false; p.go(H, false, 5000); ok("  挂断后才放回去", p.on && p.ons == 1);
        p = new Phone(false); p.tracking = true; p.data = false; p.go(S, false, 4000); p.go(H, false, 3000); p.call = true; p.go(H, false, 60000);
        ok("耳机刚连上就来电：重新通知也推迟", p.offs == 0 && p.ons == 0);
        p.call = false; p.go(H, false, 6000); ok("  挂断 6 秒内仍不动", p.offs == 0); p.go(H, false, 6000); ok("  之后补上", p.offs == 1 && p.on);
        p = new Phone(false); p.go(H, true, 30000); p.call = true; p.go(O, false, 60000); p.call = false; p.go(S, false, 20000); ok("通话中耳机真的断开了：挂断后按外放关掉", !p.on && p.offs == 1);
        p = new Phone(false); p.manual = true; p.go(S, false, 20000); p.call = true; p.go(O, false, 20000); ok("用户在外放时手动打开的：通话中不关", p.on && p.offs == 0);
        p = new Phone(false); p.go(S, false, 20000); p.call = true; p.on = true; p.go(O, false, 150); ok("省电：通话中外放过的 1.5 秒看一次", p.g.sleep(p.t, false, 10000) <= 1500);

        String d = "x\n Spatializer:\n  mHeadTrackingModes: [ DISABLED RELATIVE_WORLD], Desired: WORLD_RELATIVE, Actual DISABLED\n  HeadSensorHandle: 0x01000009\n";
        String q = "    [Handle: 0x0000006f, Format kQuaternion Period (set 10000 max 10.7133 min 9.6825) ms]\n    [Handle: 0x01000009, Format kRotationVectorsAndDiscontinuityCount Period (set 10000 max ";
        ok("读状态：真机上没数据的样子", SpkGuard.parseHead(d + q + "0.0000 min 9223372013568.0000) ms]\n") == SpkGuard.HEAD_NODATA);
        ok("读状态：有数据", SpkGuard.parseHead(d + q + "41.2 min 19.9) ms]\n") == SpkGuard.HEAD_DATA);
        ok("读状态：没在放", SpkGuard.parseHead(d) == SpkGuard.HEAD_IDLE);
        ok("读状态：没有头部传感器 / 没开头部跟踪 / 读不到", SpkGuard.parseHead(d.replace("0x01000009", "0xffffffff")) == 0
                && SpkGuard.parseHead(d.replace("WORLD_RELATIVE", "STATIC")) == 0 && SpkGuard.parseHead("") == 0);
        if (a.length > 0) System.out.println("录下的文件：" + SpkGuard.parseHead(new String(java.nio.file.Files.readAllBytes(java.nio.file.Paths.get(a[0])))));

        SpkGuard g = new SpkGuard(false); g.step(0, S, true, false, false, new Phone(false).sw);
        ok("省电：刚到扬声器在放歌，睡到该关的时候", g.sleep(500, true, 10000) == 1500);
        g = new SpkGuard(false); g.step(0, S, false, false, false, new Phone(false).sw); ok("省电：扬声器没放歌，睡到 10 秒", g.sleep(500, false, 60000) == 9500);
        g = new SpkGuard(false); g.step(0, H, false, false, false, new Phone(false).sw); ok("省电：没事时睡到该看的时候", g.sleep(0, false, 10000) == 7000);
        g.step(7000, H, false, false, false, new Phone(false).sw); ok("省电：不用头部跟踪就一直睡", g.sleep(7000, false, 10000) == 10000 && !g.watchingHead());
        System.out.println("合计：通过 " + pass + "，失败 " + fail);
        System.exit(fail > 0 ? 1 : 0);
    }
}
