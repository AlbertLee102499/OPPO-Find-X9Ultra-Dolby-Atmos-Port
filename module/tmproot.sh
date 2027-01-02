#!/system/bin/sh
# 临时 root（例如 uhidroot，CVE-2026-99491）下的「免重启应用」。
#
# 正常开机时，模块靠 early-init / post-fs-data 两个阶段，在 audioserver、音频 HAL、
# zygote、系统播放器这些进程启动之前就把文件换好。临时 root 发生在开机之后，这两个
# 阶段已经过去，相关进程早就加载了原版文件，所以这里要做两件事：
#   1. 手动把替换补上（NoMount 规则 + 系统播放器的进程内存补丁）；
#   2. 重启音频链路，让 audioserver / 音频 HAL / 杜比解码服务重新加载换好的文件。
# 这些都随重启消失，每次临时 root 之后都要再跑一遍本脚本。
#
# 只适用于本模块已支持的机型（和正常安装一样，build.conf 对不上就拒绝）。
# 替换文件有两条路：
#   - 有 NoMount 驱动（临时 root 把 kernelsu.ko 也装上时）：用 nm 规则，命名空间处理最干净；
#   - 只有一个能 mount 的 root shell（没装 NoMount）：退回普通 bind 挂载，挂进 init(PID 1)
#     的挂载命名空间，之后重启 audioserver 才看得见。本脚本自动探测用哪条。
#
# 用法（以临时 root 的 root 身份运行，例如 su -c 'sh 本脚本'）：
#   sh tmproot.sh            只检查并打印会做什么，不改动系统（默认）
#   sh tmproot.sh apply      实际应用；不含游戏杜比全景声，不整机重启
#   sh tmproot.sh apply game 连同游戏杜比全景声（要重启 zygote，等于界面软重启）
# 想强制某条替换路径（一般不用，自动探测即可）：加第三个参数 nm 或 bind。
M=${0%/*}
[ -f "$M/common.sh" ] || M=/data/adb/modules/dolby_pjz110_fix
. "$M/common.sh" || { echo '找不到模块，请确认本脚本在模块目录里运行'; exit 1; }
R="$M/.runtime"; mkdir -p "$R"
NM="$NM_DIR/bin/nm"
tab=$(printf '\t')
MODE=${1:-check}            # check | apply
GAME=${2:-}                 # game：连游戏杜比全景声一起
FORCE=${3:-}                # nm | bind：强制替换路径（留空=自动探测）
LABEL=u:object_r:system_lib_file:s0
sha() { set -- $(sha256sum "$1" 2>/dev/null); echo "$1"; }

say() { echo "$*"; }
warn() { echo "[!] $*"; }
step() { echo; echo "== $*"; }
die()  { echo "[x] $*"; exit 1; }
# check 模式只说会做什么，不动手；apply 模式真正执行
do_it() { [ "$MODE" = apply ]; }

# ---- 替换后端：nm 规则 或 普通 bind 挂载 -------------------------------------
# BACKEND：nm=用 NoMount 规则；bind=普通 mount -o bind。NSENTER：进 init 命名空间的命令（可能为空）。
BACKEND=; NSENTER=
pick_nsenter() {
    # bind 挂载要落在 init(PID 1) 的挂载命名空间里，audioserver 重启后才继承得到。
    # 优先系统 toybox 的 nsenter，其次 busybox；都没有就只能在当前命名空间里挂（部分临时 root 本就在 init 命名空间）。
    local c
    for c in nsenter "$BB nsenter"; do
        $c -t 1 -m -- true >/dev/null 2>&1 && { NSENTER=$c; return 0; }
    done
    return 1
}
detect_backend() {
    if [ "$FORCE" = nm ] || { [ -z "$FORCE" ] && "$NM" version >/dev/null 2>&1; }; then
        BACKEND=nm; return
    fi
    BACKEND=bind; pick_nsenter || true
    export DOLBY_BIND=1   # hrir.sh、atmosgame.sh、音乐增强跟着用挂载的方式
}
# 把一个文件替换到目标位置：sub 目标 源文件
sub() {
    case "$BACKEND" in
        nm)   timeout 3 "$NM" rule add "$1" "$2" >/dev/null 2>&1 ;;
        bind) if [ -n "$NSENTER" ]; then $NSENTER -t 1 -m -- mount -o bind "$2" "$1"
              else mount -o bind "$2" "$1"; fi ;;
        *)    return 1 ;;
    esac
}

say "模块：$(sed -n 's/^name=//p' "$M/module.prop" | head -n 1)  $(sed -n 's/^version=//p' "$M/module.prop" | head -n 1)"
case "$MODE" in
    check) say '模式：只检查（不改动系统）。要真正应用，加参数 apply' ;;
    apply) say "模式：应用${GAME:+（含游戏杜比全景声，会重启 zygote）}" ;;
    *) die "不认识的参数：$MODE（用 check 或 apply）" ;;
esac

# ---- 环境检查 ----------------------------------------------------------------
step '环境检查'
[ "$(id -u)" = 0 ] || die '不是 root。请在临时 root 拿到后，以 root 身份运行本脚本'
say "[*] id=$(id -u) selinux=$(getenforce 2>/dev/null)"

if grep -q '^kernelsu ' /proc/modules 2>/dev/null; then
    say '[*] KernelSU 已加载（临时或正式都可）'
else
    warn 'KernelSU 没加载：临时 root 可能还没把 kernelsu.ko 装上，NoMount 驱动可能不响应'
fi

detect_backend
if [ "$BACKEND" = nm ]; then
    problem=$(mount_problem)
    [ -z "$problem" ] || die "元模块不可用：$problem（如只有能挂载的临时 root、没装 NoMount，可加参数 bind 强制用普通挂载）"
    say "[*] 替换方式：NoMount 规则（元模块：$(meta_name)，驱动正常）"
else
    # 普通 bind 挂载：只要能 mount 就行，不需要 NoMount
    say '[*] 替换方式：普通 bind 挂载（未用 NoMount）'
    if [ -n "$NSENTER" ]; then
        say "[*] 挂载命名空间：进入 init(PID 1)（$NSENTER）"
    else
        warn '找不到可用的 nsenter：只能在当前命名空间挂载。若重启音频链路后仍无效果，'
        warn '说明当前 shell 不在 init 命名空间，需要带 nsenter 的临时 root，或改用 NoMount。'
    fi
    # 实挂之前先确认这条路走得通：bind 一个临时文件到自身，成功再撤掉
    if do_it; then
        t="$R/.binttest"; : > "$t"
        if sub "$t" "$t" 2>/dev/null; then
            { [ -n "$NSENTER" ] && $NSENTER -t 1 -m -- umount "$t"; } 2>/dev/null; umount "$t" 2>/dev/null
            say '[*] bind 挂载自检：通过'
        else
            die 'bind 挂载不可用（临时 root 可能没有挂载权限，或 SELinux 拦截）。换带 NoMount 的方案再试'
        fi
        rm -f "$t"
    fi
fi

# preinit 目录：安装时 customize.sh 把 early/、files.tsv、build.conf 都复制到这里，
# is_active 的标记也放这儿。临时 root 下若还没建，兜底建一个。
P=$(preinit_dir) || P=$(pick_preinit_dir)
if [ ! -d "$P" ] && do_it; then mkdir -p "$P" 2>/dev/null && echo "$P" > "$M/preinit-path"; fi
say "[*] preinit 目录：$P"

# build.conf：和 early.sh 一样，机型 / 安卓版本 / 指纹对不上就拒绝（补丁是照这台手机的系统库逐个做的）
B="$P/build.conf"; [ -r "$B" ] || B="$M/early/build.conf"
[ -r "$B" ] || die "缺少 build.conf，请在本机用 KSU 管理器正常安装一次模块（会生成记录）"
. "$B"
[ "$(getprop ro.product.model)" = "$WANT_MODEL" ] || die "机型不符：本机 $(getprop ro.product.model)，模块适配 $WANT_MODEL"
[ "$(getprop ro.build.version.sdk)" = "$WANT_SDK" ] || die '安卓版本不符'
[ "$(getprop ro.build.fingerprint)" = "$WANT_FINGERPRINT" ] || die '系统指纹不符（系统更新过？请重装模块）'
say "[*] 机型 / 系统：匹配（$WANT_MODEL, SDK $WANT_SDK）"

# ---- 1. 系统清单（vintf）：用 nm 规则替换（正常是 early-init 的 bind 挂载）-----
step '1. 系统清单（杜比 AIDL 服务声明）'
if [ -r "$P/vintf.tsv" ]; then VT="$P/vintf.tsv"; SRCDIR="$P"; else VT="$M/early/vintf.tsv"; SRCDIR="$M/early"; fi
while IFS="$tab" read -r source target stock ours label; do
    [ -n "$target" ] || continue
    cur=$(sha "$target")
    if [ "$cur" = "$ours" ]; then say "  已是替换版：${target##*/}"; continue; fi
    if [ "$cur" != "$stock" ]; then warn "原始清单和记录不同，跳过：$target"; continue; fi
    [ "$(sha "$SRCDIR/$source")" = "$ours" ] || { warn "模块清单损坏，跳过：$source"; continue; }
    if do_it; then
        chown 0:0 "$SRCDIR/$source"; chmod 644 "$SRCDIR/$source"; chcon "$label" "$SRCDIR/$source" 2>/dev/null
        sub "$target" "$SRCDIR/$source"
        [ "$(sha "$target")" = "$ours" ] && say "  已替换：${target##*/}" || warn "替换没生效：$target"
    else
        say "  会替换：${target##*/}"
    fi
done < "$VT"

# ---- 2. 主替换文件（音效配置、杜比音效库、soundfx 等）：nm 规则 -------------------
step '2. 音效文件（配置 / 杜比音效库 / soundfx）'
good=0; miss=0; done_n=0; nonexist=0
do_it && /system/bin/sh "$M/stereospat.sh" sync >/dev/null 2>&1
# 普通挂载不能新增文件：先让 fill.sh 把缺的用 overlayfs 叠上去
if do_it && [ "$BACKEND" = bind ]; then gx_place; /system/bin/sh "$M/fill.sh" 2>&1 | tail -n 3 | sed 's/^/  /'; fi
while IFS="$tab" read -r source target size label; do
    [ -n "$target" ] || continue
    [ -e "$M/$source" ] || { warn "模块缺文件：$source"; miss=$((miss+1)); continue; }
    if cmp -s "$M/$source" "$target"; then good=$((good+1)); continue; fi
    if do_it; then
        if [ ! -e "$target" ] && [ "$BACKEND" = bind ]; then
            # 普通挂载只能盖住已有的文件，没法在只读的系统分区里新增；新增的要靠元模块加载
            miss=$((miss+1)); nonexist=$((nonexist+1)); continue
        fi
        [ -n "$label" ] && chcon "$label" "$M/$source" 2>/dev/null
        sub "$target" "$M/$source"
        if cmp -s "$M/$source" "$target"; then done_n=$((done_n+1)); else warn "没换上：$target"; miss=$((miss+1)); fi
    else
        done_n=$((done_n+1))
    fi
done < "$M/files.tsv"
if do_it; then say "  已在位 $good，新替换 $done_n，失败/缺失 $miss"
else say "  已在位 $good，待替换 $done_n，缺失 $miss"; fi
[ "$nonexist" = 0 ] || warn "有 $nonexist 个是系统里原本没有的新文件，叠加目录也没成功，要靠元模块（$(meta_name)）加载"
# 杜比解码服务都不在，后面的都白做：如实报错
if do_it && ! cmp -s "$M/system/system_ext/bin/hw/dolbycodecservice" /system_ext/bin/hw/dolbycodecservice; then
    die "杜比的文件没有加载上（元模块 $(meta_name) 这次没加载本模块的文件）。请确认元模块正常、本模块没被排除，再重启试试"
fi

# ---- 标记本次“已启用”，让模块其余脚本（player/hrir/spat）正常运行 --------------
if do_it; then
    tabf=$(printf '\t'); bad=0
    while IFS="$tabf" read -r source target size label; do
        chcon "$label" "$M/$source" 2>/dev/null || bad=$((bad+1))
    done < "$M/files.tsv"
    rm -f "$M/skip_mount"
    boot_id > "$P/bound" 2>/dev/null && say "[*] 已标记本次启用（is_active）"
    [ "$(conf STEREO_SPAT)" != 0 ] && grep -q '/libOplusSpatializerAidl\.so	' "$M/files.tsv" && {
        rp=/data/adb/ksu/bin/resetprop
        [ -x "$rp" ] && "$rp" -n ro.audio.stereo_spatialization_enabled true 2>/dev/null \
            || /data/adb/ksud resetprop -n ro.audio.stereo_spatialization_enabled true 2>/dev/null
    }
fi

# ---- 模块自己的服务：init 认得就交给 init；不认得（临时 root 没加载 initrc）就直接起 -----
# 常驻服务（杜比三个守护进程、外放保护、音频信息）用一个小循环包着，挂了 3 秒后自己再起；
# 一次性脚本（spat）直接跑一遍。已经在跑的不重复起。
svc_known() { [ -n "$(getprop "init.svc.$1")" ]; }
svc_running_direct() { # 有进程的命令行里有这条命令的最后一个参数（程序或脚本的完整路径）
    local want
    for want; do :; done
    [ -n "$(proc_of "$want")" ]
}
svc_start() { # 服务名 是否常驻(keep/once) 命令...
    local name=$1 mode=$2; shift 2
    if svc_known "$name"; then setprop ctl.start "$name" 2>/dev/null; return; fi
    svc_running_direct "$@" && return
    if [ "$mode" = keep ]; then
        # 起不来的不能无休止地重试（费电，系统还会不停报崩溃）：连续 5 次不到 10 秒就退出，就停下并记下来
        rm -f "$R/svc.$name"
        nohup /system/bin/sh -c 'f=$1; shift; n=0
            while :; do
                t=$(date +%s); "$@"; rc=$?
                if [ $(($(date +%s) - t)) -lt 10 ]; then n=$((n+1)); else n=0; fi
                echo "$(date +%T) 退出，返回 $rc" >> "$f.log"
                if [ "$n" -ge 5 ]; then echo "$rc" > "$f"; exit; fi
                sleep 3
            done' "$name" "$R/svc.$name" "$@" >/dev/null 2>&1 &
    else
        nohup "$@" >/dev/null 2>&1 &
    fi
    say "  $name：init 不认得这个服务，已直接启动"
}
# 杜比音效库要在 hwservicemanager 里查到杜比服务才工作，查的时候要对照清单；清单它只在启动后读一次。
# 它比换清单更早起来的话（临时 root 常见），服务登记得上，音效库却查不到。所以让它重新起一次。
# 用 stop 再 start：直接 restart 会触发系统写好的连带动作，把界面和其他服务也一起重启。
hwsm_refresh() {
    local pid others n=0
    pid=$(getprop init.svc_debug_pid.hwservicemanager)
    if [ "$(getprop init.svc.hwservicemanager)" = running ]; then
        [ "$(cat "$R/hwsm" 2>/dev/null)" != "$(boot_id) $pid" ] || return 0
        # 还有别的服务登记在它那里的话不能动：它重启后那些服务不会自己重新登记
        others=$(timeout 8 lshal list --types=binderized -i 2>/dev/null | grep -oE '[a-z][A-Za-z0-9_.]*@[0-9.]+::I[A-Za-z0-9]+/[^ ]+' | grep -vE '^(android\.hidl\.|vendor\.dolby\.)' | sort -u | tr '\n' ' ')
        if [ -n "$others" ]; then warn "hwservicemanager 用的是旧清单，但还有别的服务在用它，没有重启：$others"; return 1; fi
        setprop ctl.stop hwservicemanager 2>/dev/null
        while [ "$(getprop init.svc.hwservicemanager)" = running ] && [ "$n" -lt 20 ]; do sleep 0.3; n=$((n+1)); done
        setprop hwservicemanager.ready false 2>/dev/null
    fi
    setprop ctl.start hwservicemanager 2>/dev/null; n=0
    while [ "$(getprop hwservicemanager.ready)" != true ] && [ "$n" -lt 20 ]; do sleep 0.3; n=$((n+1)); done
    echo "$(boot_id) $(getprop init.svc_debug_pid.hwservicemanager)" > "$R/hwsm"
    say "  hwservicemanager：$(getprop init.svc.hwservicemanager)，已按新清单启动"
}
start_daemons() {
    local had why
    # 还在跑的音效服务先停掉，连同守着它的脚本：它要是那时没打开数据库，就再也不收设置了，得换新的
    svc_known mio-dolby-hidl || stop_pids $(proc_of "$DMS_BIN")
    if [ -d "$DMS_DATA" ]; then had='已有'; else had='原来没有，刚建好'; fi
    if why=$(prepare_data); then say "  杜比存设置的目录：$had"; else warn "  杜比存设置的目录没准备好，均衡器和音效可能不起作用。$why"; fi
    # 杜比的 HIDL 服务要注册到 hwservicemanager；这台机器原厂没 HIDL 服务时它不常驻，先拉起来
    if svc_known mio-dolby-hidl; then
        [ "$(getprop init.svc.hwservicemanager)" = running ] || { setprop ctl.start hwservicemanager 2>/dev/null; sleep 1; }
    else hwsm_refresh; fi
    svc_start mio-dolby-hidl keep "$DMS_BIN"
    if ! svc_known mio-dolby-hidl && [ -n "$(command -v lshal)" ]; then
        sleep 4
        if hidl_ok; then say '  杜比音效服务：已登记'; else warn '  杜比音效服务没有登记上，均衡器和音效不会起作用'; fi
    fi
    # 这个只给解码器用（它有备用的连接方式）。servicemanager 开机时就读好了清单，临时 root 换的它看不到，通常登记不上
    svc_start mio-dolby-dms keep /system_ext/bin/hw/vendor.dolby.dms.service
}

# ---- 3. 重启音频链路：让 audioserver / HAL / 杜比解码服务重新加载换好的文件 --------
step '3. 重启音频链路'
T0=$(date '+%m-%d %H:%M:%S.000')
restart_svc() { # 服务名：先 ctl.restart，不行就直接杀，init 会拉起
    local s=$1 pid
    pid=$(getprop "init.svc_debug_pid.$s" 2>/dev/null)
    setprop ctl.restart "$s" 2>/dev/null
    sleep 1
    local now=$(getprop "init.svc_debug_pid.$s" 2>/dev/null)
    if [ -n "$pid" ] && [ "$now" = "$pid" ]; then
        if kill -9 "$pid" 2>/dev/null; then say "  $s：已杀，等 init 拉起"
        elif [ ! -d "/proc/$pid" ]; then say "  $s：已重启"   # 音频 HAL 一重启它就跟着退出了，属性还没更新
        else warn "  $s：重启没成功（SELinux 权限？）"; fi
    else
        say "  $s：已重启"
    fi
}
restart_audio() { for s in vendor.audio-hal-aidl audioserver; do restart_svc "$s"; done; sleep 2; }
if do_it; then
    # 杜比服务先起，音频 HAL 重启时就能连上
    start_daemons
    # ColorOS 音乐增强的直通：两个音频策略库要在 audioserver 重启前挂好
    if enhance_on; then /system/bin/sh "$M/enhance_late.sh" 2>&1 | tail -n 1 | sed 's/^/  /'; fi
    sleep 1
    restart_audio
    svc_start mio-dolby-codec keep /system_ext/bin/hw/dolbycodecservice
    say "  音频链路重启完成（可能有一两秒无声，正常）"
else
    say "  会重启：vendor.audio-hal-aidl、audioserver，并拉起 mio-dolby-codec"
    say "  （ctl.restart 不行时改为直接杀进程让 init 重拉）"
fi

# ---- 4. 系统播放器（AC3 / 12 声道）：改运行中进程的内存，不需要重启 -----------------
step '4. 系统播放器补丁（进程内存，无需重启）'
if do_it; then
    [ -r "$M/stock.conf" ] && . "$M/stock.conf"
    /system/bin/sh "$M/player.sh"
    tail -n 2 "$R/player.log" 2>/dev/null | sed 's/^/  /'
else
    say '  会对运行中的系统播放器打 AC3 / 12 声道补丁（player.sh）'
fi

# ---- 5. 属性 / 头部模型 / 后台小程序 ------------------------------------------
step '5. 属性、头部模型、后台小程序'
if do_it; then
    if [ "$(conf AC4_MC)" != 0 ] && [ "$(conf FIX_SPAT)" != 0 ]; then
        setprop debug.mio.dolby.ac4mc 12
        [ "$(conf AC4_IMS)" = 1 ] && setprop debug.mio.dolby.ac4ims 1 || setprop debug.mio.dolby.ac4ims 0
        t=$(conf_tune AC4_TUNE); [ -n "$t" ] || t=2; setprop debug.mio.dolby.ac4tune "$t"
        say "  AC4 多声道属性已设（ac4mc=12）"
    fi
    dsee_apply | sed 's/^/  /'
    /system/bin/sh "$M/hrir.sh" | tail -n 1 | sed 's/^/  头部模型：/'
    /system/bin/sh "$M/spatstyle.sh" | tail -n 1 | sed 's/^/  空间音频声场：/'
    svc_start mio-dolby-spat once /system/bin/sh "$M/spat.sh"
    svc_known mio-dolby-crash && setprop ctl.start mio-dolby-crash 2>/dev/null
    svc_known mio-dolby-log && setprop ctl.start mio-dolby-log 2>/dev/null
    [ "$(conf AUDIO_INFO)" = 0 ] || : > "$R/info-full"
    svc_start mio-dolby-info once /system/bin/sh "$M/audioinfo.sh"
    if [ -n "$(spk_mode)" ]; then
        svc_start mio-dolby-spkwatch once /system/bin/sh "$M/spkwatch.sh" && say '  外放保护小程序已启动'
    fi
else
    say '  会设置 AC4 多声道属性、头部模型、并拉起后台小程序'
fi

# ---- 6. 游戏杜比全景声（可选，要重启 zygote）---------------------------------
step '6. 游戏杜比全景声'
if [ "$GAME" = game ]; then
    if do_it; then
        /system/bin/sh "$M/atmosgame.sh" | tail -n 1 | sed 's/^/  /'
        warn '重启 zygote（界面会软重启一次）'
        setprop ctl.restart zygote 2>/dev/null || kill -9 "$(getprop init.svc_debug_pid.zygote)" 2>/dev/null
    else
        say '  会替换 OpenSL ES / AudioFlinger 库并重启 zygote（界面软重启）'
    fi
else
    say '  跳过（要换系统库并重启 zygote=界面软重启）。需要就加第二个参数 game'
fi

# ---- 7. 杜比 App ------------------------------------------------------------
step '7. 杜比 App'
if do_it; then
    if [ -r "$M/install-app.sh" ]; then
        say '  安装时会一起编译成本机代码，可能要等一会儿（装过就跳过）'
        /system/bin/sh "$M/install-app.sh" >/dev/null 2>&1 && say '  已安装/确认' || warn "  安装失败，看 $R/app-install.log"
        # 音频服务重启过，App 手里的连接已经断了：叫它的后台服务重新连上，并按保存的设置打开杜比
        # （总开关关着就不用；那时服务不会转到前台，用这种方式启动反而会被系统判为出错）
        if grep -q 'name="dolby_enable" value="true"' "/data/user_de/0/$DOLBY_APP/shared_prefs/dolby_prefs.xml" 2>/dev/null; then
            wake() { "$BB" timeout 10 am start-foreground-service --user 0 -n "$DOLBY_APP/.service.DolbyEffectService" --es reason audio-restarted 2>&1 | tail -n 1; }
            again() { # 换一个全新的 App 进程再试
                stop_pids $(pidof "$DOLBY_APP" 2>/dev/null); sleep 2
                r="$r / $(wake)"; sleep 4; d=$(dap_state)
                say "  $1，杜比音效：$d"
            }
            r=$(wake); sleep 3; d=$(dap_state)
            say "  已通知 App 重新连接杜比，杜比音效：$d"
            [ "$d" = on ] || again '重开 App 的后台服务后'
            # 服务从数据库里读不到场景（文件坏了，或第一次打开时正被占着）：这个进程以后都不收设置。
            # 旧的挪开留底，换新的进程重建；里面只有各场景的设置，App 连上后会照自己存的重新写
            if [ "$d" != on ] && [ -e "$DMS_DATA/dax_sqlite3.db" ] && dms_log | grep -qE "$DMS_DEAD"; then
                warn "杜比服务读不出自己的数据（$(dms_data)），换一个新的数据库再试"
                stop_pids $(proc_of "$DMS_BIN")
                mkdir -p "$DMS_DATA/bad" && mv -f "$DMS_DATA"/dax_sqlite3.db* "$DMS_DATA/bad/"
                svc_start mio-dolby-hidl keep "$DMS_BIN"; sleep 4; restart_audio
                again '换新数据库后'
            fi
            say "  杜比服务的数据：$(dms_data)"
            if [ "$d" != on ]; then
                warn "杜比音效没有启用。启动服务：$r"
                say '  杜比服务自己的日志：'; dms_log | tail -n 15 | cut -c1-220 | sed 's/^/    /'
                say '  其他相关日志：'
                "$BB" timeout 5 logcat -d -v time -T "$T0" 2>/dev/null |
                    grep -vE '\): ?.?at ' |
                    grep -iE 'DolbyEffectService|DolbySceneFix|dolby effect|connectDolbyService|dolby (native )?service|DlbDap|AHAL_Dolby|IDms|hwservicemanager.*dolby|avc:.*(dolby|hwservice|binder)|AudioEffect.*(9d4921da|dolby)' | awk '!seen[substr($0, 20)]++' | tail -n 40 | cut -c1-260 | sed 's/^/    /'
            fi
        else say '  App 里的杜比总开关是关着的，没有检查杜比音效'; fi
        app_compile || warn "  没编译成，不影响使用，界面可能不够顺。看 $R/app-compile.log"
    else say '  （此包未含 App 安装脚本，跳过）'; fi
else
    say '  会安装杜比 App（已装则跳过）'
fi

echo
if do_it; then
    say '完成。如果没声音或没效果，用 action（模块菜单的「打开」）看状态，或把 .runtime 下的日志发来。'
    say '提示：重启手机后这些都会失效，需要重新临时 root 再跑一次本脚本。'
else
    say '以上是「会做什么」。确认无误后运行：sh tmproot.sh apply'
fi
