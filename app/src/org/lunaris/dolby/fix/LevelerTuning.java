package org.lunaris.dolby.fix;

import org.lunaris.dolby.DolbyConstants.DsParam;
import org.lunaris.dolby.audio.DolbyAudioEffect;

/**
 * 响度平衡的五个档位。替换原 App 的 DolbyRepository.applyVolumeLevelerTuning，SceneFix 也用它。
 *
 * 原来的写法：“柔和”的输出目标是 -20 dB，后四档都是 -16 dB，只差强度（1 / 3 / 6 / 10）。
 * 在电脑上直接运行杜比核心、逐档量响度（tests/test_leveler.py）看到三个问题：
 *  1. 输入目标不高于输出目标时，核心只抬小声、不压大声；而核心的响度读数比 LUFS 高约 6 dB，
 *     “-16 dB”相当于 -22 LUFS，平时的歌都比它响。所以后四档放正常音乐时输出完全一样。
 *  2. 响度平衡打开时，核心会把调音文件里的 volmax-boost 加进总音量（关着时不加）：
 *     扬声器 2～6 dB，耳机 2 dB，和选哪一档无关。一打开就变响就是因为它。
 *  3. 参数一次写给所有输出，而各场景、各输出的 volmax-boost 不一样，没法一起抵消。
 *
 * 现在：每档自己的强度、输入目标和整体增减（相对关闭时）；输出目标按场景和输出分别算，正好抵消 volmax-boost。
 * 输入目标比输出目标高，大声小声都会调整。相邻两档在响的歌、正常音量、小声的内容上都差得出来。
 * 扬声器的喇叭保护会把响的地方压平，档位间的差别会变小，所以它的间隔拉得比耳机大一点。
 */
public final class LevelerTuning {
    /** 没选过强度时用的档位（适中）。 */
    public static final int DEFAULT = 3;

    /** 档位号沿用原 App 存在设置里的值（dolby_volume_leveler_strength_values）。单位 1/16 dB。 */
    static final int LEVEL = 0, AMOUNT = 1, IN = 2, SPEAKER = 3, OTHERS = 4;
    static final int[][] LEVELS = {
        //  档位  强度   输入目标  扬声器增减  耳机等增减
        {   0,    0,    -168,     -99,       -85 },   // 柔和
        {   1,    1,    -160,     -73,       -61 },   // 较轻
        {   3,    3,    -152,     -46,       -33 },   // 适中
        {   6,    4,    -148,     -19,       -10 },   // 较强
        {  10,    6,    -140,      17,        16 },   // 最大
    };

    /** 杜比服务按端口认输出：手机扬声器、有线耳机（蓝牙、USB 耳机共用这份）、其他（投屏等）。 */
    static final int[] PORTS = {0, 3, 6};
    /** 调音文件 dax-default.xml 里的 volmax-boost，行和 PORTS 对应，列是场景号。测试会和文件核对。 */
    static final int[][] VOLMAX = {
        {98, 42, 64, 32, 30, 30, 30, 30},
        {32, 32, 32, 32,  0,  0,  9, 18},
        {32, 32, 32, 32, 32, 32, 32, 32},
    };

    private LevelerTuning() {}

    /** 由改过的 applyVolumeLevelerTuning 调用。 */
    public static void apply(DolbyAudioEffect fx, int profile, int level) {
        int[] t = level(level);
        fx.setDapParameter(DsParam.VOLUME_LEVELER_IN_TARGET, t[IN], profile);
        fx.setDapParameter(DsParam.VOLUME_LEVELER_AMOUNT, t[AMOUNT], profile);
        for (int o = 0; o < PORTS.length; o++)
            fx.setDapPortParameter(DsParam.VOLUME_LEVELER_OUT_TARGET, out(t, o, profile), profile, PORTS[o]);
    }

    /** 不高于它的最近一档；比最小的还小就用第一档。 */
    static int[] level(int level) {
        int[] r = LEVELS[0];
        for (int[] t : LEVELS) if (t[LEVEL] <= level) r = t;
        return r;
    }

    /** “视频”场景的扬声器本来就顶着喇叭保护，响的内容上后两档会贴在一起，所以前四档再低一点。 */
    static final int VIDEO = 1, VIDEO_SPEAKER = -9;

    /** 相对关闭响度平衡时整体增减多少。 */
    static int net(int[] t, int output, int profile) {
        int net = t[output == 0 ? SPEAKER : OTHERS];
        return output == 0 && profile == VIDEO && net < 0 ? net + VIDEO_SPEAKER : net;
    }

    /** 这种输出在这个场景下的输出目标。整体不加音量的档位必须比输入目标低，否则核心不压大声。 */
    static int out(int[] t, int output, int profile) {
        int[] v = VOLMAX[output];
        int net = net(t, output, profile);
        int o = t[IN] + net - v[Math.max(0, Math.min(v.length - 1, profile))];
        if (net <= 0) o = Math.min(o, t[IN] - 1);
        return Math.max(-640, Math.min(0, o));
    }
}
