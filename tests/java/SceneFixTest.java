package org.lunaris.dolby.fix;

import java.util.*;
import org.lunaris.dolby.DolbyConstants.DsParam;
import org.lunaris.dolby.audio.DolbyAudioEffect;
import static org.lunaris.dolby.DolbyConstants.DsParam.*;

/**
 * 检查 SceneFix（替换原 App 的 applyProfileSettings）。数据按 2026-12-04 手机上的状态：
 * 原 App 已把“视频”场景的环绕、对白增强、低音增强、智能均衡写成了关；“动态”有用户调的均衡曲线。
 * 用法：python tests/run_java.py
 */
public class SceneFixTest {
    static int ok, bad;

    static void eq(String what, Object got, Object want) {
        boolean same = got instanceof int[] && want instanceof int[] ? Arrays.equals((int[]) got, (int[]) want) : Objects.equals(got, want);
        if (same) ok++;
        else { bad++; System.out.println("不对  " + what + "：得到 " + str(got) + "，应为 " + str(want)); }
    }

    static String str(Object o) { return o instanceof int[] ? Arrays.toString((int[]) o) : String.valueOf(o); }

    static final int[] FLAT = new int[20];
    static final int[] MINE = {56, 56, 53, 50, 44, 91, 82, 74, 66, 60, 52, 52, 52, 52, 45, 45, 45, 45, 45, 45};

    /** 出厂值（只取 App 会写的那几项）。 */
    static DolbyAudioEffect phone() {
        DolbyAudioEffect fx = new DolbyAudioEffect();
        for (int p = 0; p < 8; p++) {
            boolean movie = p == 1;
            fx.factory(p, SPEAKER_VIRTUALIZER, movie);
            fx.factory(p, HEADPHONE_VIRTUALIZER, movie);
            fx.factory(p, DIALOGUE_ENHANCER_ENABLE, movie);
            fx.factory(p, DIALOGUE_ENHANCER_AMOUNT, movie ? 4 : 6);
            fx.factory(p, BASS_ENHANCER_ENABLE, p <= 1);
            fx.factory(p, IEQ_PRESET, movie ? 2 : 0);
            fx.factory(p, STEREO_WIDENING_AMOUNT, movie ? 40 : 4);
            fx.factory(p, VOLUME_LEVELER_AMOUNT, p == 1 ? 1 : 0);
            fx.factory(p, VOLUME_LEVELER_OUT_TARGET, -256);
            fx.factory(p, GEQ_BAND_GAINS, FLAT.clone());
        }
        // 原 App 写坏的“视频”和“动态”
        fx.now.get(1).put(SPEAKER_VIRTUALIZER, false);
        fx.now.get(1).put(HEADPHONE_VIRTUALIZER, false);
        fx.now.get(1).put(DIALOGUE_ENHANCER_ENABLE, false);
        fx.now.get(1).put(DIALOGUE_ENHANCER_AMOUNT, 6);
        fx.now.get(1).put(BASS_ENHANCER_ENABLE, false);
        fx.now.get(1).put(IEQ_PRESET, 0);
        fx.now.get(1).put(STEREO_WIDENING_AMOUNT, 32);
        fx.now.get(0).put(STEREO_WIDENING_AMOUNT, 32);
        fx.now.get(0).put(GEQ_BAND_GAINS, MINE.clone());
        return fx;
    }

    /** 手机上 App 存的：profile_0 有低音增强和均衡曲线，profile_6 选了智能均衡 2，其余没存。 */
    static Map<Integer, FakePrefs> prefs() {
        Map<Integer, FakePrefs> m = new HashMap<>();
        for (int p = 0; p < 8; p++) m.put(p, new FakePrefs());
        m.get(0).put("dolby_bass", true).put("dolby_bass_level", 40).put("dolby_treble", true).put("dolby_treble_level", 20)
                .put("dolby_mid", true).put("dolby_mid_level", 25).put("dolby_bass_curve", 0)
                .put("dolby_preset", "56,56,53,50,44,71,62,54,46,40,32,32,32,32,30,30,30,30,30,30");
        m.get(6).put("dolby_ieq", "2");
        return m;
    }

    static long count(List<String> calls, String prefix) { return calls.stream().filter(c -> c.startsWith(prefix)).count(); }

    public static void main(String[] a) {
        // 1. 装上后第一次：各场景恢复出厂，均衡曲线和用户设过的项保留
        DolbyAudioEffect fx = phone();
        Map<Integer, FakePrefs> pr = prefs();
        FakePrefs flag = new FakePrefs();
        String log = SceneFix.run(fx, pr::get, flag, 1, true, true);
        System.out.println("日志：" + log);
        for (int p = 0; p < 7; p++) eq("场景 " + p + " 重置一次", count(fx.calls, "reset " + p), 1L);
        eq("场景 7（App 里选不到）不动", count(fx.calls, "reset 7"), 0L);
        eq("记下已恢复", flag.getBoolean(SceneFix.FLAG, false), true);
        eq("视频 扬声器环绕回到开", fx.get(1, SPEAKER_VIRTUALIZER), true);
        eq("视频 耳机环绕回到开", fx.get(1, HEADPHONE_VIRTUALIZER), true);
        eq("视频 对白增强回到开", fx.get(1, DIALOGUE_ENHANCER_ENABLE), true);
        eq("视频 对白强度回到 4", fx.get(1, DIALOGUE_ENHANCER_AMOUNT), 4);
        eq("视频 低音增强回到开", fx.get(1, BASS_ENHANCER_ENABLE), true);
        eq("视频 智能均衡回到 2", fx.get(1, IEQ_PRESET), 2);
        eq("视频 立体声宽度回到出厂", fx.get(1, STEREO_WIDENING_AMOUNT), 40);
        eq("视频 没被写过任何开关", count(fx.calls, "set 1 ") - count(fx.calls, "set 1 GEQ_BAND_GAINS"), 0L);
        eq("动态 均衡曲线照原样", fx.get(0, GEQ_BAND_GAINS), MINE);
        eq("动态 低音增强（用户设的）", fx.get(0, BASS_ENHANCER_ENABLE), true);
        eq("动态 立体声宽度回到出厂", fx.get(0, STEREO_WIDENING_AMOUNT), 4);
        eq("音乐 保持出厂（都关）", fx.get(2, SPEAKER_VIRTUALIZER), false);
        eq("音乐 智能均衡 0", fx.get(2, IEQ_PRESET), 0);
        eq("心情 智能均衡（用户设的 2）", fx.get(6, IEQ_PRESET), 2);
        eq("每个场景先读曲线再重置", fx.calls.indexOf("get 1 GEQ_BAND_GAINS") < fx.calls.indexOf("reset 1"), true);

        // 2. 之后再调用：不再重置，只写用户设过的项
        fx.calls.clear();
        log = SceneFix.run(fx, pr::get, flag, 1, true, true);
        eq("第二次不重置", count(fx.calls, "reset"), 0L);
        eq("视频没设过东西，什么都不写", fx.calls.size(), 0);
        eq("视频没设过东西，没有日志", log, "");
        fx.calls.clear();
        SceneFix.run(fx, pr::get, flag, 0, true, true);
        eq("动态只写低音增强", fx.calls, List.of("set 0 BASS_ENHANCER_ENABLE=true"));

        // 3. 杜比服务还没准备好：一个场景都没处理成，下次再试
        fx = phone(); fx.failGet = true;
        flag = new FakePrefs();
        SceneFix.run(fx, pr::get, flag, 0, true, true);
        eq("没准备好不重置", count(fx.calls, "reset"), 0L);
        eq("没准备好不记已恢复", flag.contains(SceneFix.FLAG), false);
        eq("没准备好仍写用户设过的项", fx.get(0, BASS_ENHANCER_ENABLE), true);

        // 4. 用户自己设过的项照写，包括关
        FakePrefs s = new FakePrefs().put("dolby_spk_virtualizer", false).put("dolby_dialogue_enabled", true).put("dolby_dialogue_amount", 9)
                .put("dolby_virtualizer", true).put("dolby_stereo_widening", 50).put("dolby_ieq", "坏值");
        fx = phone();
        SceneFix.applyUserSet(fx, s, 1, true, true);
        eq("用户关的环绕照关", fx.get(1, SPEAKER_VIRTUALIZER), false);
        eq("用户开的对白增强", fx.get(1, DIALOGUE_ENHANCER_ENABLE), true);
        eq("用户的对白强度", fx.get(1, DIALOGUE_ENHANCER_AMOUNT), 9);
        eq("用户的耳机环绕", fx.get(1, HEADPHONE_VIRTUALIZER), true);
        eq("用户的立体声宽度", fx.get(1, STEREO_WIDENING_AMOUNT), 50);
        eq("智能均衡存的不是数字按 0", fx.get(1, IEQ_PRESET), 0);
        fx = phone();
        SceneFix.applyUserSet(fx, s, 1, false, true);
        eq("不支持立体声宽度就不写", fx.get(1, STEREO_WIDENING_AMOUNT), 32);

        // 5. 音量均衡：五档见 LevelerTuning，只在用户动过时写
        fx = phone(); fx.calls.clear();
        SceneFix.applyUserSet(fx, new FakePrefs().put("dolby_volume", true), 1, true, true);
        eq("只开了音量均衡：强度用适中，先写参数再打开", fx.calls, List.of("set 1 VOLUME_LEVELER_IN_TARGET=-152", "set 1 VOLUME_LEVELER_AMOUNT=3",
                "set 1 VOLUME_LEVELER_OUT_TARGET@0=-249", "set 1 VOLUME_LEVELER_OUT_TARGET@3=-217", "set 1 VOLUME_LEVELER_OUT_TARGET@6=-217", "set 1 VOLUME_LEVELER_ENABLE=true"));
        fx.calls.clear();
        SceneFix.applyUserSet(fx, new FakePrefs().put("dolby_volume_amount", 0), 2, true, true);
        eq("柔和", fx.calls, List.of("set 2 VOLUME_LEVELER_IN_TARGET=-168", "set 2 VOLUME_LEVELER_AMOUNT=0",
                "set 2 VOLUME_LEVELER_OUT_TARGET@0=-331", "set 2 VOLUME_LEVELER_OUT_TARGET@3=-285", "set 2 VOLUME_LEVELER_OUT_TARGET@6=-285"));
        fx.calls.clear();
        SceneFix.applyUserSet(fx, new FakePrefs().put("dolby_volume_amount", 30), 2, true, true);
        eq("档位号超出范围按最大", fx.get(2, VOLUME_LEVELER_AMOUNT), 6);
        fx.calls.clear();
        SceneFix.applyUserSet(fx, new FakePrefs().put("dolby_volume", true), 2, true, false);
        eq("不支持音量均衡就不写", fx.calls.size(), 0);
        fx.calls.clear();
        SceneFix.applyUserSet(fx, new FakePrefs(), 3, true, true);
        eq("什么都没设，什么都不写", fx.calls.size(), 0);

        // 6. 每一档的参数：五档各不相同，越往后整体越响、强度越大；不加音量的档位输出目标一定比输入目标低（否则核心不压大声）
        for (int o = 0; o < 3; o++) for (int p = 0; p < 8; p++) for (int i = 0; i < 5; i++) {
            int[] t = LevelerTuning.LEVELS[i], n = i < 4 ? LevelerTuning.LEVELS[i + 1] : null;
            int net = LevelerTuning.out(t, o, p) - t[LevelerTuning.IN] + LevelerTuning.VOLMAX[o][p];
            String at = "输出 " + o + " 场景 " + p + " 档 " + i;
            eq(at + "：固定增益正好抵消", net, LevelerTuning.net(t, o, p));
            if (net <= 0) eq(at + "：会压大声", LevelerTuning.out(t, o, p) < t[LevelerTuning.IN], true);
            if (n != null) eq(at + "：下一档更响更强", LevelerTuning.net(n, o, p) - net >= 20 && n[LevelerTuning.AMOUNT] > t[LevelerTuning.AMOUNT], true);
        }
        eq("中间的号按不高于它的一档", LevelerTuning.level(5), LevelerTuning.LEVELS[2]);
        eq("负数按第一档", LevelerTuning.level(-1), LevelerTuning.LEVELS[0]);
        eq("没选过强度用适中", LevelerTuning.level(LevelerTuning.DEFAULT), LevelerTuning.LEVELS[2]);

        // 7. 升级后第一次运行：各场景里存着的旧参数换成新的，只做一次；没动过响度平衡的场景不碰
        Map<Integer, FakePrefs> up = new HashMap<>();
        for (int p = 0; p < 8; p++) up.put(p, new FakePrefs());
        up.get(2).put("dolby_volume", true).put("dolby_volume_amount", 10); up.get(5).put("dolby_volume", false);
        FakePrefs done = new FakePrefs(); done.put(SceneFix.FLAG, true);
        fx = phone(); fx.calls.clear();
        fx.failPort = true;
        log = SceneFix.run(fx, up::get, done, 1, true, true);
        eq("杜比服务没准备好：不记已完成", done.contains(SceneFix.LEVELER), false);
        fx.failPort = false; fx.calls.clear();
        log = SceneFix.run(fx, up::get, done, 1, true, true);
        eq("换掉两个场景的旧参数", log, "retune leveler: scenes 2 5");
        eq("音乐场景按用户选的最大", fx.get(2, VOLUME_LEVELER_AMOUNT), 6);
        eq("只碰动过的场景", fx.calls.stream().allMatch(c -> c.startsWith("set 2 ") || c.startsWith("set 5 ")), true);
        eq("不顺手开关响度平衡", count(fx.calls, "set 5 VOLUME_LEVELER_ENABLE") + count(fx.calls, "set 2 VOLUME_LEVELER_ENABLE"), 0L);
        fx.calls.clear();
        eq("只做一次", SceneFix.run(fx, up::get, done, 1, true, true) + fx.calls, "[]");
        fx = phone(); FakePrefs fresh = new FakePrefs();
        SceneFix.run(fx, up::get, fresh, 1, true, true);
        eq("新装：恢复场景时已经用新参数，不再重复", fresh.contains(SceneFix.LEVELER), true);

        // 8. 声场扩展、虚拟低音：没设过什么都不写；设过的写在低音增强、立体声宽度之后（那两项会盖掉它）
        fx = phone(); fx.calls.clear();
        eq("没设过：什么都不写", SoundField.apply(fx, new FakePrefs().put("dolby_bass", true).put("dolby_stereo_widening", 50), 2) + fx.calls, "[]");
        SceneFix.applyUserSet(fx, new FakePrefs().put("dolby_bass", false).put("dolby_stereo_widening", 50).put(SoundField.BASS, true)
                .put(SoundField.BASS_LEVEL, 2).put(SoundField.SPEAKER, 3).put(SoundField.HEADPHONE, 1), 2, true, true);
        eq("顺序和编码", fx.calls, List.of("set 2 STEREO_WIDENING_AMOUNT=50", "set 2 BASS_ENHANCER_ENABLE=false", "set 2 #112@0=1", "set 2 #113@0=114", "set 2 #113@3=121"));
        fx.calls.clear();
        SoundField.apply(fx, new FakePrefs().put(SoundField.HEADPHONE, 0).put(SoundField.SPEAKER, 99), 1);
        eq("耳机关掉也要写；超出范围按最大", fx.calls, List.of("set 1 #113@0=112", "set 1 #113@3=120"));
        fx.calls.clear();
        SoundField.apply(fx, new FakePrefs().put(SoundField.BASS, false).put(SoundField.BASS_LEVEL, 3).put(SoundField.SPEAKER, 1), 2);
        eq("虚拟低音关掉：强度按 0 送，宽度不变", fx.calls, List.of("set 2 #112@0=0", "set 2 #113@0=104"));
        fx.calls.clear();
        SoundField.apply(fx, new FakePrefs().put("dolby_bass", false).put(SoundField.BASS_LEVEL, 2), 2);
        eq("以前只选过强度的：算开着，会明确写一次开", fx.calls, List.of("set 2 #112@0=1", "set 2 #113@0=102"));
        fx.calls.clear();
        SoundField.apply(fx, new FakePrefs().put("dolby_bass", true).put(SoundField.BASS_LEVEL, 2).put(SoundField.SPEAKER, 3).put(SoundField.CROSSTALK, true), 2);
        eq("横屏环绕开着：不用宽度，低音强度照旧", fx.calls, List.of("set 2 #112@0=1", "set 2 #113@0=134"));
        fx.calls.clear();
        SoundField.apply(fx, new FakePrefs().put(SoundField.SPEAKER, 3).put(SoundField.CROSSTALK, false), 2);
        eq("横屏环绕关掉：回到原来的宽度", fx.calls, List.of("set 2 #113@0=112"));
        fx.calls.clear();
        SoundField.apply(fx, new FakePrefs().put(SoundField.STYLE, 1), 2);
        SoundField.apply(fx, new FakePrefs().put(SoundField.STYLE, 2).put(SoundField.HEADPHONE, 3), 2);
        SoundField.apply(fx, new FakePrefs().put(SoundField.STYLE, 0), 2);
        SoundField.apply(fx, new FakePrefs().put(SoundField.STYLE, 9), 2);
        eq("耳机空间风格：和宽度合成一个数，只写给耳机", fx.calls, List.of("set 2 #113@3=124", "set 2 #113@3=131", "set 2 #113@3=120", "set 2 #113@3=128"));
        FakePrefs pick = new FakePrefs().put("dolby_bass", false);
        SoundField.save(pick, SoundField.BASS_LEVEL, 0);
        eq("选强度等于单独打开", SoundField.bassOn(pick, 5) && SoundField.level(pick, SoundField.BASS_LEVEL) == 0, true);
        FakePrefs first = new FakePrefs();
        SoundField.save(first, SoundField.BASS, true);
        eq("第一次手动打开：从“较强”开始", SoundField.level(first, SoundField.BASS_LEVEL), 1);
        SoundField.save(first, SoundField.BASS_LEVEL, 3); SoundField.save(first, SoundField.BASS, false);
        eq("关掉时不动选过的强度", SoundField.level(first, SoundField.BASS_LEVEL) + "" + SoundField.bassOn(first, 2), "3false");
        SoundField.save(first, SoundField.BASS, true);
        eq("再打开还是原来的强度", SoundField.level(first, SoundField.BASS_LEVEL), 3);
        FakePrefs vb = new FakePrefs();
        eq("虚拟低音没设过：按场景出厂值", SoundField.bassOn(vb, 2) && !SoundField.bassOn(vb, 3), true);
        eq("虚拟低音没设过、动过低音增强：跟着它", SoundField.bassOn(vb.put("dolby_bass", false), 2), false);
        eq("虚拟低音单独设过：不跟", SoundField.bassOn(vb.put(SoundField.BASS, true), 2), true);

        System.out.println("通过 " + ok + "，失败 " + bad);
        System.exit(bad);
    }
}
