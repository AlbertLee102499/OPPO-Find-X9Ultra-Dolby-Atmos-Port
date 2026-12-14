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
    private static final int ROLE_OUTPUT = 2;           // AudioDeviceAttributes.ROLE_OUTPUT
    private static final int TYPE_BUILTIN_SPEAKER = 2;  // AudioDeviceInfo.TYPE_BUILTIN_SPEAKER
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
                watch(c, svc, args.length > 1 ? args[1] : "/data/adb/dolby_pjz110_fix/spatial-off-by-module");
                return;
            } else if (!"status".equals(cmd)) {
                System.out.println("ERR usage: off|on|status|all-off|all-on|watch [mark]");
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
     * 常驻：外放时关掉空间音频总开关，离开扬声器时放回去。
     * 只在“进入扬声器”时动手，并用标记文件记住“是模块关的”；离开扬声器时只恢复模块关掉的，
     * 戴耳机时用户自己在设置里开关空间音频，不去改。重启后标记还在，按当前设备补一次。
     */
    private static void watch(Class<?> c, Object svc, String markPath) throws Exception {
        java.io.File mark = new java.io.File(markPath);
        Method devices = null;
        for (Method m : c.getMethods()) {
            if (m.getName().equals("getDevicesForAttributes") && m.getParameterTypes().length == 1) devices = m;
        }
        if (devices == null) { System.out.println("ERR no getDevicesForAttributes"); System.exit(1); }
        Method isEn = c.getMethod("isSpatializerEnabled");
        Method setEn = c.getMethod("setSpatializerEnabled", boolean.class);
        Object media = new android.media.AudioAttributes.Builder()
                .setUsage(android.media.AudioAttributes.USAGE_MEDIA).build();
        int last = -1;   // 1 扬声器，0 其他
        int errors = 0, tick = 0, hp = 0;
        boolean manualSeen = false;
        boolean userWanted = (Boolean) isEn.invoke(svc) || mark.exists();
        String lastTypes = null;
        // 省电：能收到系统通知（媒体输出设备变了、空间音频开关变了）就平时睡着，有事件再醒；
        // 每次醒来后 BURST 毫秒内照旧每 150 毫秒看一次（判断逻辑不变），之后每 IDLE 毫秒兜底看一次。
        // 收不到通知时和原来一样一直每 150 毫秒看一次。
        int events = listen(c, svc, media);
        boolean idleOk = (events & 1) != 0;          // 设备变化收得到才敢睡
        boolean spatEvents = (events & 2) != 0;      // 空间音频开关变化也收得到：外放时不用频繁再查
        System.out.println("OK watching" + (idleOk ? " (events" + (spatEvents ? "" : ", no spatial events") + ")" : " (polling)"));
        long burstUntil = android.os.SystemClock.uptimeMillis() + BURST;
        // 亲眼见到一次“设备变了且通知确实来了”之前，最多睡 0.5 秒；发现设备变了却没收到通知，就退回一直轮询
        boolean devConfirmed = false;
        long pendingSince = 0;   // 看到设备变了、通知还没到：从这时起再等 GRACE 毫秒（通知是异步送达的，可能比我们自己查到还晚）
        while (true) {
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
            boolean fast = !idleOk || t0 < burstUntil;
            int now = -1;
            String types = "";
            try {
                List<?> list = (List<?>) devices.invoke(svc, media);
                if (list != null && !list.isEmpty()) {
                    // 只要有耳机类设备就算“不是扬声器”；一个都没有才算外放（第一个设备不一定是扬声器）
                    now = 1;
                    StringBuilder sb = new StringBuilder();
                    for (Object d : list) {
                        int type = (Integer) d.getClass().getMethod("getType").invoke(d);
                        sb.append(type).append(' ');
                        if (isHeadphone(type)) now = 0;
                    }
                    types = sb.toString().trim();
                }
                errors = 0;
            } catch (Throwable t) {
                if (errors++ < 5) {
                    Throwable e = t.getCause() != null ? t.getCause() : t;
                    System.out.println(System.currentTimeMillis() / 1000 + " query failed: " + e);
                }
            }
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
            if (now == 0) {
                if (last != 0 && MANUAL.exists()) MANUAL.delete();
                if (last != 0 && mark.exists()) {
                    setEn.invoke(svc, true);
                    mark.delete();
                    System.out.println(System.currentTimeMillis() / 1000 + " not speaker: spatial on");
                }
                // 戴耳机时用户在设置里开或关，以这时读到的为准
                // 刚切过来时系统还在处理（开关是异步的），稳定 2 秒后再读
                hp = last == 0 ? hp + 1 : 0;
                if (hp >= 14 || (hp >= 1 && !fast)) userWanted = (Boolean) isEn.invoke(svc);
                last = 0;
            } else if (now == 1) {
                // 断开蓝牙那一刻系统读回来的开关状态不可靠，所以只看戴耳机时用户想不想要；
                // 外放期间每 1.5 秒再看一次，被系统重新打开就再关
                // 用户在杜比 App 里外放时手动打开了空间音频：尊重它，不再自动关（换到耳机后作废）
                boolean manual = MANUAL.exists();
                if (manual && !manualSeen) System.out.println(System.currentTimeMillis() / 1000 + " speaker: manual on, leave it");
                manualSeen = manual;
                // 刚到扬声器：戴耳机时开着（或之前是模块关的）就直接关，不看此刻读回来的值（断开那一刻不可靠）；
                // 另外只要此刻空间音频实际开着也关（睡眠省电后不再每 150 毫秒重读耳机上的开关，以防漏关）。
                // 快速期间每 10 次（1.5 秒）再查一次；睡眠期间每次醒来都查
                if (!manual && (last != 1 || !fast || ++tick % 10 == 0)) {
                    boolean en = (Boolean) isEn.invoke(svc);
                    boolean force = last != 1 && (userWanted || mark.exists());
                    if (force || en) {
                        mark.getParentFile().mkdirs();
                        mark.createNewFile();
                        setEn.invoke(svc, false);
                        System.out.println(System.currentTimeMillis() / 1000 + " speaker: spatial off" + (last == 1 ? " (again)" : ""));
                    }
                }
                last = 1;
            }
            if (fast) {
                Thread.sleep(150);
            } else {
                // 外放且要关空间音频、却收不到空间音频开关的通知：每 1.5 秒查一次（和原来一样），否则睡到兜底时间
                long idle = (last == 1 && !spatEvents) ? 1500 : devConfirmed ? IDLE : 500;
                // 处理期间已经来过事件就不睡（否则会多等一整个兜底时间）
                if (lastEvent > t0 || waitEvent(idle)) {
                    burstUntil = android.os.SystemClock.uptimeMillis() + BURST;
                    tick = -1;   // 醒来第一轮就查空间音频开关（外放时被系统重新打开的情况）
                }
            }
            if (lastEvent > t0) {
                if (lastEvent + BURST > burstUntil) tick = -1;
                burstUntil = Math.max(burstUntil, lastEvent + BURST);
            }
        }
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

    /** 等到有事件或超时；返回是否有事件。 */
    private static boolean waitEvent(long ms) throws InterruptedException {
        synchronized (LOCK) {
            long start = android.os.SystemClock.uptimeMillis();
            if (lastEvent >= start) return true;
            LOCK.wait(ms);
            return lastEvent >= start;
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

    /** 注册系统通知；返回位：1 媒体输出设备变化，2 空间音频开关变化。注册不上的就不用。 */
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
        return got;
    }

    /**
     * 让音频策略重新给媒体声音选一次输出：把媒体的强制路由临时改成“不走蓝牙”再改回原值。
     * 外放时这两个值选出的设备一样，只是借这次调用让系统重新检查输出，把还挂在空间音频输出上的声音挪走。
     */
    private static void reroute() {
        try {
            Class<?> as = Class.forName("android.media.AudioSystem");
            Method get = as.getMethod("getForceUse", int.class);
            Method set = as.getMethod("setForceUse", int.class, int.class);
            final int FOR_MEDIA = 1, FORCE_NO_BT_A2DP = 10;
            int was = (Integer) get.invoke(null, FOR_MEDIA);
            Thread.sleep(100);
            set.invoke(null, FOR_MEDIA, was == FORCE_NO_BT_A2DP ? 0 : FORCE_NO_BT_A2DP);
            Thread.sleep(50);
            set.invoke(null, FOR_MEDIA, was);
            System.out.println(System.currentTimeMillis() / 1000 + " reroute (force use " + was + ")");
        } catch (Throwable t) {
            Throwable e = t.getCause() != null ? t.getCause() : t;
            System.out.println("reroute failed: " + e);
        }
    }

    /** 能做耳机空间音频的设备：有线耳机、蓝牙 A2DP / LE、USB 耳机、助听器。 */
    private static boolean isHeadphone(int t) {
        switch (t) {
            case 3: case 4:          // WIRED_HEADSET, WIRED_HEADPHONES
            case 7: case 8:          // BLUETOOTH_SCO, BLUETOOTH_A2DP
            case 11: case 12: case 22: // USB_DEVICE, USB_ACCESSORY, USB_HEADSET
            case 23:                 // HEARING_AID
            case 26: case 27: case 30: // BLE_HEADSET, BLE_SPEAKER, BLE_BROADCAST
                return true;
            default:
                return false;
        }
    }
}
