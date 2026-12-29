#!/system/bin/sh
# 第二步：由杜比清理包放进 /data/adb/boot-completed.d，重启后 KernelSU 自动运行。做完删掉自己，没做完下次开机再试，最多 3 次。
ID=dolby_pjz110_fix
APP=org.lunaris.dolby
FX=com.oplus.audio.effectcenter
M=/data/adb/modules/$ID
W=/data/adb/dolby-cleanup
[ -d "$W" ] || { rm -f "$0"; exit 0; }
[ "$(cat "$W/boot" 2>/dev/null)" != "$(cat /proc/sys/kernel/random/boot_id)" ] || exit 0   # 还没重启
exec >> "$W/finish.log" 2>&1
echo "$(date '+%F %T') 开始收尾"
# 清理之后又装了本模块：不能动它。空间音频是旧版关掉的，把记号还给它，由它打开
if [ -f "$M/module.prop" ] && [ ! -e "$M/remove" ]; then
    mkdir -p "/data/adb/$ID"
    [ ! -e "$W/spat" ] || touch "/data/adb/$ID/spatial-off-by-module"
    [ ! -e "$W/spk" ] || touch "/data/adb/$ID/speaker-spatial-off"
    rm -f "$0"; rm -rf "$W"; exit 0
fi
run_pm() { timeout 20 pm "$@" </dev/null 2>/dev/null; }
listed() { run_pm list packages "$1" "$2" | grep -Fqx "package:$2"; }
spk() { CLASSPATH="$W/spk.dex" timeout 20 /system/bin/app_process /system/bin org.lunaris.dolby.info.SpeakerSpat "$1" 2>/dev/null | tail -n 1; }
n=0
while [ "$(getprop sys.boot_completed)" != 1 ] && [ "$n" -lt 120 ]; do n=$((n+1)); sleep 2; done
sleep 20
fail=
[ -n "$(run_pm path android)" ] || { fail=1; echo '包管理没有响应'; }
if [ -z "$fail" ]; then
    if listed -3 "$APP"; then
        run_pm uninstall "$APP" >/dev/null
        if listed -3 "$APP"; then fail=1; echo 'App 没卸成'; else echo '已卸载杜比 App'; fi
    elif listed -s "$APP"; then echo '杜比 App 由别的模块提供，保留'; fi
    if [ -e "$W/fx" ]; then
        run_pm enable --user 0 "$FX" >/dev/null
        if listed -e "$FX" || ! run_pm list packages "$FX" | grep -Fqx "package:$FX"; then rm -f "$W/fx" "/data/adb/boot-completed.d/$ID-oplus.sh"
        else fail=1; echo '音效中心没恢复'; fi
    fi
fi
if [ -e "$W/spk" ]; then if [ "$(spk on)" = on ]; then rm -f "$W/spk"; else fail=1; echo '扬声器空间音频没恢复'; fi; fi
if [ -e "$W/spat" ]; then case "$(spk all-on)" in *enabled=true*) rm -f "$W/spat" ;; *) fail=1; echo '空间音频开关没恢复' ;; esac; fi
[ ! -e "$W/meta" ] || { rm -f /data/oplus/multimedia/Meta_Audio_Policy_Online.xml "$W/meta"; echo '已删除替身策略文件'; }
rm -rf "$M" "/data/adb/$ID" /data/local/tmp/dolby-app.* /data/local/tmp/dolby_spk.dex
for p in /metadata/vold/ksu/$ID /metadata/watchdog/ksu/$ID /metadata/ksu/$ID; do
    [ ! -d "$p" ] || [ -L "$p" ] || rm -rf "$p"
done
# 杜比自己的数据库：没有别的杜比服务在用才删
if [ -d /data/vendor/dolby ] && [ ! -L /data/vendor/dolby ]; then
    if [ -e /vendor/bin/hw/vendor.dolby.hardware.dms@2.0-service ] || [ -e /system_ext/bin/hw/vendor.dolby.dms.service ]; then echo '还有别的杜比服务，保留它的数据'
    else rm -rf /data/vendor/dolby; echo '已删除杜比数据库'; fi
fi
if [ -z "$fail" ]; then rm -f "$0"; rm -rf "$W"; exit 0; fi
try=$(($(cat "$W/try" 2>/dev/null || echo 0) + 1)); echo "$try" > "$W/try"
[ "$try" -lt 3 ] || { echo '试了 3 次，不再重试'; rm -f "$0"; }
