package org.lunaris.dolby.info;

/**
 * 外放保护的判断（纯逻辑，不碰系统，便于在电脑上测试；由 SpeakerSpat.watch 调用）。
 *
 * 目的：用扬声器时空间音频总开关关着，戴耳机时开着。
 * 要在开始放歌之前就关好：播放器和解码器在起播那一刻看空间音频开没开，开着就按空间音频要多声道，
 * 起播后再关，这一首就没有杜比的扬声器环绕了，要换一首才好（1.6.0-pma120.8、.9 的问题）。
 * 也不能一见到扬声器就关：耳机断开重连、切换蓝牙编码时声音会短暂落到扬声器，ColorOS 把这时的“关”
 * 也记到耳机头上，耳机管理程序在耳机连回来的瞬间看到是关的，就命令耳机停发转头数据，之后不再恢复。
 *
 * 另外，耳机每次重连后，手机蓝牙服务仍记着“已经通知过耳机打开”（日志：set = true, preMode = true），不再通知，
 * 耳机就不送转头数据；要把开关关一下再打开才行。所以耳机连上稳定后替用户做一次（“重新通知”），
 * 之后真的在放歌而耳机仍没数据时，再做最多一次。
 *
 * 打电话（响铃、通话、微信语音）时声音会在扬声器、听筒、蓝牙通话通道之间切来切去，都不是“换到耳机”：
 * 通话期间绝不打开；一直在外放的，通话中也保持关着（系统切到听筒时会自己打开）；戴着耳机的完全不碰，打完再说。
 */
public final class SpkGuard {
    public static final int OTHER = -1, HEADPHONE = 0, SPEAKER = 1;
    public static final int NONE = 0, TURN_OFF = 1, TURN_ON = 2, SETTLED = 3;

    /** 落到扬声器后先等这么久：断开那一刻播放器还没来得及暂停。 */
    static final long STABLE = 2000;
    /** 没在放歌时，扬声器稳定这么久才算真的改用外放（真机上耳机重连、换编码的空当最长 6 秒）。 */
    static final long IDLE_OFF = 10000;
    /** 外放期间隔多久再查一次（系统会自己重新打开）。 */
    static final long RECHECK = 1500;
    /** 放回去之后隔多久核对；没真的打开就再开一次，最多 TRIES 次。 */
    static final long VERIFY = 1500;
    static final int TRIES = 4;

    /** 耳机连上多久后看要不要重新通知（耳机管理程序在连上约 5 秒时还会处理一次，等它做完）。 */
    static final long HEAD_FIRST = 7000;
    /** 放着歌连续这么久没有转头数据才算没有（刚开始放时要等第一次数据）。 */
    static final long HEAD_SILENT = 3000;
    /** 关和开之间隔多久。 */
    static final long KICK_GAP = 1200;
    static final int KICKS = 2;
    static final long HEAD_MAX = 60000;
    /** 挂断后这么久以内短暂落到扬声器，不算耳机断开（蓝牙从通话通道切回音乐通道）。 */
    static final long AFTER_CALL = 5000;
    private static final int IN_CALL = -2;

    /** 头部跟踪的状态：没开或没有头部传感器；没在用；在用但没有数据；有数据。 */
    public static final int HEAD_UNWANTED = 0, HEAD_IDLE = 1, HEAD_NODATA = 2, HEAD_DATA = 3;

    public interface Switch {
        boolean enabled() throws Exception;
        int head() throws Exception;
    }

    private int dev = OTHER;
    private long devSince, nextCheck, nextTry;
    private int tries;
    private boolean owed;
    /** 模块在外放时关过，还没在耳机上核对过（系统对扬声器和耳机分开记）。 */
    private boolean dirty;
    private int lastReal = OTHER, kicks;
    private boolean headDone;
    private long headNext, headGap, silentSince;
    /** 已经确定是在外放（等够了时间），不是耳机重连的空当；换到耳机才清掉。 */
    private boolean onSpeaker;
    private boolean hadHeadphone;
    private long callEnd = Long.MIN_VALUE / 2;

    /** owed：上次留下的“是模块关的”标记。 */
    public SpkGuard(boolean owed) { this.owed = owed; dirty = owed; }

    /** 是否还欠着“放回去”（对应标记文件）。 */
    public boolean owed() { return owed; }

    /** 返回要做的事。TURN_OFF / TURN_ON 之后 owed() 仍为 true；SETTLED 表示已核对（或放弃），标记可删。 */
    public int step(long now, int device, boolean playing, boolean manual, boolean call, Switch sw) throws Exception {
        if (call) return call(now, device, manual, sw);
        if (dev == IN_CALL) {
            callEnd = now;
            headNext = Math.max(headNext, now + HEAD_FIRST);
        }
        if (device != dev) {
            dev = device; devSince = now; nextCheck = now; nextTry = now; tries = 0;
        }
        boolean blip = device == SPEAKER && lastReal == HEADPHONE && now - callEnd < AFTER_CALL;
        if (device != OTHER && device != lastReal && !blip) {
            lastReal = device;
            if (device == HEADPHONE) {
                onSpeaker = false; hadHeadphone = true;
                if (dirty) owed = true;      // 外放时关过：在耳机上放回去并核对
                kicks = 0; headDone = false; silentSince = 0;
                headNext = now + HEAD_FIRST; headGap = HEAD_SILENT;
            }
        }
        if (device == HEADPHONE) {
            if (!owed) return head(now, playing, sw);
            int r = restore(now, sw);
            if (r == SETTLED) dirty = false;
            return r;
        }
        if (device != SPEAKER) return NONE;
        if (manual) {                 // 用户在杜比 App 里外放时手动打开了：不管，也不再欠着
            if (!owed) return NONE;
            owed = false;
            return SETTLED;
        }
        if (!onSpeaker && now - devSince < (playing ? STABLE : IDLE_OFF) || now < nextCheck) return NONE;
        onSpeaker = true;
        nextCheck = now + RECHECK;    // 关掉以后系统可能自己重新打开，醒着时再看
        if (!sw.enabled()) return NONE;
        owed = dirty = true;
        return TURN_OFF;
    }

    /** 响铃或通话中。只会关，不会开。 */
    private int call(long now, int device, boolean manual, Switch sw) throws Exception {
        if (dev != IN_CALL) {
            dev = IN_CALL; nextCheck = now;
            // 来电前一瞬间落到扬声器，不算耳机断开
            if (lastReal == SPEAKER && !onSpeaker && hadHeadphone) lastReal = HEADPHONE;
        }
        if (!onSpeaker || device == HEADPHONE || manual || now < nextCheck) return NONE;
        nextCheck = now + RECHECK;
        if (!sw.enabled()) return NONE;
        owed = dirty = true;
        return TURN_OFF;
    }

    /** 耳机连着、开关不欠：看要不要重新通知耳机送转头数据。 */
    private int head(long now, boolean playing, Switch sw) throws Exception {
        if (headDone || now < headNext) return NONE;
        boolean first = kicks == 0 && headGap == HEAD_SILENT && silentSince == 0;
        if (!first && !playing) {            // 没在放歌时看不出有没有数据
            silentSince = 0;
            headNext = now;
            return NONE;
        }
        if (!sw.enabled()) {                 // 用户自己关着：不碰，也不用再看
            headDone = true;
            return NONE;
        }
        int h = sw.head();
        if (h == HEAD_DATA || h == HEAD_UNWANTED) {
            headDone = true;
            return NONE;
        }
        if (h == HEAD_IDLE && first) return kick(now);
        if (h == HEAD_NODATA) {
            if (silentSince == 0) silentSince = now;
            if (now - silentSince >= HEAD_SILENT) return kick(now);
            headNext = now + HEAD_SILENT;
            return NONE;
        }
        // 在放歌但没走空间音频（例如直通）：越看越稀
        silentSince = 0;
        headGap = Math.min(headGap * 2, HEAD_MAX);
        headNext = now + headGap;
        return NONE;
    }

    private int kick(long now) {
        if (++kicks >= KICKS) headDone = true;
        silentSince = 0;
        headGap = HEAD_SILENT * 2;
        headNext = now + HEAD_FIRST;
        owed = true; tries = 0; nextTry = now + KICK_GAP;
        return TURN_OFF;
    }

    /** 戴着耳机、还想知道有没有数据：这时才需要查“在不在放歌”。 */
    public boolean watchingHead() { return lastReal == HEADPHONE && !headDone; }

    /** 从 dumpsys media.audio_policy 的文字里看头部跟踪的状态。 */
    public static int parseHead(String dump) {
        int a = dump.indexOf("Spatializer:");
        if (a < 0) return HEAD_UNWANTED;
        String s = dump.substring(a);
        java.util.regex.Matcher m = java.util.regex.Pattern.compile("HeadSensorHandle: (0x[0-9a-fA-F]+)").matcher(s);
        if (!m.find() || m.group(1).equalsIgnoreCase("0xffffffff") || !s.contains("Desired: WORLD_RELATIVE")) return HEAD_UNWANTED;
        java.util.regex.Matcher p = java.util.regex.Pattern.compile(
                "\\[Handle: " + m.group(1) + ",[^\\n]*max ([0-9.]+) min ([0-9.]+)").matcher(s);
        if (!p.find()) return HEAD_IDLE;
        return Double.parseDouble(p.group(1)) == 0 && Double.parseDouble(p.group(2)) > 1e9 ? HEAD_NODATA : HEAD_DATA;
    }

    private int restore(long now, Switch sw) throws Exception {
        if (now < nextTry) return NONE;
        if (tries > 0 && (sw.enabled() || tries >= TRIES)) {
            owed = false; tries = 0;
            return SETTLED;
        }
        tries++;
        nextTry = now + VERIFY;
        return TURN_ON;
    }

    /** 现在起最多可以睡多久不用叫醒（毫秒）；没有要等的事就返回 max。 */
    public long sleep(long now, boolean playing, long max) {
        long t = max;
        if (dev == IN_CALL) t = onSpeaker ? Math.min(t, nextCheck - now) : t;
        else if (dev == SPEAKER && playing) t = Math.min(t, Math.max(nextCheck, onSpeaker ? now : devSince + STABLE) - now);
        else if (owed && dev == HEADPHONE) t = Math.min(t, nextTry - now);
        else if (dev == HEADPHONE && !headDone) t = Math.min(t, headNext > now ? headNext - now : max);
        else if (dev == SPEAKER && !onSpeaker && now - devSince < IDLE_OFF) t = Math.min(t, devSince + IDLE_OFF - now);
        return Math.max(50, t);
    }
}
