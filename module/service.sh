#!/system/bin/sh
# 开机后检查是否稳定；不常驻，不重启任何系统服务。分两步：
#   一进桌面就看：开机到现在音频服务、解码服务都没重启过，就先报“已生效”，并跑游戏杜比自检；
#   再观察 80 秒：没有服务重启才算稳定，清零开机计数、装 App；有问题就下次开机停用。
M=${0%/*}
. "$M/common.sh"
R="$M/.runtime"
mkdir -p "$R"
exec > "$R/service.log" 2>&1
# ColorOS 音乐增强：检查交付结果、写状态（post-mount 没跑时它自己补一次）；不等它
enhance_on && { /system/bin/sh "$EN/service.sh" >/dev/null 2>&1 & }
rm -f "$R/atmoscheck.log"   # 上次开机的结果，留着会被当成这次的
P=$(preinit_dir) || { echo 'NO_PREINIT'; exit 0; }

# ---- 临时 root：开机完成后自动补应用 ------------------------------------------------
# 临时 root 是开机之后才把 KernelSU 装上的：init 早就过了 early-init，本模块的启动配置（initrc）
# 没被加载——早期检查、杜比服务、各种“服务重启时补一下”的触发都不存在，post-fs-data 也是开机后才跑。
# 判断依据：init 根本不认识早期检查这个服务。这时等开机完成，按 tmproot.sh 把能做的都补上，不用手动执行。
# （正常开机 init 认识它，哪怕它判断“本次不启用”也会留下 stopped 状态，不会走到这里。）
late_watch() {
    # 没有 init 配置，系统播放器 / 音频 HAL 重启后没人补，这里每 20 秒看一眼进程号，变了就补
    local media hal m h
    media=$(getprop init.svc_debug_pid.media); hal=$(getprop init.svc_debug_pid.vendor.audio-hal-aidl)
    while [ ! -e "$M/disable" ] && [ ! -e "$M/remove" ] && is_active; do
        sleep 20
        h=$(getprop init.svc_debug_pid.vendor.audio-hal-aidl); m=$(getprop init.svc_debug_pid.media)
        if [ -n "$h" ] && [ "$h" != "$hal" ]; then
            hal=$h; sleep 3; echo "$(date +%T) 音频 HAL 重启过，重设空间音频"; /system/bin/sh "$M/spat.sh" >/dev/null 2>&1
        fi
        if [ -n "$m" ] && [ "$m" != "$media" ]; then
            media=$m; sleep 3; echo "$(date +%T) 系统播放器重启过，重打补丁"; /system/bin/sh "$M/player.sh" >/dev/null 2>&1
        fi
    done
}
# 软重启不会结束上一轮留下的常驻脚本：不先停掉，音频信息的端口被占着，新的起不来，看守的也越攒越多
late_stop_old() {
    local p c
    # 杜比的三个服务连同守着它们的脚本一起停，补应用时会重新拉起（旧版的守护脚本会让起不来的服务一直崩溃下去）
    for c in "$M/audioinfo.sh" "$M/audioinfo" "$M/spat.sh" "$M/spkwatch.sh" org.lunaris.dolby.info.SpeakerSpat \
        /system_ext/bin/hw/vendor.dolby.dms.service "$DMS_BIN" /system_ext/bin/hw/dolbycodecservice; do
        stop_pids $(proc_of "$c")
    done
    p=$(cat "$R/late-watch.pid" 2>/dev/null)
    case "$p" in ''|*[!0-9]*|$$) return ;; esac
    c=
    { c=$(tr '\0' ' ' < "/proc/$p/cmdline"); } 2>/dev/null
    case "$c" in *"$M/service.sh"*) stop_pids "$p" ;; esac
}
if is_late && [ ! -e "$M/disable" ] && [ ! -e "$M/remove" ]; then
    late_stop_old
    n=0
    while [ "$(getprop sys.boot_completed)" != 1 ] && [ "$n" -lt 150 ]; do n=$((n+1)); sleep 2; done
    [ "$(getprop sys.boot_completed)" = 1 ] || { echo 'LATE BOOT_NOT_COMPLETED'; exit 0; }
    # 让开机后的东西先稳一稳再动音频
    sleep 8
    echo 'LATE 临时 root：开机完成后补应用'
    # init 不认识模块的服务，直接拉起；放在补应用之前，补应用失败时“音乐”页也还能用
    nohup /system/bin/sh "$M/audioinfo.sh" >/dev/null 2>&1 &
    set_status '临时 root：正在补应用'
    /system/bin/sh "$M/tmproot.sh" apply > "$R/tmproot.log" 2>&1
    err=$(grep '^\[x\]' "$R/tmproot.log" | tail -n 1)
    if [ -n "$err" ] || ! is_active; then
        set_status "未生效（临时 root 补应用失败）：${err#\[x\] }"
        note "临时 root 补应用失败：${err#\[x\] }（详情 $R/tmproot.log）"
        echo "LATE FAIL $err"
        /system/bin/sh "$M/oplus-center.sh" restore
        exit 0
    fi
    set_status '已启用（临时 root：开机完成后自动补应用；游戏杜比全景声在这种模式下不生效）'
    echo 'LATE OK'
    if [ "$(conf FREEZE_OPLUS)" = 1 ]; then /system/bin/sh "$M/oplus-center.sh" disable
    else /system/bin/sh "$M/oplus-center.sh" restore; fi
    late_watch >> "$R/late-watch.log" 2>&1 &
    echo $! > "$R/late-watch.pid"
    # 系统可能在换好之前就读过旧名单：让它再读一遍
    /system/bin/sh "$M/enhance_reapply.sh" reload
    exit 0
fi
# AC4 多声道开关（解码器补丁读这个属性，每解一帧都看，什么时候设都生效）；属性重启就清，所以每次开机设一次。
# 不放在 post-fs-data.sh：那时 init 在等脚本，setprop 可能卡住开机。
if is_active && [ "$(conf AC4_MC)" != 0 ] && [ "$(conf FIX_SPAT)" != 0 ]; then
    setprop debug.mio.dolby.ac4mc 12 && echo 'AC4_MC 12'
    # 没有对象的 AC4（IMS）默认原样双声道（0）；设为 1 时交 12 声道给空间音频（每首第一帧看一次）
    if [ "$(conf AC4_IMS)" = 1 ]; then setprop debug.mio.dolby.ac4ims 1 && echo 'AC4_IMS 1'; else setprop debug.mio.dolby.ac4ims 0; fi
    # 没有对象的 AC4（IMS）调音档位（默认 2；仅 IMS 生效，播放中每 12 帧重读一次）
    t=$(conf_tune AC4_TUNE)
    [ -n "$t" ] || t=2
    setprop debug.mio.dolby.ac4tune "$t" && echo "AC4_TUNE $t"
fi
if is_active; then dsee_apply; fi
# 空间音频的头部模型和声场（NoMount 路径规则或 bind 挂载，重启就清，所以每次开机设一次；耳机连上前设好就行）
if is_active; then
    /system/bin/sh "$M/hrir.sh" | tail -n 1
    /system/bin/sh "$M/spatstyle.sh" | tail -n 1
fi
n=0
while [ "$(getprop sys.boot_completed)" != 1 ] && [ "$n" -lt 240 ]; do n=$((n+1)); sleep 1; done
[ "$(getprop sys.boot_completed)" = 1 ] || { echo 'BOOT_NOT_COMPLETED'; note '开机没有完成'; exit 0; }
# 后台小程序现在就启动，只服务“音乐”页；音频信息等杜比确认稳定后再放开（见 audioinfo.sh）
[ -e "$M/disable" ] || [ -e "$M/remove" ] || setprop ctl.start mio-dolby-info
# 双声道空间音频只给耳机：系统开机才读一次那个开关，没法随设备切；OPLUS 判断扬声器能不能用空间音频
# 也不看系统的设备列表。所以开着 STEREO_SPAT 时常驻一个小程序：外放时关掉空间音频总开关，换到耳机时放回去。
# 1.3.1-pma120.10 把扬声器从设备列表里拿掉过（没用），先放回去
if [ -e "$SPK_MARK" ]; then
    sleep 5
    r=$(spk on); echo "SPEAKER_LIST on: $r"
    [ "$r" != on ] || rm -f "$SPK_MARK"
fi
# 没开 STEREO_SPAT、但在 App 里把外放的空间音频关掉过的，也要它（见 common.sh 的 spk_mode）
if is_active && [ -n "$(spk_mode)" ]; then
    setprop ctl.start mio-dolby-spkwatch && echo "SPKWATCH start $(spk_mode)"
elif [ -e "$SPAT_MARK" ]; then
    sleep 5
    echo "SPATIAL all-on: $(spk all-on)"
    rm -f "$SPAT_MARK"
fi
if ! is_active; then
    why=$(cat "$P/skip" 2>/dev/null)
    # 元模块关过一次，开机保护就锁上了；现在元模块已经好了，就自己解开。最早那步看不到 /data，只能在这里做，下次开机才生效
    case "$(cat "$P/blocked" 2>/dev/null)" in
        'NoMount 已停用'|'NoMount 的保护已触发'|'没有安装元模块'|'元模块目录不存在'|'元模块已停用')
            if [ -z "$(mount_problem)" ]; then
                why="上次开机时$(cat "$P/blocked")，现在已恢复；再重启一次手机就生效"
                rm -f "$P/blocked" "$P/boot_try" "$P/rebooted"
                echo "$why" > "$P/skip"; sync
                echo "UNBLOCK $why"
            fi ;;
    esac
    # 早期检查是写在模块 initrc 里、由 init 在 early-init 运行的；init 连这个服务都不认识，说明启动配置根本没被加载
    if [ -z "$why" ] && [ -z "$(getprop init.svc.mio-dolby-early)" ]; then
        why='KernelSU 没有加载模块的启动配置（initrc），早期检查没机会运行；请升级到支持模块 initrc 的 KernelSU / SukiSU'
    fi
    set_status "未生效：${why:-没有运行早期检查}"
    echo "INACTIVE $why"
    note "本次开机没有生效：${why:-没有运行早期检查}"
    # 杜比没生效时，别让手机两头都没有音效
    /system/bin/sh "$M/oplus-center.sh" restore
    exit 0
fi
set -- $(cat "$P/boot_try" 2>/dev/null)
echo "completed ${2:-1}" > "$P/boot_try.tmp" && mv -f "$P/boot_try.tmp" "$P/boot_try" && sync
set_status '已开机，正在检查稳定性'

tab=$(printf '\t')
sha() { set -- $(sha256sum "$1" 2>/dev/null); echo "$1"; }
pid_of() { getprop "init.svc_debug_pid.$1"; }
# 进程启动时间比首次启动晚 2 秒以上，说明中途重启过
restarted() {
    [ -z "$soft" ] || return 1
    local pid ticks first
    pid=$(pid_of "$1")
    first=$(getprop "ro.boottime.$1")
    [ -n "$pid" ] && [ -r "/proc/$pid/stat" ] || return 0
    case "$first" in ''|*[!0-9]*) return 1 ;; esac
    ticks=$(sed 's/.*) //' "/proc/$pid/stat" | cut -d' ' -f20)
    # 手机 shell 只有 32 位整数，所以去掉末 7 位来换算，不做除法
    first=${first%???????}
    [ $((ticks - first)) -gt 200 ]
}
audio_restarted() {
    for s in vendor.audio-hal-aidl audioserver; do
        if restarted "$s"; then bad="音频服务异常或重启过：$s"; return 0; fi
    done
    return 1
}
audio_pids() { echo "$(pid_of vendor.audio-hal-aidl) $(pid_of audioserver)"; }
codec_running() { [ "$(getprop init.svc.mio-dolby-codec)" = running ]; }
vintf_kept() {
    while IFS="$tab" read -r source target stock ours label; do
        [ "$(sha "$target")" = "$ours" ] || { bad="系统清单没有保持替换：$target"; return 1; }
    done < "$P/vintf.tsv"
}
# 游戏杜比全景声自检：不开游戏，按游戏的参数放一小段静音 5.1.2，看链路通不通（见 atmoscheck.sh）
game_check() { [ "$(conf_tune ATMOS_GAME)" = 0 ] || /system/bin/sh "$M/atmoscheck.sh"; }
# 软重启（见 post-fs-data.sh）：音频服务的启动时间当然比第一次开机晚，不能算“重启过”，更不能因此下次停用
soft=
if [ -e "$R/soft" ]; then
    soft=1; echo SOFT_REBOOT
    if [ -e "$R/vintf.fixed" ]; then
        # 清单刚换回来，之前起来的服务没登记上，按开机的次序再起一遍
        for s in mio-dolby-hidl mio-dolby-dms mio-dolby-codec vendor.audio-hal-aidl; do setprop ctl.restart "$s"; done
        sleep 5
    fi
fi
bad=
# 服务在开机动画时就已启动，到这里都跑了十几秒；一次都没重启过，就不用再等
if ! audio_restarted && codec_running && ! restarted mio-dolby-codec && vintf_kept; then
    echo 'READY'
    set_status '已生效，正在观察稳定性'
    game_check
fi
# 自检自己弄重启的音频服务不算在稳定检查里（自检结果会写明），所以从这里开始比
pids=$(audio_pids)
if [ -z "$bad" ]; then
    sleep 60
    codec_running || bad='杜比解码服务没有运行'
    first_pid=$(pid_of mio-dolby-codec)
fi
if [ -z "$bad" ]; then
    sleep 20
    [ "$(pid_of mio-dolby-codec)" = "$first_pid" ] || bad='杜比解码服务反复重启'
fi
if [ -z "$bad" ] && [ "$(audio_pids)" != "$pids" ]; then bad='音频服务重启过'; fi
[ -n "$bad" ] || vintf_kept
# 补存漏掉的崩溃记录，并确认解码日志在记（已在运行就没有作用）
setprop ctl.start mio-dolby-crash
setprop ctl.start mio-dolby-log
setprop ctl.start mio-dolby-spat
if [ -n "$bad" ]; then
    echo "$bad" > "$P/blocked"
    sync
    set_status "不稳定，下次开机停用：$bad"
    echo "UNSTABLE $bad"
    note "开机检查没通过：$bad"
    exit 0
fi
rm -f "$P/boot_try" "$P/rebooted"
sync
set_status '已生效'
echo 'STABLE'
[ ! -e "$M/disable" ] && [ ! -e "$M/remove" ] && [ ! -e "$M/update" ] || exit 0
# 放开后台小程序的其余功能；它万一没在跑就再拉一次
[ "$(conf AUDIO_INFO)" = 0 ] || : > "$R/info-full"
setprop ctl.start mio-dolby-info
if [ "$(conf FREEZE_OPLUS)" = 1 ]; then
    /system/bin/sh "$M/oplus-center.sh" disable
else
    /system/bin/sh "$M/oplus-center.sh" restore
fi
# 前面没跑（解码服务重启过一次），或那时系统忙没通过的，现在再跑一次；会弄重启音频服务的不再试
case "$(head -n 1 "$R/atmoscheck.log" 2>/dev/null)" in
    通过*|跳过*|*音频服务重启了) ;;
    *) game_check ;;
esac

# 杜比 App 只在确认稳定后安装；原来不在 /data/app 才记为由本模块安装
pkg_path() { "$BB" timeout -s TERM -k 1 5 pm path --user 0 "$1" </dev/null 2>/dev/null | sed -n 's/^package://p' | head -n 1; }
MARK="$R/app-installed-by-module"
before=$(pkg_path "$DOLBY_APP")
if [ -z "$before" ] && [ -z "$(pkg_path android)" ]; then
    echo 'APP_SKIP 包管理没有响应，下次开机再试'
    exit 0
fi
case "$before" in /data/app/*) ;; *) echo "$DOLBY_APP" > "$MARK" ;; esac
/system/bin/sh "$M/install-app.sh" ||
    case "$(pkg_path "$DOLBY_APP")" in ''|/data/app/*) ;; *) rm -f "$MARK" ;; esac
app_compile
exit 0
