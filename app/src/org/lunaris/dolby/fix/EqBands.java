package org.lunaris.dolby.fix;

import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

/**
 * 均衡器的频点和增益单位。
 *
 * 杜比核心固定 20 个频点（dax-default.xml 里图形均衡器的那一组），App 按位置把增益写进去。原版 App 自己列的频率和核心对不上：
 * 20 段的表多了一个 32、少了 13875，整体差一格（标 1031 Hz 的实际是 1313 Hz）；10 段、15 段差得更多（10 段里标 64 Hz 的实际是 234 Hz）。
 * 所以图上标错，按频率换算的导入（AutoEQ、.vdc）也落到隔壁频点。这里按写进去的位置给出真实频率，写进去的位置不变，已有设置的声音不变。
 *
 * 增益的单位是 1/16 dB（写 160 = 10 dB，实测核心到 ±20 dB 都准），原版当成 0.1 dB：显示 10 dB 实际 6.25 dB。
 */
public final class EqBands {
    private EqBands() { }

    /** 1 dB 是多少 */
    public static final int UNIT = 16;
    /** 最多加减多少：±12 dB */
    public static final int LIMIT = 12 * UNIT;

    private static final int[] CORE = {47, 141, 234, 328, 469, 656, 844, 1031, 1313, 1688, 2250, 3000, 3750, 4688, 5813, 7125, 9000, 11250, 13875, 19688};

    /** 原版的位置表（TEN_BAND_INDICES、FIFTEEN_BAND_INDICES）→ 真实频率 */
    public static List<Integer> of(List<Integer> places) {
        List<Integer> r = new ArrayList<>();
        for (int i : places) r.add(CORE[i]);
        return Collections.unmodifiableList(r);
    }

    public static List<Integer> all() {
        List<Integer> r = new ArrayList<>();
        for (int f : CORE) r.add(f);
        return Collections.unmodifiableList(r);
    }
}
