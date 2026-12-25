#!/system/bin/sh
# STEREO_SPAT=1 时常驻：外放时关掉空间音频总开关，换到耳机时放回去（见 SpeakerSpat.watch）。
M=${0%/*}
. "$M/common.sh"
R="$M/.runtime"
mkdir -p "$R"
exec > "$R/spkwatch.log" 2>&1
[ "$(conf STEREO_SPAT)" != 0 ] || { echo 'OFF 设置为不进'; exit 0; }
[ ! -e "$M/disable" ] && [ ! -e "$M/remove" ] || { echo 'SKIP 模块已停用'; exit 0; }
P=$(preinit_dir)
is_active && [ ! -e "$P/blocked" ] || { echo 'SKIP 本次开机没有启用模块'; exit 0; }
# 系统框架重启后小程序会退出，这里再拉起来；框架起来要一会儿，所以多等几次。跑满 5 分钟才退出的不算“反复退出”
n=0
while [ "$n" -lt 30 ]; do
    n=$((n+1))
    from=$(date +%s)
    echo "$(date +%T) 启动（第 $n 次）"
    CLASSPATH="$M/spk.dex" /system/bin/app_process /system/bin org.lunaris.dolby.info.SpeakerSpat watch "$SPAT_MARK"
    [ $(($(date +%s) - from)) -lt 300 ] || n=0
    [ ! -e "$M/disable" ] && [ ! -e "$M/remove" ] || exit 0
    sleep 10
done
echo 'STOP 小程序反复退出'
