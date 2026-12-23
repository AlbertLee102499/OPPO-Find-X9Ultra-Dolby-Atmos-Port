package org.lunaris.dolby.info;

/**
 * 外放保护的判断（纯逻辑，不碰系统，便于在电脑上测试；由 SpeakerSpat.watch 调用）。
 *
 * 目的：扬声器上真的在放媒体声音时，空间音频总开关关着；其余时候都开着。
 * 不能一见到扬声器就关：耳机断开重连、切换蓝牙编码时声音会短暂落到扬声器，ColorOS 把这时的“关”
 * 也记到耳机头上，耳机管理程序在耳机连回来的瞬间看到是关的，就命令耳机停发转头数据，之后不再恢复。
 */
public final class SpkGuard {
    public static final int OTHER = -1, HEADPHONE = 0, SPEAKER = 1;
    public static final int NONE = 0, TURN_OFF = 1, TURN_ON = 2, SETTLED = 3;

    /** 落到扬声器后先等这么久：断开那一刻播放器还没来得及暂停。 */
    static final long STABLE = 2000;
    /** 外放停了这么久就把开关放回去，等耳机连上时已经是开的。 */
    static final long QUIET = 8000;
    /** 外放期间隔多久再查一次（系统会自己重新打开）。 */
    static final long RECHECK = 1500;
    /** 放回去之后隔多久核对；没真的打开就再开一次，最多 TRIES 次。 */
    static final long VERIFY = 1500;
    static final int TRIES = 4;

    public interface Switch { boolean enabled() throws Exception; }

    private int dev = OTHER;
    private long devSince, lastPlay, nextCheck, nextTry;
    private int tries;
    private boolean owed;

    /** owed：上次留下的“是模块关的”标记。 */
    public SpkGuard(boolean owed) { this.owed = owed; }

    /** 是否还欠着“放回去”（对应标记文件）。 */
    public boolean owed() { return owed; }

    /** 返回要做的事。TURN_OFF / TURN_ON 之后 owed() 仍为 true；SETTLED 表示已核对（或放弃），标记可删。 */
    public int step(long now, int device, boolean playing, boolean manual, Switch sw) throws Exception {
        if (device != dev) {
            dev = device; devSince = now; lastPlay = now; nextCheck = now; nextTry = now; tries = 0;
        }
        if (device == HEADPHONE) return owed ? restore(now, sw) : NONE;
        if (device != SPEAKER) return NONE;
        if (manual) {                 // 用户在杜比 App 里外放时手动打开了：不管，也不再欠着
            if (!owed) return NONE;
            owed = false;
            return SETTLED;
        }
        if (playing) {
            lastPlay = now; tries = 0; nextTry = now;
            if (now - devSince < STABLE || now < nextCheck) return NONE;
            nextCheck = now + RECHECK;
            if (!sw.enabled()) return NONE;
            owed = true;
            return TURN_OFF;
        }
        nextCheck = now;              // 下次一开始放就立刻查
        return owed && now - lastPlay >= QUIET ? restore(now, sw) : NONE;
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
        if (dev == SPEAKER && playing) t = Math.min(t, Math.max(nextCheck, devSince + STABLE) - now);
        else if (owed && dev == HEADPHONE) t = Math.min(t, nextTry - now);
        else if (owed && dev == SPEAKER) t = Math.min(t, Math.max(nextTry, lastPlay + QUIET) - now);
        return Math.max(50, t);
    }
}
