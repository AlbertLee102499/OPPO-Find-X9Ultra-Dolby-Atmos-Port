# 各脚本共用；使用前先设置 M
ID=dolby_pjz110_fix
OLD_ID=mio_dolby_c17_generated
TEST_ID=dolby_pjz110_nm  # 之前的测试版，服务同名，不能同时装
BB=/data/adb/ksu/bin/busybox
NM_DIR=/data/adb/modules/nomount
NM_MIN=785    # 2.3.1：能用的最低版本
NM_SCOPE=875  # 官方 v2.4.0 的版本码：从它起有 nm rule add --uid / --uid-range
nm_scope=
DOLBY_APP=org.lunaris.dolby
LOGS=/data/adb/$ID/logs
BASE_DESC='杜比全景声解码、音效和液态玻璃 App，并入 ColorOS 音乐增强。适用于 OPPO Find X9 Ultra（PMA110 / PMA120）、Android 17，需要元模块（推荐 NoMount 2.4.0 或更新）。'

# NoMount 2.4.0 起能按 UID 限定规则：杜比的文件只给系统进程（UID 0–9999）看，普通应用看不到。
# 更旧的 NoMount 和其他元模块没有这个功能，照以前的做法对所有进程生效。
nm_scoped() {
    [ -n "$nm_scope" ] || {
        nm_scope=0
        if [ "$(readlink -f /data/adb/metamodule 2>/dev/null)" = "$NM_DIR" ]; then
            nm_scope=$(sed -n 's/^versionCode=\([0-9][0-9]*\)$/\1/p' "$NM_DIR/module.prop" 2>/dev/null | head -n 1)
            [ "${nm_scope:-0}" -ge "$NM_SCOPE" ] && nm_scope=1 || nm_scope=0
        fi
    }
    [ "$nm_scope" = 1 ]
}
NM_SYS_UID=0-9999
# 用谁来换系统里已有的文件：NoMount 用它自己的 nm；其他元模块用模块自带的替身（bind 挂载，见 bindmap/bin/nm）。
# DOLBY_BIND 非空时一律用替身（tmproot.sh 的 bind 模式）
nm_dir() { if [ -z "$DOLBY_BIND" ] && is_nomount; then echo "$NM_DIR"; else echo "$M/bindmap"; fi; }
nm_add_system() { # 目标 文件 [目标 文件…]
    if nm_scoped; then timeout 3 "$(nm_dir)/bin/nm" rule add --uid-range "$NM_SYS_UID" "$@"; return; fi
    while [ "$#" -ge 2 ]; do
        timeout 3 "$(nm_dir)/bin/nm" rule add "$1" "$2" || return 1
        shift 2
    done
}
nm_del_system() {
    if nm_scoped; then timeout 3 "$(nm_dir)/bin/nm" rule del --uid-range "$NM_SYS_UID" "$1"
    else timeout 3 "$(nm_dir)/bin/nm" rule del "$1"; fi
}

# 仅撤回本模块的映射。全局规则（含 libwilhelm.so 和旧版规则）无后缀，单 UID 必须按上次实际注册值删除。
nm_remove() {
    local rules path arrow real suffix scope rc=0
    rules=$(timeout 3 "$(nm_dir)/bin/nm" rule list) || return 1
    while read -r path arrow real suffix; do
        [ "$arrow" = '->' ] || continue
        case "$real" in "$M"/*) ;; *) continue ;; esac
        case " $* " in *" $path "*) ;; *) continue ;; esac
        # 规则指向的文件后来被换掉了（没重启就更新过模块），NoMount 列出来时多一个 (deleted)
        suffix=${suffix#'(deleted)'}; suffix=${suffix# }
        case "$suffix" in
            '') timeout 3 "$(nm_dir)/bin/nm" rule del "$path" || rc=1 ;;
            "[UID: $NM_SYS_UID]") timeout 3 "$(nm_dir)/bin/nm" rule del --uid-range "$NM_SYS_UID" "$path" || rc=1 ;;
            "[UID: "*"]")
                scope=$(printf '%s\n' "$suffix" | sed -n 's/^\[UID: \([0-9][0-9]*\)\]$/\1/p')
                [ -n "$scope" ] && timeout 3 "$(nm_dir)/bin/nm" rule del --uid "$scope" "$path" || rc=1 ;;
            *) rc=1 ;;
        esac
    done <<EOF
$rules
EOF
    return "$rc"
}

# 挂载要落在 init 的命名空间里，系统进程才看得到。不在那里就进去，把当前脚本重新跑一遍
enter_init_ns() {
    [ -z "$IN_INIT_NS" ] || return 0
    [ "$(readlink /proc/self/ns/mnt)" != "$(readlink /proc/1/ns/mnt)" ] || return 0
    local c
    for c in nsenter "$BB nsenter"; do
        $c -t 1 -m -- true >/dev/null 2>&1 || continue
        IN_INIT_NS=1 exec $c -t 1 -m -- /system/bin/sh "$0" "$@"
    done
}

boot_id() { cat /proc/sys/kernel/random/boot_id; }
# 命令行里有这个参数（要完全一样）的进程号，一行一个。一次读完所有进程，手机上有上千个，逐个去读要几十秒
proc_of() {
    local list
    list=$(cd /proc/ && echo [0-9]*/cmdline)
    # 参数和 -e 连着写，grep 自己的命令行就对不上，不会找到自己
    ( cd /proc/ && timeout 5 grep -lzxF "-e$1" $list 2>/dev/null ) | while IFS=/ read -r p _; do [ "$p" = $$ ] || echo "$p"; done
}
# 同上，但只要程序本身在跑的（第一个参数就是它），不算守着它的外层脚本
main_of() {
    local p a
    for p in $(proc_of "$1"); do
        a=$(tr '\0' '\n' < "/proc/$p/cmdline" 2>/dev/null | head -n 1)
        [ "$a" != "$1" ] || echo "$p"
    done
}
# 外放时要不要一直看着空间音频的开关（spkwatch.sh），不用就没有输出：
#   stereo   普通歌曲也进空间音频（STEREO_SPAT=1，本次开机已生效）：外放时关掉，换到耳机时放回去
#   speaker  只是用户在杜比 App 里把外放的空间音频关了：ColorOS 开机后、每次声音换路都会自己再打开，要跟着关回去；耳机上不管
spk_mode() {
    if [ "$(conf STEREO_SPAT)" != 0 ] && [ "$(getprop ro.audio.stereo_spatialization_enabled)" = true ]; then echo stereo
    elif [ "$(cat "/data/user_de/0/$DOLBY_APP/files/spatial_speaker_choice" 2>/dev/null)" = 0 ]; then echo speaker; fi
}
# 停掉进程。临时 root 拉起来的进程会忽略普通的停止信号（kill 返回成功，进程却还在），所以直接强制停
stop_pids() { local p; for p; do kill -9 "$p" 2>/dev/null; done; }
# 杜比音效在系统里启用了没有：on / off / none（没有这个音效）
dap_state() {
    "$BB" timeout 5 dumpsys media.audio_flinger 2>/dev/null | awk '
        /Effect ID [0-9]+:/ { n = NR }
        n && NR == n + 2 { on = $5 }
        /UUID: 9d4921da/ { found = 1; if (on == "y") any = 1 }
        END { print any ? "on" : found ? "off" : "none" }'
}
# 杜比音效服务（HIDL）登记上没有
hidl_ok() { timeout 8 lshal list -i 2>/dev/null | grep -q 'vendor\.dolby\.hardware\.dms@2\.0::IDms/default'; }
# 杜比音效服务：App 的开关、场景、均衡器都交给它，存在它自己的数据库里
DMS_BIN=/vendor/bin/hw/vendor.dolby.hardware.dms@2.0-service
DMS_DATA=/data/vendor/dolby
# 备好放数据库的目录，服务自己不会建。没有它，服务照样登记得上、音效也连得上，但写什么设置都被拒绝（App 里报 -4，均衡器选不了）；
# 而且只在第一次有音效连上来时打开一次，那时打不开，之后补上目录也没用，要换新的进程。
# 所以要赶在服务启动之前：正常开机由 gate.sh 做，临时 root 没有那一步，由 tmproot.sh 做。只整理权限，不删除、不重建数据库
prepare_data() {
    local f name
    [ ! -L "$DMS_DATA" ] || { echo 'DATA 目录是链接，跳过'; return 1; }
    mkdir -p "$DMS_DATA" && [ "$(readlink -f "$DMS_DATA")" = "$DMS_DATA" ] || { echo 'DATA 目录异常，跳过'; return 1; }
    chown 1013:1013 "$DMS_DATA" && chmod 0770 "$DMS_DATA" && chcon u:object_r:vendor_data_file:s0 "$DMS_DATA" || return 1
    for name in dax_sqlite3.db dax_sqlite3.db-wal dax_sqlite3.db-shm dax_sqlite3.db-journal; do
        f="$DMS_DATA/$name"
        [ -e "$f" ] || [ -L "$f" ] || continue
        [ -f "$f" ] && [ ! -L "$f" ] && [ "$(stat -c %h "$f")" = 1 ] || { echo "DATA 跳过异常文件 $f"; continue; }
        chown 1013:1013 "$f" && chmod 0600 "$f" && chcon u:object_r:vendor_data_file:s0 "$f" || return 1
    done
}
# 数据库现在的样子，诊断用
dms_data() {
    local f="$DMS_DATA/dax_sqlite3.db"
    if [ ! -d "$DMS_DATA" ]; then echo '放数据库的目录不存在'
    elif [ ! -s "$f" ]; then echo '数据库还没建出来'
    elif [ "$(head -c 15 "$f")" != 'SQLite format 3' ]; then echo '数据库坏了'
    else echo "正常（$(stat -c %s "$f") 字节）"; fi
}
# 服务的日志里有这句，说明它从数据库里读不到东西，这个进程以后都不收设置
DMS_DEAD='No (profiles|ieq presets) found'
# 音效服务自己打的日志，不收设置的原因都在里面。没设过的参数它会逐条抱怨，去掉
dms_log() {
    local pid
    pid=$(main_of "$DMS_BIN" | head -n 1)
    [ -z "$pid" ] || "$BB" timeout 5 logcat -d -v time --pid="$pid" 2>/dev/null | grep -vE 'null exception value|^-----'
}
# 临时 root：KernelSU 开机后才装上，init 没读过模块的启动配置，不认识早期检查这个服务
is_late() { [ -z "$(getprop init.svc.mio-dolby-early)" ]; }

preinit_dir() {
    local p
    p=$(cat "$M/preinit-path" 2>/dev/null)
    case "$p" in
        /metadata/vold/ksu/$ID|/metadata/watchdog/ksu/$ID|/metadata/ksu/$ID) echo "$p"; return 0 ;;
    esac
    return 1
}

# 与 KernelSU 自己选的位置保持一致
pick_preinit_dir() {
    if [ -d /metadata/vold/ksu ]; then echo /metadata/vold/ksu/$ID
    elif [ -d /metadata/watchdog ]; then echo /metadata/watchdog/ksu/$ID
    else echo /metadata/ksu/$ID; fi
}

is_active() { [ -n "$P" ] && [ "$(cat "$P/bound" 2>/dev/null)" = "$(boot_id)" ]; }

# 没问题时不输出；有问题时输出原因
nomount_problem() {
    local code
    [ "$(readlink -f /data/adb/metamodule)" = "$NM_DIR" ] || { echo '当前元模块不是 NoMount'; return; }
    [ ! -e "$NM_DIR/disable" ] && [ ! -e "$NM_DIR/remove" ] || { echo 'NoMount 已停用'; return; }
    [ ! -e /data/adb/nomount/disable ] || { echo 'NoMount 的保护已触发'; return; }
    code=$(sed -n 's/^versionCode=//p' "$NM_DIR/module.prop" | head -n 1)
    case "$code" in ''|*[!0-9]*) echo '读不到 NoMount 版本'; return ;; esac
    [ "$code" -ge "$NM_MIN" ] || { echo 'NoMount 版本低于 2.3.1'; return; }
    "$NM_DIR/bin/nm" version >/dev/null 2>&1 || { echo 'NoMount 驱动没有响应'; return; }
}

# 当前元模块的目录；没有就输出空
meta_dir() { readlink -f /data/adb/metamodule 2>/dev/null; }
is_nomount() { [ "$(meta_dir)" = "$NM_DIR" ]; }
meta_name() {
    local d
    d=$(meta_dir)
    [ -n "$d" ] || { echo '无'; return; }
    sed -n 's/^name=//p' "$d/module.prop" 2>/dev/null | head -n 1 | grep . || echo "${d##*/}"
}

# 能不能用当前元模块加载文件；没问题时不输出。NoMount 照原来的严格检查，其他元模块只查是否启用
mount_problem() {
    local d
    d=$(meta_dir)
    [ -n "$d" ] || { echo '没有安装元模块'; return; }
    [ "$d" != "$NM_DIR" ] || { nomount_problem; return; }
    [ -d "$d" ] || { echo '元模块目录不存在'; return; }
    [ ! -e "$d/disable" ] && [ ! -e "$d/remove" ] || { echo '元模块已停用'; return; }
}

# 游戏全景声要新增一个系统库（见 atmosgame.sh）。NoMount 用规则加；其他元模块不能临时新增文件，
# 所以把它放进模块的 system/，和杜比的文件一起加载。以后改了档位也留着：系统自己的检查没改时没人用它
GX_SRC=system/system_ext/lib64/libgameextimpl.so
GX_LABEL=u:object_r:system_lib_file:s0
gx_place() {
    ! is_nomount && [ "$(sed -n 's/^ATMOS_GAME=\([0-3]\).*/\1/p' "$M/config.conf" 2>/dev/null | tail -n 1)" = 3 ] || return 0
    cmp -s "$M/atmosgame/libgameextimpl.so" "$M/$GX_SRC" || cp "$M/atmosgame/libgameextimpl.so" "$M/$GX_SRC" || return 1
    chown 0:0 "$M/$GX_SRC" && chmod 0644 "$M/$GX_SRC" && chcon "$GX_LABEL" "$M/$GX_SRC"
}
gx_row() { # 放了就输出一行，格式同 files.tsv
    [ ! -f "$M/$GX_SRC" ] || printf '%s\t%s\t%s\t%s\n' "$GX_SRC" "/${GX_SRC#system/}" "$(stat -c %s "$M/$GX_SRC")" "$GX_LABEL"
}

# 读配置，只认 0 和 1
conf() { sed -n "s/^$1=\([01]\).*/\1/p" "$M/config.conf" 2>/dev/null | tail -n 1; }
# ColorOS 音乐增强（Andrea-lyz 的独立模块 4.3.0，并入 enhance/；脚本原样，只是从本模块的各阶段调用）
EN="$M/enhance"
enhance_setting() { v=$(conf MUSIC_ENHANCE); echo "${v:-1}"; }
# 另外又装了独立的 ColorOS 音乐增强（或旧版 SaltMusicEnhance）而且开着：让它来，本模块这份不跑，免得两份抢同一批规则
enhance_solo() {
    for d in /data/adb/modules/coloros_music_enhance /data/adb/modules/SaltMusicEnhance; do
        [ -d "$d" ] && [ ! -e "$d/disable" ] && [ ! -e "$d/remove" ] && { echo "${d##*/}"; return 0; }
    done
    return 1
}
# 本次开机时总开关是开是关（post-fs-data 记的）；和现在的设置不同 = 改过还没重启
enhance_pending() {
    local b s
    read -r b s < "$M/.runtime/enhance.boot" 2>/dev/null || return 1
    [ "$b" = "$(boot_id)" ] && [ "$s" != "$(enhance_setting)" ]
}
enhance_on() { [ "$(enhance_setting)" != 0 ] && [ -f "$EN/common/policy.sh" ] && ! enhance_solo >/dev/null; }
# 不跑时也给状态页留一句
enhance_off_status() {
    if solo=$(enhance_solo); then why="独立模块 $solo 在运行，本模块这份不跑"
    else why='已关闭（config.conf 的 MUSIC_ENHANCE=0）'; fi
    sed -i "s|^description=.*|description=ColorOS 音乐增强 \| 状态: $why|" "$EN/module.prop" 2>/dev/null
}
# 读 0~3 档位配置（用于 AC4_TUNE）
conf_tune() { sed -n "s/^$1=\([0-3]\).*/\1/p" "$M/config.conf" 2>/dev/null | tail -n 1; }
# 索尼 DSEE：这个包带没带；设置里的档位；交给杜比音效前面的转接库（它等着这个属性变，马上生效）
has_dsee() { grep -q '/libsdsee\.so	' "$M/files.tsv" 2>/dev/null; }
dsee_level() { case "$(conf_tune DSEE)" in 1) echo 1 ;; 2) echo 2 ;; *) echo 0 ;; esac; }
dsee_apply() { has_dsee || return 0; setprop debug.mio.dsee "$(dsee_level)" && echo "DSEE $(dsee_level)"; }

# 把错误记进长期日志：重启、更新模块都不会丢，最多留 400 行
note() {
    [ "$(conf SAVE_LOG)" != 0 ] || return 0
    (
        umask 077
        mkdir -p "$LOGS" && echo "$(date '+%F %T') $*" >> "$LOGS/errors.log" || exit 0
        if [ "$(wc -l < "$LOGS/errors.log")" -gt 400 ]; then
            tail -n 300 "$LOGS/errors.log" > "$LOGS/errors.tmp" && mv -f "$LOGS/errors.tmp" "$LOGS/errors.log"
        fi
    )
}

set_status() {
    sed -i "s|^description=.*|description=[$1] $BASE_DESC|" "$M/module.prop"
}

# 手机扬声器在不在系统“可用空间音频的设备”里：spk off|on|status，输出 off / on / ERR…
# 只在开机完成后有用（要问系统音频服务）。标记文件记着“是模块关掉的”，好在不需要时放回去。
SPK_MARK=/data/adb/$ID/speaker-spatial-off   # 1.3.1-pma120.10 的做法留下的，只用来放回去
# 外放时由模块关掉了空间音频总开关（spk watch 写、离开扬声器时删）
SPAT_MARK=/data/adb/$ID/spatial-off-by-module
spk() {
    CLASSPATH="${SPK_DEX:-$M/spk.dex}" "$BB" timeout 20 /system/bin/app_process /system/bin \
        org.lunaris.dolby.info.SpeakerSpat "$1" 2>/dev/null | tail -n 1
}

# 已安装的、带杜比全景声插件的游戏，一行一个包名。只认得出把库解压到安装目录的
dolby_games() {
    ls -d /data/app/*/*/lib/arm64/libDolbyAtmosRenderer.so 2>/dev/null |
        sed -n "s|^/data/app/[^/]*/\([A-Za-z0-9_.]*\)-.*|\1|p" | sort -u
}

# 杜比 App 编译到哪一步：speed 已编译成本机代码；verify 只校验过，边用边编译；没查到就是空
app_dexopt() {
    "$BB" timeout -s TERM -k 1 10 dumpsys package "$DOLBY_APP" </dev/null 2>/dev/null |
        sed -n 's/.*\[status=\([^]]*\)\].*/\1/p' | head -n 1
}
# 正在运行的 App 用上编译好的代码没有：yes、no；没在运行或看不出来就是空。
# 编译好的代码是可执行地映射进来的；编译之前启动的进程只映射了校验结果
app_uses_compiled() {
    local pid maps
    pid=$(pidof "$DOLBY_APP" 2>/dev/null) || return 0
    maps=$(grep -E '(org\.lunaris\.dolby|LunarisDolby).*(\.odex|\.vdex|classes\.dex)' "/proc/${pid%% *}/maps" 2>/dev/null) || return 0
    case "$maps" in *' r-xp '*) echo yes ;; *) echo no ;; esac
}

# 平时在安装时就编译好了（见 install-app.sh），这里补编译没成的：系统不认识那个选项，或装的时候没编译成。
# 不编译的话要等手机闲着、充着电系统才做，在那之前打开、切页、滑动都会顿。只占一会儿 CPU，不碰数据。
# App 有常驻服务，已经在跑的进程要到下次开机才用上。不在这里杀它：系统在后台重新拉起前台服务可能被拒绝，会闪退。要先设置 R
app_compile() {
    local now path out result start
    path=$("$BB" timeout -s TERM -k 1 5 pm path --user 0 "$DOLBY_APP" </dev/null 2>/dev/null | sed -n 's/^package://p' | head -n 1)
    [ -n "$path" ] || return 0
    now=$(app_dexopt)
    case "$now" in
        speed|everything) return 0 ;;
        '') [ "$(cat "$R/app-compiled" 2>/dev/null)" != "$path" ] || return 0 ;;   # 查不到状态的系统：同一个 APK 只编译一次
    esac
    start=$(date +%s)
    # 输出要经过管道：system_server 不收模块目录里的文件描述符（同 install-app.sh）
    out=$("$BB" timeout -s TERM -k 2 240 cmd package compile -m speed -f "$DOLBY_APP" </dev/null 2>&1); result=$?
    {
        echo "编译前：${now:-没查到}"
        echo "用了 $(($(date +%s) - start)) 秒，返回 $result：$(echo "$out" | tail -n 3)"
        echo "编译后：$(app_dexopt)"
    } > "$R/app-compile.log"
    case "$out" in *Success*) echo "$path" > "$R/app-compiled" ;; *) return 1 ;; esac
}
