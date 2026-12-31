#!/system/bin/sh
# 常驻：外放时关掉空间音频总开关。什么时候要它、要它做什么，见 common.sh 的 spk_mode；怎么判断见 SpeakerSpat.watch、SpkGuard。
# 用法：spkwatch.sh         运行（正常开机由 init 启动，见 initrc/dolby.rc）
#       spkwatch.sh start   没在跑就启动：用户在杜比 App 里把外放的空间音频关掉时调用
M=${0%/*}
. "$M/common.sh"
R="$M/.runtime"
mkdir -p "$R"
mode=$(spk_mode)
if [ "$1" = start ]; then
    [ -n "$mode" ] || exit 0
    if ! is_late; then setprop ctl.start mio-dolby-spkwatch; exit; fi
    grep -qzxF "$0" "/proc/$(cat "$R/spkwatch.pid" 2>/dev/null)/cmdline" 2>/dev/null ||
        nohup /system/bin/sh "$0" </dev/null >/dev/null 2>&1 &
    exit 0
fi
echo $$ > "$R/spkwatch.pid"
exec > "$R/spkwatch.log" 2>&1
[ -n "$mode" ] || { echo 'OFF 用不着'; exit 0; }
[ ! -e "$M/disable" ] && [ ! -e "$M/remove" ] || { echo 'SKIP 模块已停用'; exit 0; }
P=$(preinit_dir)
is_active && [ ! -e "$P/blocked" ] || { echo 'SKIP 本次开机没有启用模块'; exit 0; }
# 系统框架重启后小程序会退出，这里再拉起来；框架起来要一会儿，所以多等几次。跑满 5 分钟才退出的不算“反复退出”
n=0
while [ "$n" -lt 30 ]; do
    n=$((n+1))
    from=$(date +%s)
    echo "$(date +%T) 启动（第 $n 次）$mode"
    CLASSPATH="$M/spk.dex" /system/bin/app_process /system/bin org.lunaris.dolby.info.SpeakerSpat watch "$SPAT_MARK" "$mode"
    [ "$?" != 5 ] || { echo '外放的空间音频又打开了，不用看着'; exit 0; }
    [ $(($(date +%s) - from)) -lt 300 ] || n=0
    [ ! -e "$M/disable" ] && [ ! -e "$M/remove" ] || exit 0
    sleep 10
done
echo 'STOP 小程序反复退出'
