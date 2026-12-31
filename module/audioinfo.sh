#!/system/bin/sh
# 杜比 App 和模块之间的后台小程序：通知里的音频信息、“音乐”页的设置都经它转。平时睡着，App 来问才干活。
# 开机完成就启动。标记 info-full 不在时它只服务“音乐”页（ColorOS 音乐增强和杜比互不依赖）；
# 杜比确认稳定、而且 AUDIO_INFO 不是 0，service.sh / tmproot.sh 才放上标记，音频信息等其余功能随即可用。
M=${0%/*}
. "$M/common.sh"
R="$M/.runtime"
mkdir -p "$R"
exec > "$R/audioinfo.log" 2>&1
[ ! -e "$M/disable" ] && [ ! -e "$M/remove" ] || { echo 'SKIP 模块已停用'; exit 0; }
# 软重启前留下的那一份还占着端口：停掉它，由这一份接手
take_over() {
    local p
    for p in $(proc_of "$M/audioinfo.sh") $(proc_of "$M/audioinfo"); do kill "$p" 2>/dev/null && echo "停掉旧的 $p"; done
}
[ -n "$(getprop init.svc.mio-dolby-info)" ] || { take_over; sleep 1; }
n=0
while [ "$n" -lt 10 ]; do
    n=$((n+1))
    echo "$(date +%T) 启动（第 $n 次）"
    "$M/audioinfo" "$M/quiet.dex" "$R/info-full"
    sleep 10
done
echo 'STOP 小程序反复退出'
