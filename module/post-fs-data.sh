#!/system/bin/sh
# 在元模块加载模块文件之前运行，决定本次开机要不要加载。
M=${0%/*}
. "$M/common.sh"
R="$M/.runtime"
mkdir -p "$R"
exec > "$R/post-fs-data.log" 2>&1
# 各阶段的开始和结束时刻（开机后的秒数），查开机慢用
echo "BEGIN $(cat /proc/uptime)"
trap 'echo "END $(cat /proc/uptime)"' 0
rm -f "$R/refuse" "$R/refuse.boot" "$R/info-full"
echo "$(boot_id) $(enhance_setting)" > "$R/enhance.boot"
# ColorOS 音乐增强：和杜比互不依赖，放在最前面，杜比这次不启用也照常准备
if enhance_on; then /system/bin/sh "$EN/post-fs-data.sh" >/dev/null 2>&1; echo "ENHANCE post-fs-data"; else enhance_off_status; echo "ENHANCE off"; fi
touch "$M/skip_mount" || exit 1
P=$(preinit_dir)
/system/bin/sh "$M/stereospat.sh" sync
# 临时 root：KernelSU 是开机后才装上的，init 不认识本模块的早期检查（initrc 没加载），这时的 post-fs-data
# 也是开机后才跑。早期检查没机会运行，但元模块（NoMount / Hybrid Mount 等）随后仍会加载模块文件——
# 让它加载（普通挂载没法在系统分区里新增文件，杜比的库和服务大多是新增的），剩下的交给 service.sh 补应用。
if is_late && [ ! -e "$M/disable" ] && [ -z "$(mount_problem)" ]; then
    tab=$(printf '\t'); bad=0
    while IFS="$tab" read -r source target size label; do
        chcon "$label" "$M/$source" || bad=$((bad+1))
    done < "$M/files.tsv"
    rm -f "$M/skip_mount"
    gx_place
    echo "LATE_LOAD 临时 root：交给元模块加载 label_failures=$bad"
    exit 0
fi
if ! is_active; then
    echo "SKIP $(cat "$P/skip" 2>/dev/null)"
    exit 0
fi
problem=$(mount_problem)
if [ -n "$problem" ]; then
    echo "$problem" > "$R/refuse"
    boot_id > "$R/refuse.boot"
    echo "REFUSE $problem"
    exit 0
fi
# 软重启：内核没换，开机编号不变，但各阶段脚本会再跑一遍（开机最早那步不会）。
# 更新过模块的话，两个系统清单的 NoMount 规则还指着已经删掉的旧文件，等于没换；在这里照现在的文件重新换上
rm -f "$R/soft" "$R/vintf.fixed"
[ "$(cat "$R/session" 2>/dev/null)" != "$(boot_id)" ] || { : > "$R/soft"; echo SOFT_REBOOT; }
boot_id > "$R/session"
if [ -e "$R/soft" ]; then
    vsha() { set -- $(sha256sum "$1" 2>/dev/null); echo "$1"; }
    vt=$(printf '\t')
    while IFS="$vt" read -r source target stock ours label; do
        [ -n "$target" ] && [ "$(vsha "$target")" != "$ours" ] || continue
        real="$M/early/$source"
        nm_remove "$target"
        if [ "$(vsha "$target")" = "$stock" ] && [ "$(vsha "$real")" = "$ours" ] &&
            chown 0:0 "$real" && chmod 0644 "$real" && chcon "$label" "$real" &&
            nm_add_system "$target" "$real" && [ "$(vsha "$target")" = "$ours" ]; then
            : > "$R/vintf.fixed"; echo "VINTF 重新换上：$target"
        else
            nm_remove "$target"; echo "VINTF 没能重新换上：$target"
        fi
    done < "$M/early/vintf.tsv"
fi
# 文件标签决定杜比进程能否读取，每次加载前重设一遍；同一种标签的一次设完，这时系统在等
tab=$(printf '\t')
bad=0
set --
while IFS="$tab" read -r source target size label; do
    set -- "$@" "$target" "$M/$source"
done < "$M/files.tsv"
while read -r label list; do
    [ -z "$label" ] || chcon "$label" $list || bad=$((bad+1))
done <<EOF
$(awk -F'\t' -v m="$M/" '{ f[$4] = f[$4] " " m $1 } END { for (l in f) print l f[l] }' "$M/files.tsv")
EOF
if nm_scoped; then
    if [ "$#" -gt 0 ] && nm_add_system "$@"; then
        echo "NOMOUNT 只给系统进程 UID=$NM_SYS_UID files=$(($#/2))"
    elif nm_remove $(cut -f2 "$M/files.tsv"); then
        # 按 UID 的规则没加上：撤干净，退回对所有进程生效的老办法，由 NoMount 稍后加载
        rm -f "$M/skip_mount"
        echo 'NOMOUNT 按 UID 注册失败，改为对所有进程生效'
    else
        echo "NoMount 静态规则注册失败 UID=$NM_SYS_UID files=$(($#/2))" > "$R/refuse"
        boot_id > "$R/refuse.boot"
        echo "REFUSE $(cat "$R/refuse")"
        exit 1
    fi
else
    rm -f "$M/skip_mount"
fi
gx_place || echo 'GX 放不进 system/'
# 双声道进空间音频：库替换了才打开系统开关；开关不写进系统，重启后按设置重来
if [ "$(conf STEREO_SPAT)" != 0 ] && grep -q '/libOplusSpatializerAidl\.so	' "$M/files.tsv"; then
    rp=/data/adb/ksu/bin/resetprop
    if [ -x "$rp" ]; then "$rp" -n ro.audio.stereo_spatialization_enabled true
    else /data/adb/ksud resetprop -n ro.audio.stereo_spatialization_enabled true; fi
    echo "STEREO_SPAT $(getprop ro.audio.stereo_spatialization_enabled)"
fi
echo "LOAD label_failures=$bad"
# 游戏杜比全景声：系统 OpenSL ES 库要在 zygote 启动前换好（见 atmosgame.sh）
# 其他元模块：现在挂的话会被它随后的挂载盖住，等它加载完再换（post-mount.sh，同样在 zygote 之前）
if is_nomount; then /system/bin/sh "$M/atmosgame.sh" | tail -n 1; else echo 'ATMOS_GAME 等元模块加载完再换'; fi
