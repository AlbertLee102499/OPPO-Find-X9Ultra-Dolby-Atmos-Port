package org.lunaris.dolby.info;

import java.lang.reflect.Constructor;
import android.os.IBinder;
import java.lang.reflect.Method;
import java.util.List;

/**
 * 由模块用 root 运行：把手机扬声器从系统“可用空间音频的设备”里拿掉或放回去。
 * 拿掉以后，外放时系统把空间音频的级别设成关闭，声音不再进空间音频（双声道和多声道都一样），
 * 戴耳机时照旧。用来让“双声道也进空间音频”（STEREO_SPAT=1）只在耳机上生效。
 *
 * 用法：app_process /system/bin org.lunaris.dolby.info.SpeakerSpat off|on|status
 * 输出一行：off / on 表示扬声器现在是否在列表里；ERR 开头表示失败。
 */
public final class SpeakerSpat {
    /** 杜比 App 外放时手动打开空间音频会建这个文件，见 glass/SpatialSwitch.kt。 */
    /** App 默认存在设备加密区（defaultToDeviceProtectedStorage），所以在 user_de 下。 */
    private static final java.io.File MANUAL = new java.io.File("/data/user_de/0/org.lunaris.dolby/files/spatial_speaker_manual");
    /** 用户在杜比 App 里外放时选的：0 关，1 开（同上，见 SpatialSwitch.kt）。 */
    private static final java.io.File CHOICE = new java.io.File("/data/user_de/0/org.lunaris.dolby/files/spatial_speaker_choice");
    private static final int ROLE_OUTPUT = 2;           // AudioDeviceAttributes.ROLE_OUTPUT
    private static final int TYPE_BUILTIN_SPEAKER = 2;  // AudioDeviceInfo.TYPE_BUILTIN_SPEAKER
    private static final int TYPE_EARPIECE = 1;         // AudioDeviceInfo.TYPE_BUILTIN_EARPIECE
    private static final int TYPE_SCO = 7;              // AudioDeviceInfo.TYPE_BLUETOOTH_SCO：蓝牙通话通道
    public static void main(String[] args) {
        String cmd = args.length > 0 ? args[0] : "status";
        try {
            IBinder b = (IBinder) Class.forName("android.os.ServiceManager")
                    .getMethod("getService", String.class).invoke(null, "audio");
            if (b == null) { System.out.println("ERR no_audio_service"); System.exit(2); }
            Object svc = Class.forName("android.media.IAudioService$Stub")
                    .getMethod("asInterface", IBinder.class).invoke(null, b);
            Class<?> c = Class.forName("android.media.IAudioService");
            // AudioDeviceAttributes 是系统接口，公开的 SDK 里没有，用反射
            Class<?> ada = Class.forName("android.media.AudioDeviceAttributes");
            Constructor<?> k = ada.getConstructor(int.class, int.class, String.class);
            Object spk = k.newInstance(ROLE_OUTPUT, TYPE_BUILTIN_SPEAKER, "");
            if ("off".equals(cmd)) {
                c.getMethod("removeSpatializerCompatibleAudioDevice", ada).invoke(svc, spk);
            } else if ("on".equals(cmd)) {
                c.getMethod("addSpatializerCompatibleAudioDevice", ada).invoke(svc, spk);
            } else if ("all-off".equals(cmd) || "all-on".equals(cmd)) {
                // 空间音频总开关（设置里那个），测试用
                c.getMethod("setSpatializerEnabled", boolean.class).invoke(svc, "all-on".equals(cmd));
                System.out.println("enabled=" + c.getMethod("isSpatializerEnabled").invoke(svc));
                System.exit(0);
            } else if ("watch".equals(cmd)) {
                // 系统框架重启后，手里的音频服务就作废了：马上退出，由 spkwatch.sh 重新启动、连上新的
                b.linkToDeath(() -> {
                    System.out.println(System.currentTimeMillis() / 1000 + " audio service died: restart");
                    Runtime.getRuntime().halt(3);
                }, 0);
                watch(c, svc, args.length > 1 ? args[1] : "/data/adb/dolby_pjz110_fix/spatial-off-by-module", args.length > 2 && args[2].equals("speaker"));
                System.exit(5);     // 只看外放时，用户又打开了：不用看着
            } else if (!"status".equals(cmd)) {
                System.out.println("ERR usage: off|on|status|all-off|all-on|watch [mark [speaker]]");
                System.exit(2);
            }
            System.out.println(speakerListed(c, svc) ? "on" : "off");
            System.exit(0);
        } catch (Throwable t) {
            Throwable e = t.getCause() != null ? t.getCause() : t;
            System.out.println("ERR " + e.getClass().getSimpleName() + ": " + e.getMessage());
            System.exit(1);
        }
    }

    private static boolean speakerListed(Class<?> c, Object svc) throws Exception {
        Method m = c.getMethod("getSpatializerCompatibleAudioDevices");
        List<?> list = (List<?>) m.invoke(svc);
        if (list == null) return false;
        for (Object o : list) {
            int role = (Integer) o.getClass().getMethod("getRole").invoke(o);
            int type = (Integer) o.getClass().getMethod("getType").invoke(o);
            if (role == ROLE_OUTPUT && type == TYPE_BUILTIN_SPEAKER) return true;
        }
        return false;
    }

    /**
     * 常驻：用扬声器时关掉空间音频总开关，换到耳机后放回去。什么时候关、什么时候放回去见 SpkGuard。
     * 用标记文件记住“是模块关的”，只恢复模块关掉的；重启后标记还在，按当前设备补一次。
     * speakerOnly：只看外放（见 SpkGuard）。不赶在起播之前，所以不管有没有在放歌，平时全靠系统通知叫醒；
     * 用户改成开着就收工，程序返回 5（spkwatch.sh 不再拉起），下次关掉时 App 会让模块重新启动它。
     */
    private static void watch(Class<?> c, Object svc, String markPath, boolean speakerOnly) throws Exception {
        java.io.File mark = new java.io.File(markPath), headFile = new java.io.File(mark.getParentFile(), "spatial-headphones");
        Method devices = null;
        for (Method m : c.getMethods()) {
            if (m.getName().equals("getDevicesForAttributes") && m.getParameterTypes().length == 1) devices = m;
        }
        if (devices == null) { System.out.println("ERR no getDevicesForAttributes"); System.exit(1); }
        Method mode = null;
        try { mode = c.getMethod("getMode"); }
        catch (Throwable t) { System.out.println("call mode unavailable: " + t); }   // 只能靠听筒和蓝牙通话通道来认通话
        Method isEn = c.getMethod("isSpatializerEnabled");
        Method setEn = c.getMethod("setSpatializerEnabled", boolean.class);
        Object media = new android.media.AudioAttributes.Builder()
                .setUsage(android.media.AudioAttributes.USAGE_MEDIA).build();
        String head = speakerOnly ? read(headFile) : "";
        SpkGuard guard = new SpkGuard(mark.exists(), speakerOnly, head.equals("1") ? Boolean.TRUE : head.equals("0") ? Boolean.FALSE : null);
        SpkGuard.Switch sw = new SpkGuard.Switch() {
            @Override public boolean enabled() throws Exception { return (Boolean) isEn.invoke(svc); }
            @Override public int head() {
                int h = SpkGuard.parseHead(dump("media.audio_policy"));
                System.out.println(System.currentTimeMillis() / 1000 + " head data: " + new String[]{"not wanted", "idle", "none", "ok"}[h]);
                return h;
            }
        };
        int last = SpkGuard.OTHER, errors = 0;
        boolean playing = false, manualSeen = false, callSeen = false;
        String lastTypes = null;
        // 省电：能收到系统通知（媒体输出设备变了、空间音频开关变了）就平时睡着，有事件再醒；
        // 每次醒来后 BURST 毫秒内照旧每 150 毫秒看一次（判断逻辑不变），之后每 IDLE 毫秒兜底看一次。
        // 收不到通知时和原来一样一直每 150 毫秒看一次。
        int events = listen(c, svc, media);
        boolean playEvents = (events & 4) != 0;      // 有声音开始或停止时会通知
        boolean idleOk = (events & 1) != 0;          // 设备变化收得到才敢睡
        boolean spatEvents = (events & 2) != 0;      // 空间音频开关变化也收得到：外放时不用频繁再查
        System.out.println("OK watching" + (speakerOnly ? " speaker only" : "") + (idleOk ? " (events" + (spatEvents ? "" : ", no spatial events") + ")" : " (polling)"));
        long burstUntil = android.os.SystemClock.uptimeMillis() + BURST;
        // 亲眼见到一次“设备变了且通知确实来了”之前，最多睡 0.5 秒；发现设备变了却没收到通知，就退回一直轮询
        boolean devConfirmed = false;
        long pendingSince = 0;   // 看到设备变了、通知还没到：从这时起再等 GRACE 毫秒（通知是异步送达的，可能比我们自己查到还晚）
        while (true) {
            if (speakerOnly && !read(CHOICE).equals("0")) {
                mark.delete();
                System.out.println(System.currentTimeMillis() / 1000 + " speaker: user turned it on, stop watching");
                return;
            }
            long t0 = android.os.SystemClock.uptimeMillis();
            if (pendingSince > 0) {
                if (lastDevEvent >= pendingSince - BURST) {
                    if (!devConfirmed) System.out.println(System.currentTimeMillis() / 1000 + " device events confirmed (late)");
                    devConfirmed = true;
                    pendingSince = 0;
                } else if (t0 - pendingSince > GRACE) {
                    idleOk = false;
                    pendingSince = 0;
                    System.out.println(System.currentTimeMillis() / 1000 + " device changed without event: back to polling");
                } else {
                    burstUntil = Math.max(burstUntil, t0 + 150);   // 等的这段时间保持快速
                }
            }
            boolean fast = !idleOk && !speakerOnly || t0 < burstUntil;
            int now = SpkGuard.OTHER;
            String types = "";
            boolean call = false;
            try {
                List<?> list = (List<?>) devices.invoke(svc, media);
                if (list != null && !list.isEmpty()) {
                    // 只要有耳机类设备就算“不是扬声器”；一个都没有才算外放（第一个设备不一定是扬声器）
                    now = SpkGuard.SPEAKER;
                    boolean headphone = false;
                    StringBuilder sb = new StringBuilder();
                    for (Object d : list) {
                        int type = (Integer) d.getClass().getMethod("getType").invoke(d);
                        sb.append(type).append(' ');
                        if (isHeadphone(type)) headphone = true;
                        if (type == TYPE_EARPIECE || type == TYPE_SCO) { now = SpkGuard.OTHER; call = true; }
                    }
                    if (headphone && !call) now = SpkGuard.HEADPHONE;
                    types = sb.toString().trim();
                }
                errors = 0;
            } catch (Throwable t) {
                if (t.getCause() instanceof android.os.DeadObjectException) {
                    System.out.println(System.currentTimeMillis() / 1000 + " audio service gone: restart");
                    Runtime.getRuntime().halt(3);
                }
                if (errors++ < 5) {
                    Throwable e = t.getCause() != null ? t.getCause() : t;
                    System.out.println(System.currentTimeMillis() / 1000 + " query failed: " + e);
                }
            }
            if (mode != null) {
                try {
                    // 1 响铃、2 通话、3 网络语音，更大的是来电代接和转接；0 平时，负数是查不到
                    if ((Integer) mode.invoke(svc) > 0) call = true;
                } catch (Throwable t) {
                    Throwable e = t.getCause() != null ? t.getCause() : t;
                    System.out.println("call mode failed: " + e);
                    mode = null;
                }
            }
            if (call != callSeen) System.out.println(System.currentTimeMillis() / 1000 + (call ? " call: start" : " call: end"));
            callSeen = call;
            if (!types.equals(lastTypes)) {
                System.out.println(System.currentTimeMillis() / 1000 + " media devices: [" + types + "]");
                if (lastTypes != null && idleOk) {
                    if (lastDevEvent > 0 && t0 - lastDevEvent < BURST) {
                        if (!devConfirmed) System.out.println(System.currentTimeMillis() / 1000 + " device events confirmed");
                        devConfirmed = true;
                    } else if (pendingSince == 0) {
                        pendingSince = t0;
                    }
                }
                lastTypes = types;
            }
            if (!call && now == SpkGuard.HEADPHONE && last != now && MANUAL.exists()) MANUAL.delete();
            boolean manual = (now == SpkGuard.SPEAKER || call) && MANUAL.exists();
            if (manual && !manualSeen) System.out.println(System.currentTimeMillis() / 1000 + " speaker: manual on, leave it");
            manualSeen = manual;
            playing = !speakerOnly && !call && (now == SpkGuard.SPEAKER || now == SpkGuard.HEADPHONE && guard.watchingHead()) && musicActive();
            last = now;
            switch (guard.step(t0, now, playing, manual, call, sw)) {
                case SpkGuard.TURN_OFF:
                    // 刚才那一下是用户自己打开的（App 先记下选择再打开），别给他关回去；下一轮就收工
                    if (speakerOnly && !read(CHOICE).equals("0")) break;
                    mark.getParentFile().mkdirs();
                    mark.createNewFile();   // 先记下再关：中途被杀也知道要放回去
                    setEn.invoke(svc, false);
                    System.out.println(System.currentTimeMillis() / 1000 + " " + (call ? "call: spatial off" : now == SpkGuard.SPEAKER ? "speaker: spatial off" : "headphones: spatial off, tell them again"));
                    break;
                case SpkGuard.TURN_ON:
                    setEn.invoke(svc, true);
                    System.out.println(System.currentTimeMillis() / 1000 + (now == SpkGuard.HEADPHONE ? " headphones" : " speaker idle") + ": spatial on");
                    break;
                case SpkGuard.SETTLED:
                    mark.delete();
                    System.out.println(System.currentTimeMillis() / 1000 + (speakerOnly ? " headphones: done, enabled=" : " restored, enabled=") + isEn.invoke(svc));
                    break;
                default:
            }
            if (speakerOnly && guard.headOn() != null && !head.equals(guard.headOn() ? "1" : "0")) {
                head = guard.headOn() ? "1" : "0";
                System.out.println(System.currentTimeMillis() / 1000 + " headphones: user has it " + (guard.headOn() ? "on" : "off"));
                try (java.io.FileWriter w = new java.io.FileWriter(headFile)) { w.write(head); }
                catch (java.io.IOException e) { System.out.println("save failed: " + e); }
            }
            if (fast) {
                Thread.sleep(150);
            } else {
                // 收不到通知的那几种情况，外放时改成勤查
                long idle = speakerOnly ? (idleOk && spatEvents ? IDLE : 2000) : devConfirmed ? IDLE : 500;
                // 播放通知也要亲眼见过一次才信（ColorOS 有注册得上却不通知的先例）
                if (!speakerOnly && now == SpkGuard.SPEAKER && (!playEvents || playPing == 0)) idle = Math.min(idle, 1000);
                idle = guard.sleep(t0, playing, idle);
                // 处理期间已经来过事件就不睡（否则会多等一整个兜底时间）
                if (lastEvent > t0 || waitEvent(idle, !speakerOnly && now == SpkGuard.SPEAKER)) {
                    burstUntil = android.os.SystemClock.uptimeMillis() + BURST;
                }
            }
            if (lastEvent > t0) {
                burstUntil = Math.max(burstUntil, lastEvent + BURST);
            }
        }
    }

    /** 文件的第一行；没有就是空串。 */
    private static String read(java.io.File f) {
        try (java.io.BufferedReader r = new java.io.BufferedReader(new java.io.FileReader(f))) {
            String s = r.readLine();
            return s == null ? "" : s.trim();
        } catch (java.io.IOException e) { return ""; }
    }

    private static final long BURST = 4000, IDLE = 10000, GRACE = 2000;
    private static final Object LOCK = new Object();
    private static volatile long lastEvent, lastDevEvent;

    /** 系统回调只用来叫醒循环，内容不看（判断仍以每次查询的结果为准）。 */
    private static final class Wake extends android.os.Binder {
        private final boolean device;
        private final String name;
        private boolean seen;
        Wake(String name, boolean device) { this.name = name; this.device = device; }
        @Override
        protected boolean onTransact(int code, android.os.Parcel data, android.os.Parcel reply, int flags)
                throws android.os.RemoteException {
            if (code == INTERFACE_TRANSACTION || code == DUMP_TRANSACTION || code == PING_TRANSACTION)
                return super.onTransact(code, data, reply, flags);
            synchronized (LOCK) {
                lastEvent = android.os.SystemClock.uptimeMillis();
                if (!seen) System.out.println(System.currentTimeMillis() / 1000 + " first event: " + name);
                seen = true;
                if (device) lastDevEvent = lastEvent;
                LOCK.notifyAll();
            }
            return true;
        }
    }

    /** 有声音开始或停止。按键音也会来，所以单独记：外放时只多看一眼，不进入密集查询；戴耳机时不理。 */
    private static final class PlayWake extends android.os.Binder {
        @Override
        protected boolean onTransact(int code, android.os.Parcel data, android.os.Parcel reply, int flags)
                throws android.os.RemoteException {
            if (code == INTERFACE_TRANSACTION || code == DUMP_TRANSACTION || code == PING_TRANSACTION)
                return super.onTransact(code, data, reply, flags);
            synchronized (LOCK) {
                playPing++;
                LOCK.notifyAll();
            }
            return true;
        }
    }

    /** 读一段系统服务状态；读不到返回空串。 */
    private static String dump(String service) {
        Process p = null;
        try {
            p = new ProcessBuilder("/system/bin/dumpsys", "-t", "3", service).redirectErrorStream(true).start();
            p.getOutputStream().close();
            java.io.ByteArrayOutputStream out = new java.io.ByteArrayOutputStream();
            byte[] buf = new byte[16384];
            java.io.InputStream in = p.getInputStream();
            for (int n; (n = in.read(buf)) > 0; ) out.write(buf, 0, n);
            p.waitFor();
            return out.toString("UTF-8");
        } catch (Throwable t) {
            System.out.println("dump failed: " + t);
            return "";
        } finally {
            if (p != null) p.destroy();
        }
    }

    private static volatile int playPing;
    private static int playSeen;

    private static Method activeM;
    private static boolean activeBroken;
    /** 媒体声音此刻有没有在放；查不到时当作在放（和旧版一样只看设备）。 */
    private static boolean musicActive() {
        if (activeBroken) return true;
        try {
            if (activeM == null) activeM = Class.forName("android.media.AudioSystem").getMethod("isStreamActive", int.class, int.class);
            return (Boolean) activeM.invoke(null, android.media.AudioManager.STREAM_MUSIC, 0);
        } catch (Throwable t) {
            Throwable e = t.getCause() != null ? t.getCause() : t;
            System.out.println("music state unavailable: " + e);
            activeBroken = true;
            return true;
        }
    }

    /** 等到有设备 / 开关事件（返回 true），或者有声音开始停止（只在 play 时理会）、或超时（返回 false）。 */
    private static boolean waitEvent(long ms, boolean play) throws InterruptedException {
        synchronized (LOCK) {
            long start = android.os.SystemClock.uptimeMillis(), end = start + ms;
            while (true) {
                if (lastEvent >= start) return true;
                if (play && playSeen != playPing) {
                    playSeen = playPing;
                    // 通知可能比声音真正开始早一点：稍等再看
                    LOCK.wait(120);
                    return lastEvent >= start;
                }
                long left = end - android.os.SystemClock.uptimeMillis();
                if (left <= 0) return false;
                LOCK.wait(left);
            }
        }
    }

    /** 用反射造一个系统回调接口的实现，asBinder 交给 Wake。 */
    private static Object callback(String iface, final IBinder binder) throws Exception {
        Class<?> cb = Class.forName(iface);
        return java.lang.reflect.Proxy.newProxyInstance(cb.getClassLoader(), new Class<?>[] {cb},
                (o, m, a) -> {
                    switch (m.getName()) {
                        case "asBinder": return binder;
                        case "hashCode": return System.identityHashCode(o);
                        case "equals": return o == a[0];
                        case "toString": return "SpeakerSpat.Wake";
                        default: return null;
                    }
                });
    }

    /** 注册系统通知；返回位：1 媒体输出设备变化，2 空间音频开关变化，4 有声音开始或停止。注册不上的就不用。 */
    private static int listen(Class<?> c, Object svc, Object media) {
        int got = 0;
        try {
            Object cb = callback("android.media.IDevicesForAttributesCallback", new Wake("devices", true));
            for (Method m : c.getMethods()) {
                if (m.getName().equals("addOnDevicesForAttributesChangedListener") && m.getParameterTypes().length == 2) {
                    m.invoke(svc, media, cb);
                    got |= 1;
                    break;
                }
            }
        } catch (Throwable t) {
            Throwable e = t.getCause() != null ? t.getCause() : t;
            System.out.println("device events unavailable: " + e);
        }
        // ColorOS 上上面那个注册得上却从不通知；再挂一个老接口：音频路由变化（系统媒体路由靠它知道蓝牙、有线耳机接上或断开）
        try {
            Object cb = callback("android.media.IAudioRoutesObserver", new Wake("routes", true));
            Method m = c.getMethod("startWatchingRoutes", Class.forName("android.media.IAudioRoutesObserver"));
            m.invoke(svc, cb);
            got |= 1;
            System.out.println("route events registered");
        } catch (Throwable t) {
            Throwable e = t.getCause() != null ? t.getCause() : t;
            System.out.println("route events unavailable: " + e);
        }
        try {
            Object cb = callback("android.media.ISpatializerCallback", new Wake("spatial", false));
            for (Method m : c.getMethods()) {
                if (m.getName().equals("registerSpatializerCallback") && m.getParameterTypes().length == 1) {
                    m.invoke(svc, cb);
                    got |= 2;
                    break;
                }
            }
        } catch (Throwable t) {
            Throwable e = t.getCause() != null ? t.getCause() : t;
            System.out.println("spatial events unavailable: " + e);
        }
        try {
            Object cb = callback("android.media.IPlaybackConfigDispatcher", new PlayWake());
            c.getMethod("registerPlaybackCallback", Class.forName("android.media.IPlaybackConfigDispatcher")).invoke(svc, cb);
            got |= 4;
        } catch (Throwable t) {
            Throwable e = t.getCause() != null ? t.getCause() : t;
            System.out.println("playback events unavailable: " + e);
        }
        return got;
    }

    /** 能做耳机空间音频的设备：有线耳机、蓝牙 A2DP / LE、USB 耳机、助听器。 */
    private static boolean isHeadphone(int t) {
        switch (t) {
            case 3: case 4:          // WIRED_HEADSET, WIRED_HEADPHONES
            case 8:                  // BLUETOOTH_A2DP（7 是通话通道，做不了空间音频，不算）
            case 11: case 12: case 22: // USB_DEVICE, USB_ACCESSORY, USB_HEADSET
            case 23:                 // HEARING_AID
            case 26: case 27: case 30: // BLE_HEADSET, BLE_SPEAKER, BLE_BROADCAST
                return true;
            default:
                return false;
        }
    }
}
