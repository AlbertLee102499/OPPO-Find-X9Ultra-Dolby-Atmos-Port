#!/bin/bash
# 在电脑上模拟杜比清理包：刷入 → 重启 → 收尾。用法：bash tests/cleanup.sh
HERE=$(cd "$(dirname "$0")/.." && pwd); T=$(mktemp -d); trap 'rm -rf "$T"' EXIT
python3 "$HERE/cleaner/build.py" >/dev/null; ZIP=$(ls -t "$HERE"/dist/dolby_cleanup-*.zip | head -1)
ID=dolby_pjz110_fix; pass=0; fail=0; no=0; mkdir "$T/bin"
cat > "$T/bin/pm" <<'E'
#!/bin/bash
# app: 空 / user（普通应用）/ system（带系统底包）；fx: on / off
[ ! -e "$ROOT/pm_dead" ] || exit 1
echo "$*" >> "$ROOT/pmlog"; app=$(cat "$ROOT/app" 2>/dev/null); fx=$(cat "$ROOT/fx")
case "$*" in
  'path android') echo package:/system/framework/framework-res.apk ;;
  'list packages -3 org.lunaris.dolby') [ "$app" != user ] || echo package:org.lunaris.dolby ;;
  'list packages -s org.lunaris.dolby') [ "$app" != system ] || echo package:org.lunaris.dolby ;;
  'list packages -e com.oplus.audio.effectcenter') [ "$fx" != on ] || echo package:com.oplus.audio.effectcenter ;;
  'list packages com.oplus.audio.effectcenter') echo package:com.oplus.audio.effectcenter ;;
  'uninstall org.lunaris.dolby') [ -e "$ROOT/no_uninstall" ] || rm -f "$ROOT/app" ;;
  enable*) [ -e "$ROOT/no_enable" ] || echo on > "$ROOT/fx" ;;
esac
E
printf '#!/bin/bash\n[ "$1" != sys.boot_completed ] || echo 1\n' > "$T/bin/getprop"
printf '#!/bin/bash\nexit 0\n' > "$T/bin/sleep"; cp "$T/bin/sleep" "$T/bin/sync"
cat > "$T/app_process" <<'E'
#!/bin/bash
echo "${@: -1}" >> "$ROOT/spklog"
[ -e "$ROOT/no_spk" ] || case "${@: -1}" in on) echo on ;; all-on) echo 'enabled=true' ;; esac
E
/usr/bin/chmod +x "$T"/bin/* "$T/app_process"; export PATH="$T/bin:$PATH"
fresh() { no=$((no+1)); export ROOT="$T/r$no"; A="$ROOT/data/adb"; D="$A/modules/$ID"; E="$ROOT/metadata/vold/ksu/$ID"; N="$A/boot-completed.d/dolby-cleanup.sh"
  mkdir -p "$A/modules" "$ROOT/proc/sys/kernel/random" "$ROOT/sdcard/Download" "$ROOT/system_ext/lib64" "$ROOT/data/vendor" "$ROOT/data/local/tmp" "$ROOT/data/oplus/multimedia" "$ROOT/vendor/bin/hw"
  echo on > "$ROOT/fx"; echo b0 > "$ROOT/proc/sys/kernel/random/boot_id"; }
full() { # 装着模块、什么都用过
  mkdir -p "$D/.runtime" "$D/enhance/.policy_state" "$E" "$A/$ID/logs" "$A/boot-completed.d" "$A/modules_update/$ID" "$ROOT/data/vendor/dolby"
  printf 'id=%s\nversion=2.0.2\n' $ID > "$D/module.prop"; echo log > "$D/.runtime/service.log"; echo err > "$A/$ID/logs/errors.log"
  touch "$D/.runtime/audioeffectcenter-disabled-by-module" "$A/boot-completed.d/$ID-oplus.sh" "$A/$ID/spatial-off-by-module" "$A/$ID/speaker-spatial-off" "$D/enhance/.policy_state/meta_cloud" "$ROOT/data/oplus/multimedia/Meta_Audio_Policy_Online.xml" "$ROOT/system_ext/lib64/a_dolby.so" "$ROOT/data/local/tmp/dolby_spk.dex"
  echo off > "$ROOT/fx"; echo system > "$ROOT/app"; }
flash() { rm -rf "$ROOT/new"; mkdir "$ROOT/new"; unzip -qo "$ZIP" -d "$ROOT/new"
  sed -i -E "s#/(data|metadata|proc|sdcard|system_ext|vendor)/#$ROOT/\1/#g; s#/system/bin/app_process#$T/app_process#" "$ROOT/new/clean.sh" "$ROOT/new/finish.sh"
  sed -i "s#$ROOT/data$ROOT/vendor/#$ROOT/data/vendor/#g" "$ROOT/new/clean.sh" "$ROOT/new/finish.sh"
  ( MODPATH="$ROOT/new" KSU=true; abort() { echo "$1"; exit 1; }; ui_print() { echo "$1"; }; . "$ROOT/new/customize.sh" ) > "$ROOT/out" 2>&1; }
reboot() { echo "b$RANDOM$RANDOM" > "$ROOT/proc/sys/kernel/random/boot_id"; rm -f "$ROOT/system_ext/lib64/"*
  [ ! -e "$D/remove" ] || [ -n "$1" ] || rm -rf "$D"; [ "$(cat "$ROOT/app" 2>/dev/null)" != system ] || [ -e "$ROOT/keep_base" ] || echo user > "$ROOT/app"
  [ ! -e "$N" ] || bash "$N"; }
traces() { find "$A" "$ROOT/metadata" "$ROOT/data/vendor" "$ROOT/data/local" "$ROOT/data/oplus" \( -name "*$ID*" -o -name '*dolby*' -o -name 'Meta_Audio*' \) 2>/dev/null; }
ok() { if eval "$2"; then pass=$((pass+1)); echo "通过  $1"; else fail=$((fail+1)); echo "失败  $1  [$2]"; sed 's/^/      /' "$ROOT/out"; traces; cat "$A/dolby-cleanup/finish.log" 2>/dev/null; fi; }

fresh; full; flash
ok '刷入：标记卸载，删掉没装完的更新，早期检查先停手' '[ -e "$D/remove" ] && [ ! -e "$A/modules_update/$ID" ] && [ -s "$E/blocked" ] && [ -x "$N" ]'
ok '刷入：音效中心马上恢复' '[ "$(cat "$ROOT/fx")" = on ] && [ ! -e "$A/boot-completed.d/$ID-oplus.sh" ]'
ok '刷入：旧日志和记录存到下载目录' 'tar -tzf "$ROOT"/sdcard/Download/*.tar.gz | grep -q errors.log && tar -tzf "$ROOT"/sdcard/Download/*.tar.gz | grep -q service.log && grep -q "清理完成" "$ROOT"/sdcard/Download/*.txt'
ok '刷入：底包还挂着时不卸 App，数据库也不动' '[ "$(cat "$ROOT/app")" = system ] && ! grep -q "^uninstall" "$ROOT/pmlog" && [ -d "$ROOT/data/vendor/dolby" ]'
ok '刷入：说明“安装失败”是正常的，脚本没有报错' 'grep -q "是正常的" "$ROOT/out" && grep -q "请重启" "$ROOT/out" && ! grep -qiE "syntax|not found|No such|line [0-9]" "$ROOT/out"'
bash "$N"
ok '没重启时收尾脚本不动手' '[ -d "$D" ] && [ -x "$N" ]'
reboot
ok '重启后：App 卸载，空间音频打开，一点不剩，收尾脚本也删掉' '[ ! -e "$ROOT/app" ] && grep -qx on "$ROOT/spklog" && grep -qx all-on "$ROOT/spklog" && [ -z "$(traces)" ]'
rm -f "$ROOT"/sdcard/Download/*; flash
ok '再刷一次：没有残留，也不留下东西' 'grep -q "没有发现本模块的残留" "$ROOT/out" && [ -z "$(traces)" ]'

fresh; full; flash; reboot stuck
ok 'KernelSU 没删掉模块目录：收尾时删' '[ -z "$(traces)" ]'
fresh; full; flash; rm -f "$D/remove"; reboot
ok '清理后没重启又装了模块：不动新装的' '[ -f "$D/module.prop" ] && [ -d "$ROOT/data/vendor/dolby" ] && [ -e "$ROOT/app" ] && [ ! -e "$N" ] && [ ! -e "$A/dolby-cleanup" ] && [ -e "$A/$ID/spatial-off-by-module" ]'
fresh; full; flash; touch "$ROOT/no_uninstall" "$ROOT/no_spk"; reboot
ok '收尾没做完：留着下次再试，记下原因' '[ -x "$N" ] && grep -q "App 没卸成" "$A/dolby-cleanup/finish.log" && grep -q "空间音频开关没恢复" "$A/dolby-cleanup/finish.log"'
rm -f "$ROOT/no_uninstall" "$ROOT/no_spk"; reboot
ok '下次开机补完' '[ ! -e "$ROOT/app" ] && [ -z "$(traces)" ]'
fresh; full; touch "$ROOT/no_enable"; flash; reboot; reboot; two=$([ -e "$N" ] && echo 1); reboot; three=$([ -e "$N" ] || echo 1); flash
ok '一直做不完：3 次后停手，再刷能看到原因' '[ "$two$three" = 11 ] && grep -q "音效中心没恢复" "$ROOT/out"'
fresh; full; touch "$ROOT/pm_dead"; flash; reboot
ok '包管理没响应：不当成已完成' '[ -x "$N" ] && [ -e "$ROOT/app" ]'

fresh; mkdir -p "$E"; echo user > "$ROOT/app"; flash
ok '模块目录已经没了：早期文件和 App 当场清掉，不用收尾' '[ -z "$(traces)" ] && [ ! -e "$ROOT/app" ]'
fresh; echo off > "$ROOT/fx"; flash
ok '自己停用的音效中心不动' '[ "$(cat "$ROOT/fx")" = off ]'
fresh; O="$A/modules/other_dolby"; mkdir -p "$O/system/system_ext/lib64" "$ROOT/data/vendor/dolby"; echo version=1 > "$O/module.prop"; touch "$O/system/system_ext/lib64/x_dolby.so" "$ROOT/system_ext/lib64/x_dolby.so" "$ROOT/vendor/bin/hw/vendor.dolby.hardware.dms@2.0-service"; echo system > "$ROOT/app"; touch "$ROOT/keep_base"; flash
ok '别的杜比模块：点名，不动它' 'grep -q "冲突来自" "$ROOT/out" && grep -q "没有动它们： other_dolby" "$ROOT/out" && [ ! -e "$O/remove" ]'
reboot
ok '别的杜比模块：重启后它的 App 和数据都还在' '[ -e "$ROOT/app" ] && [ -d "$ROOT/data/vendor/dolby" ] && [ -d "$O" ] && [ ! -e "$N" ]'
echo "合计：通过 $pass，失败 $fail"; [ "$fail" = 0 ]
