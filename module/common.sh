# 各脚本共用；使用前先设置 M
ID=dolby_pjz110_fix
OLD_ID=mio_dolby_c17_generated
TEST_ID=dolby_pjz110_nm  # 之前的测试版，服务同名，不能同时装
BB=/data/adb/ksu/bin/busybox
NM_DIR=/data/adb/modules/nomount
NM_MIN=785
DOLBY_APP=org.lunaris.dolby
LOGS=/data/adb/$ID/logs
BASE_DESC='杜比音效和解码，并入 ColorOS 音乐增强（88.2kHz 直通、系统音乐音效名单）。Find X9 Ultra（PMA110 / PMA120）移植版（基于 dolby-pjz110-fix），Android 17，需要元模块（推荐 NoMount 2.3.1 或更新）。'

boot_id() { cat /proc/sys/kernel/random/boot_id; }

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

# 读配置，只认 0 和 1
conf() { sed -n "s/^$1=\([01]\).*/\1/p" "$M/config.conf" 2>/dev/null | tail -n 1; }
# ColorOS 音乐增强（Andrea-lyz 的独立模块 4.2.1，并入 enhance/；脚本原样，只是从本模块的各阶段调用）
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
