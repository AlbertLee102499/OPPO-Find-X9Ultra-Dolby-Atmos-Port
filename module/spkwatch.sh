#!/system/bin/sh
# STEREO_SPAT=1 时常驻：外放放歌时关掉空间音频总开关，停下来或离开扬声器时放回去（见 SpeakerSpat.watch）。
M=${0%/*}
. "$M/common.sh"
R="$M/.runtime"
mkdir -p "$R"
exec > "$R/spkwatch.log" 2>&1
[ "$(conf STEREO_SPAT)" != 0 ] || { echo 'OFF 设置为不进'; exit 0; }
[ ! -e "$M/disable" ] && [ ! -e "$M/remove" ] || { echo 'SKIP 模块已停用'; exit 0; }
P=$(preinit_dir)
is_active && [ ! -e "$P/blocked" ] || { echo 'SKIP 本次开机没有启用模块'; exit 0; }
n=0
while [ "$n" -lt 10 ]; do
    n=$((n+1))
    echo "$(date +%T) 启动（第 $n 次）"
    CLASSPATH="$M/spk.dex" /system/bin/app_process /system/bin org.lunaris.dolby.info.SpeakerSpat watch "$SPAT_MARK"
    sleep 10
done
echo 'STOP 小程序反复退出'
