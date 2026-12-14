#!/system/bin/sh
# 在元模块加载模块文件之前运行，决定本次开机要不要加载。
M=${0%/*}
. "$M/common.sh"
R="$M/.runtime"
mkdir -p "$R"
exec > "$R/post-fs-data.log" 2>&1
rm -f "$R/refuse" "$R/refuse.boot"
P=$(preinit_dir)
if ! is_active; then
    touch "$M/skip_mount"
    echo "SKIP $(cat "$P/skip" 2>/dev/null)"
    exit 0
fi
problem=$(mount_problem)
if [ -n "$problem" ]; then
    touch "$M/skip_mount"
    echo "$problem" > "$R/refuse"
    boot_id > "$R/refuse.boot"
    echo "REFUSE $problem"
    exit 0
fi
# 文件标签决定杜比进程能否读取，每次加载前重设一遍
tab=$(printf '\t')
bad=0
while IFS="$tab" read -r source target size label; do
    chcon "$label" "$M/$source" || bad=$((bad+1))
done < "$M/files.tsv"
rm -f "$M/skip_mount"
# 双声道进空间音频：库替换了才打开系统开关；开关不写进系统，重启后按设置重来
if [ "$(conf STEREO_SPAT)" != 0 ] && grep -q '/libOplusSpatializerAidl\.so	' "$M/files.tsv"; then
    rp=/data/adb/ksu/bin/resetprop
    if [ -x "$rp" ]; then "$rp" -n ro.audio.stereo_spatialization_enabled true
    else /data/adb/ksud resetprop -n ro.audio.stereo_spatialization_enabled true; fi
    echo "STEREO_SPAT $(getprop ro.audio.stereo_spatialization_enabled)"
fi
echo "LOAD label_failures=$bad"
# 游戏杜比全景声：系统 OpenSL ES 库要在 zygote 启动前换好（见 atmosgame.sh）
/system/bin/sh "$M/atmosgame.sh" | tail -n 1
