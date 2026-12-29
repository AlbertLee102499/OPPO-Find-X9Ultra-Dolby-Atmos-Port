# 第一步：刷入时运行，由 customize.sh 引入。能马上清的马上清；正挂在系统里的等重启，由 finish.sh 收尾。
# 只动本模块自己的东西，别的模块只报名字。
ID=dolby_pjz110_fix
APP=org.lunaris.dolby
FX=com.oplus.audio.effectcenter
M=/data/adb/modules/$ID
S=/data/adb/$ID                                   # 出错存档和记号
GUARD=/data/adb/boot-completed.d/$ID-oplus.sh     # 停用音效中心时放的恢复脚本
W=/data/adb/dolby-cleanup
NEXT=/data/adb/boot-completed.d/dolby-cleanup.sh
DOWN=/sdcard/Download
run_pm() { timeout 20 pm "$@" </dev/null 2>/dev/null; }
listed() { run_pm list packages "$1" "$2" | grep -Fqx "package:$2"; }
later=

say '== 清理前的情况'
say "机型 $(getprop ro.product.model)，系统 $(getprop ro.build.display.id)"
say "元模块 $(readlink -f /data/adb/metamodule 2>/dev/null || echo 无)"
others=
for d in /data/adb/modules/*/; do
    [ -f "$d/module.prop" ] || continue
    n=${d%/}; n=${n##*/}; st=
    [ ! -e "$d/disable" ] || st='（已停用）'
    [ ! -e "$d/remove" ] || st='（等重启卸载）'
    if [ "$n" != "$ID" ] && [ -n "$(find "$d" \( -name '*_dolby.so' -o -name 'vendor.dolby*' -o -name 'dolbycodec*' -o -name 'LunarisDolby*' \) 2>/dev/null | head -n 1)" ]; then
        others="$others $n"; st="$st ← 也带杜比文件"
    fi
    say "  $n $(sed -n 's/^version=//p' "$d/module.prop" | head -n 1)$st"
done
if [ -s "$W/finish.log" ]; then say '上次收尾的记录：'; say "$(cat "$W/finish.log")"; fi
left=$(ls /system_ext/lib64/*_dolby.so 2>/dev/null | wc -l); left=$((left))
say "系统里现在有 $left 个杜比库"

# 日志先存一份再删，方便查原因
set --
for f in "$M/.runtime" "$M/config.conf" "$M/enhance/enhance.log" "$S/logs" /metadata/vold/ksu/$ID /metadata/watchdog/ksu/$ID /metadata/ksu/$ID; do
    [ ! -e "$f" ] || set -- "$@" "$f"
done
save="$DOWN/dolby_cleanup_$(date +%m%d_%H%M%S)"
if [ "$#" -gt 0 ] && [ -d "$DOWN" ]; then
    if tar -czf "$save.tar.gz" "$@" 2>/dev/null; then say "旧日志已存到 下载/${save##*/}.tar.gz"
    else rm -f "$save.tar.gz"; say '旧日志没存成，继续清理'; fi
fi

say '== 开始清理'
found=
mkdir -p "$W"
# 由本模块停用的才恢复；你自己停用的不动
if [ -e "$M/.runtime/audioeffectcenter-disabled-by-module" ] || [ -e "$GUARD" ]; then
    found=1; run_pm enable --user 0 "$FX" >/dev/null
    if listed -e "$FX"; then say '- 已恢复 OPLUS 音效中心'; rm -f "$GUARD" "$M/.runtime/audioeffectcenter-disabled-by-module"
    else touch "$W/fx"; later=1; say '- OPLUS 音效中心重启后再恢复'; fi
fi
# 由本模块关掉的空间音频，重启后打开（现在开，还在运行的模块会再关掉）
[ ! -e "$S/spatial-off-by-module" ] || { touch "$W/spat"; found=1; later=1; }
[ ! -e "$S/speaker-spatial-off" ] || { touch "$W/spk"; found=1; later=1; }
# ColorOS 音乐增强放的替身策略文件
[ ! -e "$M/enhance/.policy_state/meta_cloud" ] || { touch "$W/meta"; found=1; later=1; }

if [ -e "/data/adb/modules_update/$ID" ]; then
    found=1; rm -rf "/data/adb/modules_update/$ID"; say '- 已删除没装完的更新'
fi
if [ -d "$M" ]; then
    found=1; later=1; touch "$M/remove"; say '- 模块已标记卸载，重启后删除'
fi
for p in /metadata/vold/ksu/$ID /metadata/watchdog/ksu/$ID /metadata/ksu/$ID; do
    [ -d "$p" ] && [ ! -L "$p" ] || continue
    found=1
    # 模块还在：启动配置下次开机还会用到这里，先让它什么都不做，重启后再删
    if [ -d "$M" ]; then echo '正在清理' > "$p/blocked"
    else rm -rf "$p"; say "- 已删除早期文件 $p"; fi
done
sync
if listed -3 "$APP"; then
    found=1; run_pm uninstall "$APP" >/dev/null
    if listed -3 "$APP"; then later=1; say '- 杜比 App 没卸成，重启后再试'; else say '- 已卸载杜比 App'; fi
elif listed -s "$APP"; then
    # 系统底包还挂着，现在卸只会退回底包
    later=1; [ -n "$others" ] || found=1; say '- 杜比 App 重启后再卸载'
fi
if [ -e "$S" ]; then found=1; rm -rf "$S"; say '- 已删除出错存档'; fi
rm -rf /data/local/tmp/dolby-app.* /data/local/tmp/dolby_spk.dex
[ ! -e /data/vendor/dolby ] || { later=1; [ -n "$others" ] || found=1; }

if [ -n "$later" ]; then
    cp "$MODPATH/spk.dex" "$W/spk.dex" && cat /proc/sys/kernel/random/boot_id > "$W/boot" && mkdir -p "${NEXT%/*}" &&
        cp "$MODPATH/finish.sh" "$NEXT" && chmod 0755 "$NEXT" || say '! 收尾脚本没放好：重启后请再刷一次这个包'
    chmod 0644 "$W/spk.dex" 2>/dev/null
else
    rm -rf "$W"; rm -f "$NEXT"
fi

if [ -n "$others" ]; then
    say "! 这些模块也带杜比文件，没有动它们：$others"
    say '  要装本模块的话，请先在 KernelSU 里卸载它们'
elif [ "$left" -gt 0 ] && [ ! -d "$M" ]; then
    say '! 系统里还挂着杜比库，但找不到是哪个模块放的，重启后应该会消失'
    found=1
fi
if [ -n "$found" ]; then RESULT='清理完成，请重启。开机一两分钟后自动收尾，再重装模块'
elif [ -n "$others" ]; then RESULT='没有本模块的残留，冲突来自上面列出的模块'
else RESULT='没有发现本模块的残留'; fi
say "== $RESULT"
if [ -d "$DOWN" ] && cp "$REPORT" "$save.txt" 2>/dev/null; then ui_print "记录存到了 下载/${save##*/}.txt"; fi
