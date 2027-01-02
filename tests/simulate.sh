#!/bin/bash
# 在电脑上模拟开机，验证保护逻辑。不连手机。用法：bash tests/simulate.sh
# 在 Windows 上会自动转到 WSL 里跑，快很多；想留在 Git Bash 里跑：NO_WSL=1 bash tests/simulate.sh
HERE=$(cd "$(dirname "$0")/.." && pwd)
if [ -n "$MSYSTEM" ] && [ -z "$NO_WSL" ] && MSYS_NO_PATHCONV=1 wsl.exe -e test -x /usr/bin/unzip 2>/dev/null; then
  MSYS_NO_PATHCONV=1 exec wsl.exe -e bash -c 'exec bash "$0" 2>&1' "/mnt$HERE/tests/simulate.sh"
fi
SECONDS=0
W=$(mktemp -d)
trap 'rm -rf "$W"' EXIT
ZIP=${ZIP:-$(ls -t "$HERE"/dist/dolby_x9ultra-*.zip | grep -v -- -dsee | head -1)}
echo "测试 ${ZIP##*/}"
pass=0
fail=0
mkdir -p "$W/bin"
cat > "$W/bin/getprop" <<'E'
#!/bin/bash
sed -n "s|^$1=||p" "$ROOT/props" | head -1
E
cat > "$W/bin/chcon" <<'E'
#!/bin/bash
[ -e "$ROOT/fail_chcon" ] && exit 1
l=$1; shift
for f; do echo "$f|$l" >> "$ROOT/labels"; done
E
cat > "$W/bin/stat" <<'E'
#!/bin/bash
if [ "$1" = -c ] && [[ "$2" == *%C* ]]; then
  fmt=$2; shift 2; rc=0
  for f; do
    l=$(awk -F'|' -v p="$f" '$1==p{l=$2} END{print l}' "$ROOT/labels")
    if [ "$fmt" = %C ]; then echo "$l"; else /usr/bin/stat -c "${fmt//%C/$l}" "$f" || rc=1; fi
  done
  exit $rc
fi
exec /usr/bin/stat "$@"
E
cat > "$W/bin/mount" <<'E'
#!/bin/bash
if [ "$2" = bind ]; then
  c=$(cat "$ROOT/bindcount" 2>/dev/null || echo 0)
  c=$((c+1))
  echo $c > "$ROOT/bindcount"
  [ "$(cat "$ROOT/fail_bind" 2>/dev/null)" = $c ] && exit 1
  cp "$4" "$4.stock"
  cat "$3" > "$4"
  echo "$4|$(stat -c %C "$3")" >> "$ROOT/labels"
  echo "1 2 0:1 $3 $4 rw" >> "$ROOT/proc/1/mountinfo"
fi
exit 0
E
cat > "$W/bin/umount" <<'E'
#!/bin/bash
[ "$1" = -l ] && lazy=1 && shift
if [ -d "$1" ]; then rm -rf "$1"; mkdir -p "$1"; exit 0; fi
[ -e "$ROOT/fail_umount" ] && exit 1
if [ -f "$1.stock" ]; then
  cat "$1.stock" > "$1"; rm -f "$1.stock"
  grep -vF " $1 " "$ROOT/proc/1/mountinfo" > "$ROOT/mi"; cat "$ROOT/mi" > "$ROOT/proc/1/mountinfo"
fi
E
cat > "$W/nm" <<'E'
#!/bin/bash
[ -e "$ROOT/fail_nm" ] && [ "$1" = rule ] && exit 1
[ "$1 $2" != "uid list" ] || cat "$ROOT/uids" 2>/dev/null
[ "$1" = rule ] || exit 0
op=$2; shift 2
db="$ROOT/rules"
touch "$db"
[ "$op" != list ] || { cat "$db"; exit 0; }
[ "$op" != add ] || [ ! -e "$ROOT/fail_global" ] || case "$1" in --uid*) ;; *) echo 'nm: refused'; exit 1 ;; esac
[ ! -e "$ROOT/fail_uid" ] || case "$1" in --uid*) exit 1 ;; esac
case "$1" in --uid*) [ "$(sed -n 's/^versionCode=//p' "${0%/*}/../module.prop")" -ge 875 ] || exit 2 ;; esac   # 旧版不认识
suffix=
case "$1" in
  --uid-range|--uid) suffix=" [UID: $2]"; shift 2 ;;
esac
echo "$op $# $suffix" >> "$ROOT/calls"
while [ $# -gt 0 ]; do
  t=$1; shift
  [[ "$t" == "$ROOT/"* ]] || exit 2
  if [ "$op" = del ]; then
    awk -v t="$t" -v s="$suffix" '$1==t && substr($0,length($1)+length($3)+5)==s {next} 1' "$db" > "$db.tmp"
    cmp -s "$db" "$db.tmp" && continue
    mv "$db.tmp" "$db"
    [[ "$suffix" == "" || "$suffix" == " [UID: 0-9999]" ]] || continue
    if [ -e "$t.nmorig" ]; then mv "$t.nmorig" "$t"; else rm -f "$t"; fi
    continue
  fi
  r=$1; shift
  [ -f "$r" ] || exit 1
  echo "$t -> $r$suffix" >> "$db"
  [[ "$suffix" == "" || "$suffix" == " [UID: 0-9999]" ]] || continue
  grep -qF " $t " "$ROOT/proc/1/mountinfo" && echo "$t" >> "$ROOT/orphans"
  mkdir -p "$(dirname "$t")"
  [ ! -e "$t" ] || cp "$t" "$t.nmorig"
  if [ -e "$ROOT/nm_wrong" ]; then echo wrong > "$t"; else cp "$r" "$t"; fi
  echo "$t|$(stat -c %C "$r")" >> "$ROOT/labels"
done
exit 0
E
cat > "$W/busybox" <<'E'
#!/bin/bash
case "$1" in
  timeout) shift; while [ "${1#-}" != "$1" ]; do shift 2; done; shift; exec "$@" ;;
  *) exec "$@" ;;
esac
E
cat > "$W/bin/pm" <<'E'
#!/bin/bash
[ -e "$ROOT/fail_pm" ] && exit 1
echo "$*" >> "$ROOT/pmlog"
state=$(cat "$ROOT/center")
case "$1" in
  path)
    case "${@: -1}" in
      android) echo package:/system/framework/framework-res.apk ;;
      org.lunaris.dolby) [ -f "$ROOT/app" ] && echo "package:$(cat "$ROOT/app")" ;;
    esac ;;
  list)
    case " $* " in *' -d '*) want=disabled ;; *' -e '*) want=enabled ;; *) want=$state ;; esac
    [ "$state" = absent ] || [ "$state" != "$want" ] || echo package:com.oplus.audio.effectcenter ;;
  disable-user) [ -e "$ROOT/fail_disable" ] && exit 1; echo disabled > "$ROOT/center" ;;
  enable) echo enabled > "$ROOT/center" ;;
  uninstall) rm -f "$ROOT/app" ;;
  install) # 真的安装脚本才会走到这里
    filter=verify
    case " $* " in *' --dexopt-compiler-filter '*)
      [ ! -e "$ROOT/old_pm" ] || { printf "Exception occurred while executing 'install':\njava.lang.IllegalArgumentException: Unknown option --dexopt-compiler-filter\n"; exit 255; }
      [ -e "$ROOT/skip_dexopt" ] || filter=speed ;;
    esac
    [ ! -e "$ROOT/conflict" ] || { echo 'Failure [INSTALL_FAILED_UPDATE_INCOMPATIBLE: signatures do not match]'; exit 1; }
    mkdir -p "$ROOT/data/app/new"; cp "${@: -1}" "$ROOT/data/app/new/base.apk"; echo "$ROOT/data/app/new/base.apk" > "$ROOT/app"
    echo "      arm64: [status=$filter] [reason=install] [primary-abi]" > "$ROOT/dump.package"
    echo Success ;;
esac
E
cat > "$W/bin/pidof" <<'E'
#!/bin/bash
cat "$ROOT/pid.$1" 2>/dev/null
E
cat > "$W/bin/readlink" <<'E'
#!/bin/bash
case "$2" in */data/adb/metamodule) cat "$ROOT/metamodule" ;; *) echo "$2" ;; esac
E
for c in chown chmod sync restorecon; do printf '#!/bin/bash\nexit 0\n' > "$W/bin/$c"; done
cat > "$W/bin/sleep" <<'E'
#!/bin/bash
[ ! -e "$ROOT/on_sleep" ] || bash "$ROOT/on_sleep" "$1"   # 模拟等待期间发生的事
case "$1" in 0.*) /usr/bin/sleep "$1" ;; esac   # 等后台日志的，真等
exit 0
E
cat > "$W/bin/setprop" <<'E'
#!/bin/bash
echo "$*" >> "$ROOT/setprops"
sed -i "/^$1=/d" "$ROOT/props"
case "$1" in ctl.*) ;; *) echo "$1=$2" >> "$ROOT/props" ;; esac
E
cat > "$W/bin/dumpsys" <<'E'
#!/bin/bash
cat "$ROOT/dump.$1" 2>/dev/null
E
cat > "$W/bin/cmd" <<'E'
#!/bin/bash
echo "$*" >> "$ROOT/cmdlog"
[ "$1 $2" = 'package compile' ] || exit 0
[ -e "$ROOT/fail_compile" ] && { echo 'Failure: dex2oat'; exit 1; }
[ -e "$ROOT/no_status" ] || echo '      arm64: [status=speed] [reason=cmdline] [primary-abi]' > "$ROOT/dump.package"
echo Success
E
cat > "$W/bin/logcat" <<'E'
#!/bin/bash
echo "$*" >> "$ROOT/logcat.args"
case " $* " in *' OplusSpatEffect_AIDL:D '*) # 空间音频日志：放完一遍就结束
  if [ -e "$ROOT/spat.txt" ]; then
    mv "$ROOT/spat.txt" "$ROOT/spat.done"
    while IFS= read -r l; do
      case "$l" in WAIT*) /usr/bin/sleep "${l#WAIT}" ;; *) echo "$l" ;; esac
    done < "$ROOT/spat.done"
  fi
  exit ;;
esac
case " $* " in *' -s DolbyField:I '*) # 杜比核心：-d 是翻旧的；不带 -d 时，属性变了才回一行
  case " $* " in *' -d '*) cat "$ROOT/field.old" 2>/dev/null; exit ;; esac
  [ -e "$ROOT/field.play" ] || exit
  for i in 1 2 3 4 5 6 7 8 9 10; do
    if grep -q '^debug.mio.dolby.field=[0-9]' "$ROOT/props"; then cat "$ROOT/field.play"; exit; fi
    /usr/bin/sleep 0.1
  done
  exit ;;
esac
case " $* " in *' -s AudioMixer '*) # 游戏杜比自检：边放边收，不能用 -d
  case " $* " in *' -d '*) exit ;; esac
  echo $$ > "$ROOT/live.pid"
  while IFS= read -r l; do
    case "$l" in WAIT*) /usr/bin/sleep "${l#WAIT}" ;; *) echo "$l" ;; esac
  done < "$ROOT/atmos.txt"
  exec /usr/bin/sleep 30 ;;
esac
case " $* " in *' -d '*)
  echo '12-03 00:34:28.1 1 1 D CCodec  : allocate(c2.dolby.ac4.decoder)'
  echo '12-03 00:34:28.2 1 1 D CCodec  : Notification abc' ;;
esac
E
cat > "$W/bin/dmesg" <<'E'
#!/bin/bash
echo "[ 1.0] init: Service 'mio-dolby-codec' (pid 1) received SIGBUS"
echo "[ 1.1] init: Service 'media' (pid 5) received signal 9"
echo "[ 1.2] init: Service 'mediadrm' (pid 6) exited"
E
cat > "$W/bin/reboot" <<'E'
#!/bin/bash
echo reboot >> "$ROOT/reboots"
E
/usr/bin/chmod +x "$W"/bin/* "$W/nm" "$W/busybox"
export PATH="$W/bin:$PATH"

TPL="$W/tpl"
mkdir -p "$TPL"
unzip -qo "$ZIP" -d "$TPL"
rm -rf "$TPL/system"
MAN1=system_ext/etc/vintf/manifest.xml
MAN2=vendor/etc/vintf/manifest/android.hardware.drm-service.clearkey.xml
h() { sha256sum < "$1" | cut -d' ' -f1; }
no=0
new() { # 一台刚装好模块的手机
  no=$((no+1))
  export ROOT="$W/r$no"
  D="$ROOT/data/adb/modules/dolby_pjz110_fix"
  P="$ROOT/metadata/vold/ksu/dolby_pjz110_fix"
  NM="$ROOT/data/adb/modules/nomount"
  mkdir -p "$D" "$P" "$ROOT/dev" "$ROOT/proc/1" "$ROOT/data/adb/ksu/bin" "$ROOT/odm/etc" "$ROOT/vendor/etc/audio/sku_canoe" "$ROOT/proc/sys/kernel/random" "$ROOT/data/vendor" "$ROOT/data/adb/nomount" "$NM/bin" "$ROOT/system_ext/etc/vintf" "$ROOT/vendor/etc/vintf/manifest"
  cp -R "$TPL/." "$D/"
  for f in "$D"/*.sh "$D"/early/*.sh "$D"/bindmap/bin/nm; do
    sed -i -E "s#/(data|metadata|proc)/#$ROOT/\1/#g; s#^L=/system/#L=$ROOT/system/#; s#^AF=/system/#AF=$ROOT/system/#; s#^GX=/system_ext/#GX=$ROOT/system_ext/#; s#/vendor/etc/media_codecs#$ROOT/vendor/etc/media_codecs#g; s#\"/[\$]VC\"#\"$ROOT/\$VC\"#g; s#t=\"/[\$]1\"#t=\"$ROOT/\$1\"#; s#=/dev/\.#=$ROOT/dev/.#; s#/system/bin/sh #bash #g; s#/odm/etc/#$ROOT/odm/etc/#g; s#=/odm/lib64/#=$ROOT/odm/lib64/#g; s#=/data/adb/ksu/bin/resetprop#=$ROOT/data/adb/ksu/bin/resetprop#; s#/vendor/etc/audio/#$ROOT/vendor/etc/audio/#g; s#-d /metadata ]#-d $ROOT/metadata ]#; s#/system_ext/lib64/libopl#$ROOT/system_ext/lib64/libopl#g; s#/system/lib64/libmediaplayer#$ROOT/system/lib64/libmediaplayer#g" "$f"
  done
  : > "$ROOT/proc/1/mountinfo"
  : > "$ROOT/labels"
  echo enabled > "$ROOT/center"
  echo /system_ext/priv-app/LunarisDolby.apk > "$ROOT/app"
  cp "$W/busybox" "$ROOT/data/adb/ksu/bin/busybox"
  head -n 8 "$D/files.tsv" > "$D/f.n" && mv "$D/f.n" "$D/files.tsv" # 只留几条，加快测试
  for f in "$D/early/vintf.tsv" "$D/files.tsv"; do
    awk -F'\t' -v OFS='\t' -v r="$ROOT" '{$2=r $2} 1' "$f" > "$f.n"
    mv "$f.n" "$f"
  done
  echo stock1 > "$ROOT/$MAN1"
  echo stock2 > "$ROOT/$MAN2"
  awk -F'\t' -v OFS='\t' -v a="$(h "$ROOT/$MAN1")" -v b="$(h "$ROOT/$MAN2")" 'NR==1{$3=a} NR==2{$3=b} 1' "$D/early/vintf.tsv" > "$D/v"
  mv "$D/v" "$D/early/vintf.tsv"
  cp -R "$D/early/." "$P/"
  cp "$D/files.tsv" "$P/"
  echo "$P" > "$D/preinit-path"
  # 沙盒里的早期目录路径更长，让 preinit_dir 直接返回它
  printf 'preinit_dir() { echo "%s"; }\n' "$P" >> "$D/common.sh"
  touch "$D/skip_mount"; chmod() { /usr/bin/chmod "$@"; }; chmod 755 "$D/bindmap/bin/nm"
  while IFS=$'\t' read -r s t n l; do
    mkdir -p "$D/$(dirname "$s")"
    truncate -s "$n" "$D/$s"
  done < "$D/files.tsv"
  printf 'WANT_MODEL=PMA120\nWANT_SDK=37\nWANT_FINGERPRINT=fp1\n' > "$P/build.conf"
  printf 'ro.bootmode=reboot\nro.product.model=PMA120\nro.build.version.sdk=37\nro.build.fingerprint=fp1\n' > "$ROOT/props"
  echo versionCode=875 > "$NM/module.prop"   # 能按 UID 限定规则的最低版本；更旧的见“旧版 NoMount”几项
  cp "$W/nm" "$NM/bin/nm"
  echo "$NM" > "$ROOT/metamodule"
}
start_boot() { # 重启后，内存里的替换和 NoMount 规则都会消失
  no=$((no+1))
  : > "$ROOT/rules"
  echo "boot$no" > "$ROOT/proc/sys/kernel/random/boot_id"
  echo 1.0 > "$ROOT/proc/uptime"
  rm -rf "$ROOT/dev/.mio_dolby" "$ROOT/bindcount" "$ROOT/reboots" "$ROOT/vendor/lib64" "$ROOT/system_ext/lib64" "$ROOT/vendor/bin" "$ROOT/system_ext/bin"
  for m in "$ROOT/$MAN1" "$ROOT/$MAN2"; do
    for x in stock nmorig; do [ ! -f "$m.$x" ] || { cat "$m.$x" > "$m"; rm -f "$m.$x"; }; done
  done
  : > "$ROOT/proc/1/mountinfo"
  : > "$ROOT/labels"
  # 正常开机：init 加载了模块的启动配置，认识早期检查这个服务
  sed -i '/^init\.svc\.mio-dolby-early=/d' "$ROOT/props" 2>/dev/null; echo init.svc.mio-dolby-early=stopped >> "$ROOT/props"
}
early() { bash "$P/early.sh"; }
pfd() { bash "$D/post-fs-data.sh"; }
gate() { bash "$P/gate.sh"; }
inject() { # 模拟元模块自己加载（没有 skip_mount 时）：旧版 NoMount、其他元模块
  [ -e "$D/skip_mount" ] && return
  while IFS=$'\t' read -r s t n l; do
    mkdir -p "${t%/*}"; cp "$D/$s" "$t"; echo "$t|$l" >> "$ROOT/labels"
  done < "$D/files.tsv"
}
bound() { [ "$(cat "$P/bound" 2>/dev/null)" = "$(cat "$ROOT/proc/sys/kernel/random/boot_id")" ]; }
mounts() { wc -l < "$ROOT/proc/1/mountinfo"; }
ours() { for i in 1 2; do [ "$(h "$(sed -n ${i}p "$P/vintf.tsv" | cut -f2)")" = "$(sed -n ${i}p "$P/vintf.tsv" | cut -f4)" ] || return 1; done; }
stock() { [ "$(cat "$ROOT/$MAN1")" = stock1 ] && [ "$(cat "$ROOT/$MAN2")" = stock2 ]; }
ok() {
  if eval "$2"; then
    pass=$((pass+1)); echo "通过  $1"
  else
    fail=$((fail+1)); echo "失败  $1   [$2]"
    tail -n 3 "$P"/*.log "$D"/.runtime/*.log 2>/dev/null | sed 's/^/        /'
  fi
}
good_service() {
  [ -e "$W/install-app.$no" ] || cp "$D/install-app.sh" "$W/install-app.$no"   # 真的安装脚本留一份
  real=$W/install-app.$no
  for i in 77 88; do
    mkdir -p "$ROOT/proc/$i"
    echo "$i (x y) S 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1671 0" > "$ROOT/proc/$i/stat"
  done
  echo ro.boottime.mio-dolby-codec=16715137181 >> "$ROOT/props"
  for s in vendor.audio-hal-aidl audioserver; do
    printf 'init.svc_debug_pid.%s=77\nro.boottime.%s=16715137181\n' "$s" "$s" >> "$ROOT/props"
  done
  printf 'sys.boot_completed=1\ninit.svc.mio-dolby-codec=running\ninit.svc_debug_pid.mio-dolby-codec=88\n' >> "$ROOT/props"
  printf '%s\n' 'echo run >> "$ROOT/installs"' '[ -e "$ROOT/fail_install" ] && exit 1' 'echo "$ROOT/data/app/x/base.apk" > "$ROOT/app"' '[ -s "$ROOT/dump.package" ] || [ -e "$ROOT/no_status" ] || echo "      arm64: [status=verify] [reason=install] [primary-abi]" > "$ROOT/dump.package"' > "$D/install-app.sh"
}

new; start_boot; early; pfd; gate
ok '正常开机：清单已替换' 'bound && ! stock'
ok '正常开机：禁止元模块自动加载，静态文件只提交一次' '[ -e "$D/skip_mount" ] && [ "$(grep -Fxc "add 16  [UID: 0-9999]" "$ROOT/calls")" = 1 ] && [ "$(grep -Fc "[UID: 0-9999]" "$ROOT/rules")" = 10 ] && [ "$(wc -l < "$ROOT/rules")" = 10 ]'
ok '正常开机：启动前检查通过' 'grep -q GATE_OK "$P/gate.log" && [ ! -e "$ROOT/reboots" ]'
ok '开机：杜比服务启动之前，它存设置的目录已经建好' 'grep -qx DATA_OK "$P/gate.log" && [ -d "$ROOT/data/vendor/dolby" ] && grep -qxF "$ROOT/data/vendor/dolby|u:object_r:vendor_data_file:s0" "$ROOT/labels"'
ok '清单换接：内容是替换版，没有残留挂载' 'ours && [ "$(mounts)" = 0 ] && [ "$(grep -c "^SWAPPED" "$P/gate.log")" = 2 ]'
ok '清单换接：先卸挂载再加规则' '[ ! -e "$ROOT/orphans" ]'
ok '正常开机：内存目录已清理' '[ ! -e "$ROOT/dev/.mio_dolby" ]'
good_service; bash "$D/service.sh"
ok '正常开机：判定稳定并清零计数' 'grep -q STABLE "$D/.runtime/service.log" && [ ! -e "$P/boot_try" ] && [ ! -e "$P/blocked" ]'

ok '正常开机：状态写进模块说明' 'grep -qF "description=[已生效]" "$D/module.prop"'
ok '正常开机：打开 AC4 的 7.1.4 开关' 'grep -qx "debug.mio.dolby.ac4mc 12" "$ROOT/setprops" && grep -qx "AC4_MC 12" "$D/.runtime/service.log"'
ok '正常开机：AC4 IMS 默认原样双声道并开 2 档调音' 'grep -qx "debug.mio.dolby.ac4ims 0" "$ROOT/setprops" && grep -qx "debug.mio.dolby.ac4tune 2" "$ROOT/setprops" && grep -qx "AC4_TUNE 2" "$D/.runtime/service.log"'
ok '默认：不停用音效中心' '[ "$(cat "$ROOT/center")" = enabled ] && ! grep -q disable-user "$ROOT/pmlog"'
ok 'App：稳定后安装并记账' '[ "$(wc -l < "$ROOT/installs")" = 1 ] && [ -e "$D/.runtime/app-installed-by-module" ]'
compiles() { touch "$ROOT/cmdlog"; grep -cx 'package compile -m speed -f org.lunaris.dolby' "$ROOT/cmdlog"; }
ok 'App：装好后编译成本机代码，前后状态都记下来' '[ "$(compiles)" = 1 ] && grep -qx "编译前：verify" "$D/.runtime/app-compile.log" && grep -qx "编译后：speed" "$D/.runtime/app-compile.log" && grep -q "返回 0：Success" "$D/.runtime/app-compile.log"'
start_boot; early; pfd; gate; bash "$D/service.sh"
ok 'App：编译过就不再编译' '[ "$(compiles)" = 1 ]'
ok '第二次开机：同样正常，记账还在' 'ours && [ "$(mounts)" = 0 ] && grep -q STABLE "$D/.runtime/service.log" && [ -e "$D/.runtime/app-installed-by-module" ]'

# App 编译的几种意外：编译失败、系统查不到编译状态
new; start_boot; early; pfd; gate; good_service; touch "$ROOT/fail_compile"; bash "$D/service.sh"
ok 'App：没编译成不影响别的，照样判定稳定，原因记下来' 'grep -q STABLE "$D/.runtime/service.log" && [ -e "$D/.runtime/app-installed-by-module" ] && grep -q "Failure: dex2oat" "$D/.runtime/app-compile.log" && [ ! -e "$D/.runtime/app-compiled" ]'
rm -f "$ROOT/fail_compile"; start_boot; early; pfd; gate; bash "$D/service.sh"
ok 'App：上次没编译成，下次开机再试' '[ "$(compiles)" = 2 ] && grep -qx "编译后：speed" "$D/.runtime/app-compile.log"'
new; start_boot; early; pfd; gate; good_service; touch "$ROOT/no_status"; bash "$D/service.sh"; start_boot; early; pfd; gate; bash "$D/service.sh"
ok 'App：查不到编译状态时，同一个 APK 只编译一次' '[ "$(compiles)" = 1 ]'
echo "$ROOT/data/app/y/base.apk" > "$ROOT/app"; sed -i "s|data/app/x|data/app/y|" "$D/install-app.sh"; start_boot; early; pfd; gate; bash "$D/service.sh"
ok 'App：换了新的 APK 就重新编译' '[ "$(compiles)" = 2 ]'

# 真的安装脚本：安装时就编译好；系统不认识那个选项时照原来那样装，之后补编译
app_setup() {
  new; start_boot; early; pfd; gate; good_service; cp "$real" "$D/install-app.sh"
  mkdir -p "$D/system/system_ext/priv-app" "$ROOT/data/local/tmp"; echo 新版 > "$D/system/system_ext/priv-app/LunarisDolby.apk"
}
app_new() { cmp -s "$D/system/system_ext/priv-app/LunarisDolby.apk" "$ROOT/data/app/new/base.apk"; }
tries() { grep -c '^install ' "$ROOT/pmlog"; }
app_setup; bash "$D/service.sh"
ok 'App：安装时就编译好，不用再单独编译' 'grep -q STABLE "$D/.runtime/service.log" && app_new && [ "$(tries)" = 1 ] && grep -q "^install -r --dexopt-compiler-filter speed --user 0 .*/base.apk$" "$ROOT/pmlog" && grep -qx Success "$D/.runtime/app-install.log" && [ "$(compiles)" = 0 ] && [ -e "$D/.runtime/app-installed-by-module" ]'
start_boot; early; pfd; gate; bash "$D/service.sh"
ok 'App：下次开机不重装，也不编译' '[ "$(tries)" = 1 ] && [ "$(compiles)" = 0 ] && grep -q 相同 "$D/.runtime/app-install.log"'
app_setup; touch "$ROOT/old_pm"; bash "$D/service.sh"
ok 'App：系统不认识安装时编译的选项，照原来那样装，再补编译' 'app_new && [ "$(tries)" = 2 ] && grep -q "^install -r --user 0 .*/base.apk$" "$ROOT/pmlog" && grep -q "Unknown option" "$D/.runtime/app-install.log" && [ "$(compiles)" = 1 ] && grep -qx "编译后：speed" "$D/.runtime/app-compile.log"'
app_setup; touch "$ROOT/skip_dexopt"; bash "$D/service.sh"
ok 'App：系统认识选项但没编译，也会补编译' 'app_new && [ "$(tries)" = 1 ] && [ "$(compiles)" = 1 ]'
app_setup; touch "$ROOT/conflict"; bash "$D/service.sh"
ok 'App：签名冲突时停下，不换装法重试，不记账' '! app_new && [ "$(tries)" = 1 ] && grep -q INSTALL_FAILED_UPDATE_INCOMPATIBLE "$D/.runtime/app-install.log" && [ ! -e "$D/.runtime/app-installed-by-module" ] && grep -q STABLE "$D/.runtime/service.log"'
ok 'App：安装用的临时文件都删掉了' '[ -z "$(ls -A "$ROOT/data/local/tmp")" ]'

# 使用小文件模拟已校验的缓存库，运行真实的挂载、校验、撤回流程。
game_setup() {
new; start_boot
mkdir -p "$ROOT/data/system" "$ROOT/system/lib64" "$D/hrir"
echo original > "$ROOT/system/lib64/libaudioflinger.so"
echo patched > "$D/atmosgame/libaudioflinger.so"
echo opensl > "$D/atmosgame/libwilhelm3.so"
sed -i "s/^AF_STOCK_1=.*/AF_STOCK_1=$(h "$ROOT/system/lib64/libaudioflinger.so")/;s/^AF_OUT_1=.*/AF_OUT_1=$(h "$D/atmosgame/libaudioflinger.so")/;s/^OUT_SHA3=.*/OUT_SHA3=$(h "$D/atmosgame/libwilhelm3.so")/" "$D/atmosgame.sh"
printf 'com.test.game\ncom.test.alias\ncom.test.other\ncom.test.system\n' > "$D/games.list"
printf 'com.test.game 10123 x\ncom.test.alias 10123 x\ncom.test.other 10456 x\ncom.test.system 1000 x\ncom.test.game2 10999 x\n' > "$ROOT/data/system/packages.list"
gx="$ROOT/system_ext/lib64/libgameextimpl.so"
}
game() { bash "$D/atmosgame.sh"; }
game_setup
wilhelm="$ROOT/system/lib64/libwilhelm.so"
flinger="$ROOT/system/lib64/libaudioflinger.so"
game_rules() {
  printf '%s\n' \
    "$wilhelm -> $D/atmosgame/libwilhelm3.so" \
    "$flinger -> $D/atmosgame/libaudioflinger.so [UID: 0-9999]" \
    "$gx -> $D/atmosgame/libgameextimpl.so [UID: 0-9999]" \
    "$gx -> $D/atmosgame/libgameextimpl.so [UID: 10123]" \
    "$gx -> $D/atmosgame/libgameextimpl.so [UID: 10456]"
}
# 模拟从旧的 UID 限定规则切换到全局规则。
"$NM/bin/nm" rule add --uid-range 0-9999 "$wilhelm" "$D/atmosgame/libwilhelm3.so"
ok '游戏：重入后仅 libwilhelm 全局，另有两条系统范围和两个游戏 UID' 'game && game && diff -u <(game_rules | sort) <(sort "$ROOT/rules")'
"$NM/bin/nm" rule del "$gx"
ok '无作用域删除静默成功但不删 UID 规则' '[ "$(wc -l < "$ROOT/rules")" = 5 ]'
echo com.test.other > "$D/games.list"
game
ok '移除游戏：撤回旧 UID' '[ "$(wc -l < "$ROOT/rules")" = 4 ] && ! grep -q 10123 "$ROOT/rules"'
echo opensl2 > "$D/atmosgame/libwilhelm2.so"
sed -i "s/^OUT_SHA2=.*/OUT_SHA2=$(h "$D/atmosgame/libwilhelm2.so")/" "$D/atmosgame.sh"
sed -i 's/^ATMOS_GAME=.*/ATMOS_GAME=2/' "$D/config.conf"
ok '3 转 2 档：仅留下新版全局规则，恢复 AudioFlinger' 'game && [ "$(cat "$ROOT/rules")" = "$wilhelm -> $D/atmosgame/libwilhelm2.so" ] && [ "$(cat "$flinger")" = original ] && [ ! -e "$gx" ]'
sed -i 's/^ATMOS_GAME=.*/ATMOS_GAME=3/' "$D/config.conf"
ok '2 转 3 档：全局规则不重复' 'game && [ "$(wc -l < "$ROOT/rules")" = 4 ] && grep -Fxq "$wilhelm -> $D/atmosgame/libwilhelm3.so" "$ROOT/rules"'
sed -i 's/^ATMOS_GAME=.*/ATMOS_GAME=0/' "$D/config.conf"
ok '重复关闭：全局、系统范围、游戏 UID 均撤回' 'game && game && [ ! -s "$ROOT/rules" ] && [ ! -e "$gx" ] && [ ! -e "$wilhelm" ] && [ "$(cat "$flinger")" = original ]'
echo model > "$D/hrir/d2.bin"
sed -i "s/^OUT_SHA2=.*/OUT_SHA2=$(h "$D/hrir/d2.bin")/" "$D/hrir.sh"
"$NM/bin/nm" rule add "$ROOT/odm/etc/spatializer/SPAT_AUDIOX_ROOMMODEL_MUSIC.bin" "$D/hrir/d2.bin"
bash "$D/hrir.sh" 2
ok 'HRIR：替换旧全局规则，识别 UID 后缀' '[ "$(wc -l < "$ROOT/rules")" = 2 ] && [ "$(grep -Fc "[UID: 0-9999]" "$ROOT/rules")" = 2 ] && bash "$D/hrir.sh" status | grep -q " 2$"'
bash "$D/hrir.sh" 0
ok 'HRIR：关闭时清空两条规则' '[ ! -s "$ROOT/rules" ]'

# WebUI 改游戏名单：马上增删放行规则，不动别的
ui() { bash "$D/webui.sh" "$@"; }
uids() { sed -n "s|^$gx -> .* \[UID: \([0-9]*\)\]$|\1|p" "$ROOT/rules" | sort | tr '\n' ' '; }
line() { ui state 2>/dev/null | grep -qxF "$(printf "$1")"; }
game_setup; echo com.test.game > "$D/games.list"; game > /dev/null; cp "$ROOT/rules" "$ROOT/rules.boot"
ok '名单：开机放行一个游戏' '[ "$(uids)" = "10123 " ]'
ok '名单：没变时重新放行不动规则' 'ui games sync && cmp "$ROOT/rules" "$ROOT/rules.boot"'
printf '# 说明\r\ncom.test.game' > "$D/games.list"
ok '名单：添加后马上放行，说明和原有的都在' 'ui games add com.test.other && [ "$(uids)" = "10123 10456 " ] && [ "$(tr -d "\r" < "$D/games.list" | tr "\n" " ")" = "# 说明 com.test.game com.test.other " ]'
ok '名单：重复添加只有一行' 'ui games add com.test.game && [ "$(grep -c com.test.game "$D/games.list")" = 1 ] && [ "$(uids)" = "10123 10456 " ]'
ok '名单：移除后马上撤回，只动这一个' 'ui games remove com.test.game && [ "$(uids)" = "10456 " ] && ! grep -q com.test.game "$D/games.list" && grep -q 说明 "$D/games.list" && [ "$(wc -l < "$ROOT/rules")" = 4 ]'
ok '名单：共用 UID 的还在名单里就不撤' 'ui games add com.test.game && ui games add com.test.alias && ui games remove com.test.game && [ "$(uids)" = "10123 10456 " ]'
cp "$D/games.list" "$ROOT/games.keep"
ok '名单：包名不对就拒绝，名单不变' '! ui games add "a;reboot" 2>/dev/null && ! ui games add noprefix 2>/dev/null && ! ui games add "com.a b.c" 2>/dev/null && ! ui games add 2>/dev/null && cmp "$D/games.list" "$ROOT/games.keep"'
sed -i 's/^com.test.other 10456/com.test.other 10789/' "$ROOT/data/system/packages.list"
ok '名单：游戏重装后按新 UID 放行，旧的撤回' 'line "game\tcom.test.other\tclosed" && ui games sync && [ "$(uids)" = "10123 10789 " ] && line "game\tcom.test.other\tok"'
echo '[ 10789 ]' > "$ROOT/uids"; ui games add com.test.gone > /dev/null
ok '名单：状态里看得出被 NoMount 排除、没安装' 'line "game\tcom.test.other\texcluded" && line "game\tcom.test.gone\tmissing" && line "game\tcom.test.alias\tok"'
ok '名单：全部移除后没有游戏规则' 'for p in com.test.other com.test.alias com.test.gone; do ui games remove $p; done; [ "$(uids)" = "" ] && [ "$(wc -l < "$ROOT/rules")" = 3 ]'
mkdir -p "$ROOT/data/adb/modules_update/dolby_pjz110_fix"; echo old > "$ROOT/data/adb/modules_update/dolby_pjz110_fix/games.list"
ok '名单：刷了新版还没重启时，新版那份也跟着改' 'ui games add com.test.game && cmp "$D/games.list" "$ROOT/data/adb/modules_update/dolby_pjz110_fix/games.list"'
: > "$ROOT/rules"
ok '名单：档位 3 没生效时只存名单，不加规则' 'ui games add com.test.other | grep -q later && grep -qx com.test.other "$D/games.list" && [ ! -s "$ROOT/rules" ]'
mkdir -p "$ROOT/data/app/~~a-b==/com.test.game-x_-y==/lib/arm64" "$ROOT/data/app/~~c==/com.test.other-z==/lib/arm64"; touch "$ROOT/data/app/~~a-b==/com.test.game-x_-y==/lib/arm64/libDolbyAtmosRenderer.so"
ok '名单：认得出带杜比插件的游戏' '[ "$(ui state | grep ^dolby)" = "$(printf "dolby\tcom.test.game")" ]'

# 游戏杜比自检
probe() { # 每次运行时放完的缓冲数：放 1 秒时、放 3 秒时
  cat > "$D/atmosprobe" <<E
#!/bin/bash
echo "\$1" >> "\$ROOT/probes"
[ ! -e "\$ROOT/on_probe" ] || bash "\$ROOT/on_probe"
case \$1 in 1) n=$1 ;; *) n=$2 ;; esac
echo "create=0 realize=0 buffers=\$n seconds=\$1"
E
  /usr/bin/chmod +x "$D/atmosprobe"; rm -f "$ROOT/probes"
}
check() { bash "$D/atmoscheck.sh"; }
ran() { tr '\n' ' ' < "$ROOT/probes"; }
game_setup; echo gameext > "$D/atmosgame/libgameextimpl.so"; sed -i "s/^GX_SHA=.*/GX_SHA=$(h "$D/atmosgame/libgameextimpl.so")/" "$D/atmosgame.sh"; game > /dev/null
echo init.svc_debug_pid.audioserver=77 >> "$ROOT/props"
cat > "$ROOT/atmos.txt" <<'E'
GameExtImpl: isSupportAtmosGame: Found effect "DAP_game"
AudioMixer: setParameter(GAMEEXT, process type, -1)
DlbDapBufferAdapter: configure(inChannelMask = 0xC003F, outChannelMask = 0x3)
E
probe 99 299
ok '自检：正常时只放 1 秒' 'check | grep -q "ATMOS_CHECK 通过" && [ "$(ran)" = "1 " ] && ui state | grep -q "^check.通过"'
probe 20 290
ok '自检：1 秒没通过，再放 3 秒确认' 'check | grep -q "ATMOS_CHECK 通过" && [ "$(ran)" = "1 3 " ]'
probe 20 60
ok '自检：两次都卡住才算没通过' 'check | grep -q "没通过：5.1.2 音轨卡住（3 秒只放了 60 个" && [ "$(ran)" = "1 3 " ]'
probe 99 299; rm -f "$ROOT/logcat.args"; echo '[ -s "$ROOT/logcat.args" ] || touch "$ROOT/too_late"' > "$ROOT/on_probe"; check > /dev/null
ok '自检：先开始收日志再放声音，收完就停' '[ ! -e "$ROOT/too_late" ] && [ ! -e "$D/.runtime/atmoscheck.log.live" ] && ! kill -0 "$(cat "$ROOT/live.pid")" 2> /dev/null'
rm -f "$ROOT/on_probe"; probe 99 299; sed -i 1iWAIT1 "$ROOT/atmos.txt"
ok '自检：日志晚到一会儿也认' 'check | grep -q "ATMOS_CHECK 通过" && [ "$(ran)" = "1 " ]'
sed -i 1d "$ROOT/atmos.txt"
probe 99 299; sed -i /outChannelMask/d "$ROOT/atmos.txt"
ok '自检：游戏音效没建起来能看出' 'check | grep -q "没通过：杜比游戏音效没按"'
probe 99 299; echo 'sed -i "s/^init.svc_debug_pid.audioserver=.*/init.svc_debug_pid.audioserver=78/" "$ROOT/props"' > "$ROOT/on_probe"
ok '自检：把音频服务弄重启了就停，不再试' 'check | grep -q "没通过：放 5.1.2 时音频服务重启了" && [ "$(ran)" = "1 " ]'
rm -f "$ROOT/on_probe"; sed -i 's/^ATMOS_GAME=.*/ATMOS_GAME=0/' "$D/config.conf"; probe 99 299
ok '自检：设置为不改就跳过' 'check | grep -q "跳过" && [ ! -e "$ROOT/probes" ]'

new; start_boot; early; start_boot; early; pfd
ok '上次卡住：这次不替换' 'stock && ! bound && [ -e "$P/blocked" ]'
ok '上次卡住：这次不加载文件' '[ -e "$D/skip_mount" ]'
start_boot; early
ok '上次卡住：之后也保持停用' 'stock && ! bound'

new
for i in 1 2 3; do start_boot; early; echo "completed $(cut -d' ' -f2 "$P/boot_try")" > "$P/boot_try"; done
ok '开机后马上重启 3 次以内：不误停用' 'bound && [ ! -e "$P/blocked" ]'
start_boot; early
ok '连续 3 次没通过稳定检查：停用' 'stock && [ -e "$P/blocked" ]'

new; sed -i 's/fp1/fp2/' "$ROOT/props"; start_boot; early; pfd
ok '系统更新：不生效、不计数' 'stock && [ -e "$D/skip_mount" ] && [ ! -e "$P/boot_try" ] && [ ! -e "$P/blocked" ]'
new; sed -i 's/PMA120/PHB110/' "$ROOT/props"; start_boot; early
ok '机型不符：不生效' 'stock && ! bound'
new; sed -i 's/ro.bootmode=.*/ro.bootmode=charger/' "$ROOT/props"; start_boot; early
ok '关机充电：不生效、不计数' 'stock && [ ! -e "$P/boot_try" ]'
new; echo changed > "$ROOT/$MAN2"; start_boot; early
ok '系统清单变了：不替换' '! bound && [ "$(cat "$ROOT/$MAN1")" = stock1 ]'
new; echo x >> "$P/vintf/clearkey.xml"; start_boot; early
ok '模块清单损坏：不替换' 'stock && ! bound'
new; echo 2 > "$ROOT/fail_bind"; start_boot; early
ok '第二个清单替换失败：全部撤回' 'stock && ! bound && [ ! -e "$P/boot_try" ]'
new; touch "$ROOT/fail_chcon"; start_boot; early
ok '标签设置失败：不替换' 'stock && ! bound'
new; rm -f "$P/build.conf"; start_boot; early
ok '缺少版本记录：不替换' 'stock && ! bound'

# 杜比 App 的“游戏全景声”：经 enhance_ui.sh 走同一份名单
new; start_boot; early; pfd; gate; printf 'com.a.game 10123 0 /data/user/0 x\n' > "$ROOT/data/system/packages.list" 2>/dev/null || { mkdir -p "$ROOT/data/system"; printf 'com.a.game 10123 0 /data/user/0 x\n' > "$ROOT/data/system/packages.list"; }
gui() { bash "$D/enhance_ui.sh" games "$@"; }
gui add com.a.game > "$W/g1"; gui add 'com.a;id' > "$W/g2"; gui state > "$W/g3"; gui remove com.a.game > "$W/g4"; gui boom > "$W/g5"
ok 'App 游戏名单：添加、读取、移除、拒绝不认识的' 'grep -qx exit=0 "$W/g1" && grep -qx exit=1 "$W/g2" && grep -q 包名不对 "$W/g2" && grep -q "^game.com.a.game.closed" "$W/g3" && grep -q "^gamemode.*list$" "$W/g3" && ! grep -q "^item" "$W/g3" && grep -qx exit=0 "$W/g4" && ! grep -qx com.a.game "$D/games.list" && grep -qx exit=2 "$W/g5"'

# 其他元模块（例如 meta-overlayfs、Mountify）：照常加载文件，两个清单保留挂载
other_meta() { mkdir -p "$ROOT/data/adb/modules/meta_x"; echo name=其他元模块 > "$ROOT/data/adb/modules/meta_x/module.prop"; echo "$ROOT/data/adb/modules/meta_x" > "$ROOT/metamodule"; }
# 旧版 NoMount（2.3.1～2.3.x）：不会按 UID 限定，照以前的做法对所有进程生效
old_nm() { new; echo versionCode=785 > "$NM/module.prop"; start_boot; early; pfd; inject; gate; }
old_nm
ok '旧版 NoMount：由它自己加载，照常开机' '[ ! -e "$D/skip_mount" ] && grep -q GATE_OK "$P/gate.log" && [ "$(grep -c "^SWAPPED" "$P/gate.log")" = 2 ] && ! grep -q UID "$ROOT/rules" && [ ! -e "$ROOT/reboots" ]'
good_service; bash "$D/service.sh"
ok '旧版 NoMount：判定稳定，页面提示可以更新' 'grep -q STABLE "$D/.runtime/service.log" && bash "$D/webui.sh" state | grep -q "更新到 2.4.0"'
echo versionCode=875 > "$NM/module.prop"; start_boot; early; pfd; inject; gate
ok '旧版 NoMount 更新到 2.4.0：下次开机改为只给系统进程' '[ -e "$D/skip_mount" ] && grep -q GATE_OK "$P/gate.log" && ! grep -v "UID: 0-9999" "$ROOT/rules" | grep -q .'
new; touch "$ROOT/fail_uid"; start_boot; early; pfd; inject; gate
ok 'NoMount 按 UID 注册失败：退回对所有进程生效，不停用' '[ ! -e "$D/skip_mount" ] && grep -q "改为对所有进程生效" "$D/.runtime/post-fs-data.log" && grep -q GATE_OK "$P/gate.log" && [ ! -e "$ROOT/reboots" ]'
new; other_meta; start_boot; early; pfd; inject; gate
ok '其他元模块：允许加载文件' '[ ! -e "$D/skip_mount" ] && grep -q LOAD "$D/.runtime/post-fs-data.log"'
ok '其他元模块：启动前检查通过，不重启' 'grep -q GATE_OK "$P/gate.log" && [ ! -e "$ROOT/reboots" ] && [ ! -e "$P/blocked" ]'
ok '其他元模块：清单是替换版，保留挂载' 'bound && ours && [ "$(grep -c "^KEPT_BIND 元模块不是 NoMount" "$P/gate.log")" = 2 ]'
good_service; bash "$D/service.sh"
ok '其他元模块：判定稳定' 'grep -q STABLE "$D/.runtime/service.log" && [ ! -e "$P/blocked" ]'
ok '其他元模块：状态页显示元模块名' 'bash "$D/webui.sh" state 2>/dev/null | grep -q "元模块.其他元模块 正常" && bash "$D/webui.sh" state | grep -q "^gamemode.*all$"'
new; other_meta; start_boot; early; pfd; inject; for m in "$ROOT/$MAN1" "$ROOT/$MAN2"; do cat "$m.stock" > "$m"; done; gate
ok '其他元模块盖住了早期替换：重新挂载，正常开机' 'ours && [ "$(grep -c "^REBOUND" "$P/gate.log")" = 2 ] && grep -q GATE_OK "$P/gate.log" && [ ! -e "$ROOT/reboots" ]'
new; other_meta; start_boot; early; pfd; inject; for m in "$ROOT/$MAN1" "$ROOT/$MAN2"; do cat "$m.stock" > "$m"; done; echo broken >> "$D/early/vintf/system_ext.xml"; gate
ok '其他元模块盖住且备用清单坏了：停用并重启一次' 'grep -q 无法重新替换 "$P/blocked" && [ -e "$ROOT/reboots" ]'
# 开机的完整顺序：游戏全景声等元模块加载完才换；post-mount 不出错
new; other_meta; start_boot; early; pfd; inject; bash "$D/post-mount.sh"; gate
ok '其他元模块：游戏全景声推迟到 post-mount，那时才换' 'grep -q "ATMOS_GAME 等元模块加载完再换" "$D/.runtime/post-fs-data.log" && tail -n 1 "$D/.runtime/post-fs-data.log" | grep -q "^ATMOS_GAME 3" && [ -s "$D/.runtime/fill.log" ] && grep -q GATE_OK "$P/gate.log"'
new; start_boot; early; pfd; bash "$D/post-mount.sh"; gate
ok 'NoMount：post-mount 不补文件，也不再换一次' '[ ! -s "$D/.runtime/fill.log" ] && ! grep -q 等元模块 "$D/.runtime/post-fs-data.log" && grep -q GATE_OK "$P/gate.log"'
new; other_meta; touch "$ROOT/data/adb/modules/meta_x/disable"; start_boot; early; pfd; inject; gate
ok '其他元模块已停用：停用并只重启一次' '[ -e "$P/blocked" ] && [ "$(wc -l < "$ROOT/reboots")" = 1 ] && [ -e "$D/skip_mount" ]'
start_boot; early; pfd; inject; gate
ok '其他元模块已停用：重启后是原系统，不再重启' 'stock && ! bound && [ ! -e "$ROOT/reboots" ]'
new; other_meta; start_boot; early; pfd; gate
ok '其他元模块没加载出文件：停用并重启一次' '[ -e "$P/blocked" ] && [ -e "$ROOT/reboots" ]'
new; rm -f "$ROOT/metamodule"; start_boot; early; pfd; inject; gate
ok '没有元模块：停用并重启一次' 'grep -q 没有安装元模块 "$P/blocked" && [ -e "$ROOT/reboots" ]'
for c in 已停用 待卸载 自身保护触发 版本过低 驱动无响应 换了元模块; do
  new
  case $c in
    已停用) touch "$NM/disable" ;;
    待卸载) touch "$NM/remove" ;;
    自身保护触发) touch "$ROOT/data/adb/nomount/disable" ;;
    版本过低) echo versionCode=784 > "$NM/module.prop" ;;
    驱动无响应) printf '#!/bin/bash\nexit 1\n' > "$NM/bin/nm" ;;
    换了元模块) echo /x > "$ROOT/metamodule" ;;
  esac
  start_boot; early; pfd; gate
  ok "NoMount $c：停用并只重启一次" '[ -e "$P/blocked" ] && [ "$(wc -l < "$ROOT/reboots")" = 1 ] && [ -e "$D/skip_mount" ]'
  start_boot; early; pfd; gate
  ok "NoMount $c：重启后是原系统，不再重启" 'stock && ! bound && [ ! -e "$ROOT/reboots" ]'
done
# 关过一次元模块，再打开：自己解除保护，再重启一次就恢复；没打开、或是别的原因停用的，不动
for c in NoMount 保护文件 其他元模块; do
  new; f="$NM/disable"
  case $c in 保护文件) f="$ROOT/data/adb/nomount/disable" ;; 其他元模块) other_meta; f="$ROOT/data/adb/modules/meta_x/disable" ;; esac
  touch "$f"; start_boot; early; pfd; inject; gate
  start_boot; early; pfd; gate; echo sys.boot_completed=1 >> "$ROOT/props"; bash "$D/service.sh"; still=$([ -e "$P/blocked" ] && echo 1)
  rm -f "$f"; start_boot; early; pfd; gate; echo sys.boot_completed=1 >> "$ROOT/props"; bash "$D/service.sh"
  ok "$c 关过又打开：自动解除保护，并提示再重启一次" '[ "$still" = 1 ] && [ ! -e "$P/blocked" ] && grep -q "现在已恢复；再重启一次手机就生效" "$D/module.prop" && [ ! -e "$ROOT/reboots" ]'
  start_boot; early; pfd; inject; gate
  ok "$c 关过又打开：下次开机恢复正常" 'ours && grep -q GATE_OK "$P/gate.log" && [ ! -e "$P/blocked" ]'
done
new; start_boot; echo sys.boot_completed=1 >> "$ROOT/props"; echo 音频服务异常或重启过：x > "$P/blocked"; early; bash "$D/service.sh"
ok '因为别的原因停用的：不自动解除' '[ -e "$P/blocked" ] && ! grep -q 现在已恢复 "$D/module.prop"'
new; start_boot; early; touch "$ROOT/fail_nm"; pfd; gate
ok 'NoMount 没加载出文件：停用并重启一次' '[ -e "$P/blocked" ] && [ -e "$ROOT/reboots" ]'
new; start_boot; early; pfd; echo "$(sed -n 5p "$P/files.tsv" | cut -f2)|u:object_r:wrong:s0" >> "$ROOT/labels"; gate
ok '文件标签不对：停用并重启' 'grep -q 标签不对 "$P/blocked" && [ -e "$ROOT/reboots" ]'
new; start_boot; early; touch "$D/disable"; gate
ok '安全模式停用了模块：重启一次' '[ -e "$ROOT/reboots" ]'
new; start_boot; early; rm -f "$P/bound"; pfd; gate
ok '清单换到一半被打断：能发现并重启' '[ -e "$ROOT/reboots" ] && grep -q 没有完整结束 "$P/blocked"'
new; start_boot; gate
ok '没替换清单：启动前检查不做任何事' '[ ! -e "$ROOT/reboots" ] && [ ! -e "$P/blocked" ]'

quick() { # 开机检查里的自检换成假的，每跑一次按顺序给一个结果
  printf '%s\n' "$@" > "$ROOT/results"
  cat > "$D/atmoscheck.sh" <<'E'
log=${0%/*}/.runtime/atmoscheck.log
[ "$1" != status ] || { head -n 1 "$log"; exit; }
head -n 1 "$ROOT/results" > "$log"; sed -i 1d "$ROOT/results"
echo "ATMOS_CHECK $(cat "$log")"
E
}
svc() { new; start_boot; early; pfd; gate; good_service; quick 通过：好 多跑了; GUARD="$ROOT/data/adb/boot-completed.d/dolby_pjz110_fix-oplus.sh"; }
booted() { [ ! -e "$GUARD" ] || bash "$GUARD" || true; }   # KernelSU 开机完成后运行 boot-completed.d，不管模块停没停用
svc; sed -i 's/ 1671 0/ 9000 0/' "$ROOT/proc/77/stat"; bash "$D/service.sh"
ok '音频服务重启过：下次停用' 'grep -q 重启过 "$P/blocked"'
svc; sed -i 's/codec=running/codec=restarting/' "$ROOT/props"; bash "$D/service.sh"
ok '解码服务没运行：下次停用' 'grep -q 没有运行 "$P/blocked"'
svc; sed -i '/svc_debug_pid.audioserver/d' "$ROOT/props"; bash "$D/service.sh"
ok '音频服务不在：下次停用' '[ -e "$P/blocked" ]'
new; start_boot; echo sys.boot_completed=1 >> "$ROOT/props"; echo 测试 > "$P/skip"; bash "$D/service.sh"
ok '未生效时：只更新说明，不动应用' 'grep -qF "未生效：测试" "$D/module.prop" && [ ! -e "$ROOT/pmlog" ] && [ ! -e "$ROOT/installs" ]'
# 临时 root：KernelSU 开机后才装上，init 不认识本模块的服务 → 开机完成后自动补应用（tmproot.sh apply）
late_boot() { new; start_boot; sed -i '/^init\.svc\.mio-dolby-early=/d' "$ROOT/props"; echo sys.boot_completed=1 >> "$ROOT/props"
  rm -f "$ROOT/tmproot-runs"; cp "$D/tmproot.sh" "$ROOT/tmproot.sh.real"
  printf '%s\n' 'echo "$*" >> "$ROOT/tmproot-runs"' '[ -e "$ROOT/late_fail" ] && { echo "[x] 测试失败原因"; exit 1; }' \
    'M=${0%/*}; . "$M/common.sh"; P=$(preinit_dir); boot_id > "$P/bound"; echo done' > "$D/tmproot.sh"; }
late_end() { touch "$D/disable"; /usr/bin/sleep 0.5; mv -f "$ROOT/tmproot.sh.real" "$D/tmproot.sh"; rm -f "$D/disable" "$ROOT/late_fail"; }
late_boot; touch "$D/skip_mount"; pfd
ok '临时 root：post-fs-data 交给元模块加载文件' '[ ! -e "$D/skip_mount" ] && grep -q "^LATE_LOAD" "$D/.runtime/post-fs-data.log"'
late_boot; bash "$D/service.sh"
ok '临时 root：开机完成后自动补应用' '[ "$(cat "$ROOT/tmproot-runs")" = apply ] && grep -q "^LATE OK" "$D/.runtime/service.log" && grep -qF "临时 root" "$D/module.prop"'
ok '临时 root：不走开机稳定检查（补应用自己会重启音频）' '! grep -q "STABLE" "$D/.runtime/service.log" && [ ! -e "$P/blocked" ]'
late_end
late_boot; touch "$ROOT/late_fail"; bash "$D/service.sh"
ok '临时 root：补应用失败如实显示' 'grep -q "^LATE FAIL" "$D/.runtime/service.log" && grep -qF "测试失败原因" "$D/module.prop"'
late_end
late_boot; mkdir -p "$D/.runtime"; bash -c 'trap "" TERM; exec -a "$1/audioinfo.sh" /usr/bin/sleep 60' _ "$D" & old1=$!
bash -c 'exec -a "/system/bin/sh $1/service.sh" /usr/bin/sleep 60' _ "$D" & old2=$!; echo $old2 > "$D/.runtime/late-watch.pid"
bash -c 'exec -a "/system/bin/sh /data/other/service.sh" /usr/bin/sleep 60' & other=$!
/usr/bin/sleep 0.3; for p in $old1 $old2 $other; do ln -s /proc/$p "$ROOT/proc/$p"; done; bash "$D/service.sh"; /usr/bin/sleep 0.2
gone() { case "$(cut -d' ' -f3 "/proc/$1/stat" 2>/dev/null)" in ''|Z) return 0 ;; esac; return 1; }
ok '临时 root：软重启后先停掉上一轮的常驻脚本，不碰别人的' 'gone $old1 && gone $old2 && ! gone $other && grep -qxE "[0-9]+" "$D/.runtime/late-watch.pid"'
kill $other 2>/dev/null; late_end
late_boot; for s in hwservicemanager mio-dolby-hidl mio-dolby-codec vendor.audio-hal-aidl audioserver; do echo "init.svc.$s=running" >> "$ROOT/props"; done
echo 1 > "$D/.runtime/svc.mio-dolby-dms"; ( M="$D"; bash "$D/service.sh" ); echo 1 > "$D/.runtime/svc.mio-dolby-dms"; bash "$D/webui.sh" state > "$ROOT/st.late" 2>/dev/null
printf '%s\n' '	Effect ID 59:' '		Session State Registered Internal Enabled Suspended:' '		00000   000   y          n        n       n' '		- UUID: 9d4921da-8225-4f29-aefa-39537a04bcaa' > "$ROOT/dump.media.audio_flinger"
ds() { ( M="$D"; . "$D/common.sh"; dap_state ); }; d1=$(ds); sed -i 's/n        n       n/n        y       n/' "$ROOT/dump.media.audio_flinger"; d2=$(ds); rm -f "$ROOT/dump.media.audio_flinger"; d3=$(ds)
# 外放的空间音频要不要看着：普通歌曲也进空间音频时要；没开的，只有用户在 App 里外放时关掉过才要
sm() { ( M="$D"; . "$D/common.sh"; spk_mode ); }
sf="$ROOT/data/user_de/0/org.lunaris.dolby/files"; mkdir -p "$sf"; sed -i 's/^STEREO_SPAT=.*/STEREO_SPAT=0/' "$D/config.conf"
s0=$(sm); echo 1 > "$sf/spatial_speaker_choice"; s1=$(sm); echo 0 > "$sf/spatial_speaker_choice"; s2=$(sm); sed -i 's/^STEREO_SPAT=.*/STEREO_SPAT=1/' "$D/config.conf"; s3=$(sm); echo ro.audio.stereo_spatialization_enabled=true >> "$ROOT/props"; s4=$(sm)
ok '外放保护：没关过、开着的不用看；关过的只看外放；普通歌曲也进空间音频时照旧' '[ -z "$s0$s1" ] && [ "$s2 $s3 $s4" = "speaker speaker stereo" ]'
sed -i '/stereo_spatialization_enabled/d' "$ROOT/props"; sed -i 's/^STEREO_SPAT=.*/STEREO_SPAT=0/' "$D/config.conf"
printf '%s\n' '#!/bin/bash' 'echo "${*: -3}" >> "$ROOT/watch.args"; ln -sfn /proc/$PPID "$ROOT/proc/$PPID"; [ ! -e "$ROOT/watch.hold" ] || /usr/bin/sleep 3; exit "$(cat "$ROOT/watch.rc")"' > "$ROOT/app_process"; chmod +x "$ROOT/app_process"
sed -i "s#/system/bin/app_process /system/bin#$ROOT/app_process#" "$D/spkwatch.sh"; cat "$ROOT/proc/sys/kernel/random/boot_id" > "$P/bound"
echo 5 > "$ROOT/watch.rc"; bash "$D/spkwatch.sh"; w1=$(cat "$ROOT/watch.args"); l1=$(tail -n 1 "$D/.runtime/spkwatch.log")
echo 3 > "$ROOT/watch.rc"; : > "$ROOT/watch.args"; bash "$D/spkwatch.sh"; w2=$(grep -c . "$ROOT/watch.args")
ok '外放保护：告诉小程序只看外放；用户又打开了就收工，别的原因退出会再拉起来' '[ "$w1" = "watch $ROOT/data/adb/dolby_pjz110_fix/spatial-off-by-module speaker" ] && [ "$l1" = "外放的空间音频又打开了，不用看着" ] && [ "$w2" = 30 ]'
: > "$ROOT/watch.args"; echo 5 > "$ROOT/watch.rc"; touch "$ROOT/watch.hold"; bash "$D/enhance_ui.sh" spkwatch > "$ROOT/ask"; /usr/bin/sleep 0.5; bash "$D/enhance_ui.sh" spkwatch >> "$ROOT/ask"; /usr/bin/sleep 0.5; w3=$(grep -c . "$ROOT/watch.args"); /usr/bin/sleep 2.5; rm -f "$ROOT/watch.hold"
echo 1 > "$sf/spatial_speaker_choice"; : > "$ROOT/watch.args"; bash "$D/enhance_ui.sh" spkwatch >> "$ROOT/ask"; /usr/bin/sleep 0.3; w4=$(grep -c . "$ROOT/watch.args")
ok '外放保护：App 里一关掉就启动，不会重复启动；没关掉就不启动' '[ "$w3 $w4" = "1 0" ] && [ "$(sort -u "$ROOT/ask")" = exit=0 ]'
echo init.svc.mio-dolby-early=stopped >> "$ROOT/props"; echo 0 > "$sf/spatial_speaker_choice"; : > "$ROOT/setprops"; bash "$D/enhance_ui.sh" spkwatch > /dev/null; sed -i '/^init\.svc\.mio-dolby-early=/d' "$ROOT/props"
ok '外放保护：正常开机的手机上由 init 启动' 'grep -qx "ctl.start mio-dolby-spkwatch" "$ROOT/setprops"'
rm -rf "$sf"
ok '认得出杜比音效启用没有' '[ "$d1 $d2 $d3" = "off on none" ]'
ok '临时 root：解码用的服务登记不上时如实写明，不算音效出错' 'grep -q "系统服务.其余 5 个都在运行；mio-dolby-dms 登记不上" "$ROOT/st.late"'
echo 1 > "$D/.runtime/svc.mio-dolby-hidl"; bash "$D/webui.sh" state > "$ROOT/st.late" 2>/dev/null
ok '临时 root：音效服务起不来时报出来' 'grep -q "bad.系统服务.*mio-dolby-hidl：反复退出，已停止重试" "$ROOT/st.late"'
late_end
late_boot; touch "$D/disable"; bash "$D/service.sh"
ok '临时 root：模块停用时不补应用' '[ ! -e "$ROOT/tmproot-runs" ]'
late_end
# 真的跑一遍 tmproot.sh apply（上面用的是替身）。杜比音效服务的替身照真的来（真代码的结果见 tests/test_dsinit.py）：
# 第一次有音效连上来时才打开数据库；目录不在、内容读不出，就一直拒绝设置，换新的进程才会再读
real_late() {
  late_boot; mv -f "$ROOT/tmproot.sh.real" "$D/tmproot.sh"; L="$ROOT/lbin"; DD="$ROOT/data/vendor/dolby"
  local prefs="$ROOT/data/user_de/0/org.lunaris.dolby/shared_prefs" codec=system_ext/bin/hw/dolbycodecservice
  mkdir -p "$L" "$prefs" "$ROOT/${codec%/*}" "$D/system/${codec%/*}"; echo '<boolean name="dolby_enable" value="true" />' > "$prefs/dolby_prefs.xml"
  echo codec | tee "$ROOT/$codec" > "$D/system/$codec"; sed -i "s# /$codec# $ROOT/$codec#g" "$D/tmproot.sh"
  sed -i "s#/vendor/bin/hw/vendor.dolby.hardware.dms@2.0-service#$L/dms#g" "$D"/*.sh; sed -i 's/^MUSIC_ENHANCE=.*/MUSIC_ENHANCE=0/' "$D/config.conf"; echo hwservicemanager.ready=true >> "$ROOT/props"
  for f in player hrir spatstyle spat audioinfo spkwatch install-app; do echo 'echo ok' > "$D/$f.sh"; done
  cat > "$L/dms" <<'E'
#!/bin/bash
ln -sfn /proc/$$ "$ROOT/proc/$$"; grep -qzxF "$0" /proc/$PPID/cmdline && ln -sfn /proc/$PPID "$ROOT/proc/$PPID"
[ -d "$ROOT/data/vendor/dolby" ] && echo 启动时有目录 >> "$ROOT/dms.log" || echo 启动时没目录 >> "$ROOT/dms.log"
exec -a "$0" /usr/bin/sleep 120
E
  cat > "$L/am" <<'E'
#!/bin/bash
/usr/bin/sleep 0.3; db="$ROOT/data/vendor/dolby/dax_sqlite3.db"; on=n
for p in "$ROOT"/proc/[0-9]*; do
  [ "$(tr '\0' '\n' < "$p/cmdline" 2>/dev/null | head -n 1)" = "$ROOT/lbin/dms" ] || continue
  s="$ROOT/dms.${p##*/}"
  [ -e "$s" ] || if [ ! -d "${db%/*}" ]; then echo bad; elif [ ! -s "$db" ]; then printf 'SQLite format 3\0' > "$db"; echo ok
    elif [ "$(head -c 15 "$db")" = 'SQLite format 3' ]; then echo ok; else echo bad; fi > "$s"
  [ "$(cat "$s")" != ok ] || on=y
done
printf '%s\n' '	Effect ID 59:' '		Session State Registered Internal Enabled Suspended:' "		00000   000   y          n        $on       n" '		- UUID: 9d4921da-8225-4f29-aefa-39537a04bcaa' > "$ROOT/dump.media.audio_flinger"
echo 'Starting service: Intent'
E
  cat > "$L/logcat" <<'E'
#!/bin/bash
case " $* " in *' --pid='*) p=${*##*--pid=}; [ "$(cat "$ROOT/dms.${p%% *}" 2>/dev/null)" = ok ] || echo 'E/DlbDatabaseProvider( 1): init(): No profiles found from the database' ;; esac
E
  printf '#!/bin/bash\necho "vendor.dolby.hardware.dms@2.0::IDms/default"\n' > "$L/lshal"; printf '#!/bin/bash\n[ "$1" = -u ] && echo 0\n' > "$L/id"; /usr/bin/chmod +x "$L"/*
}
apply() { PATH="$L:$PATH" bash "$D/tmproot.sh" apply > "$ROOT/apply.log" 2>&1; }
boot_now() { cat "$ROOT/proc/sys/kernel/random/boot_id" > "$P/bound"; }
real_end() { ( M="$D"; . "$D/common.sh"; stop_pids $(proc_of "$L/dms") ); }
real_late; mkdir -p "$ROOT/data/user_de/0/org.lunaris.dolby/files"; echo 0 > "$ROOT/data/user_de/0/org.lunaris.dolby/files/spatial_speaker_choice"; apply; real_end
ok '临时 root：外放的空间音频关掉过的，补应用时启动外放保护' 'grep -q "外放保护小程序已启动" "$ROOT/apply.log"'
ok '临时 root：没有杜比的数据目录时，启动音效服务之前先建好，均衡器能用' '[ "$(cat "$ROOT/dms.log")" = 启动时有目录 ] && grep -qxF "$DD|u:object_r:vendor_data_file:s0" "$ROOT/labels" && grep -q "目录：原来没有，刚建好" "$ROOT/apply.log" && grep -q "已通知 App 重新连接杜比，杜比音效：on" "$ROOT/apply.log" && grep -q "杜比服务的数据：正常" "$ROOT/apply.log" && ! grep -q "^\[!\] 杜比" "$ROOT/apply.log"'
real_late; nohup bash -c '"$@"; :' x "$L/dms" >/dev/null 2>&1 & /usr/bin/sleep 0.4; PATH="$L:$PATH" am > /dev/null; st=$(cat "$ROOT"/dms.[0-9]*); apply; real_end
ok '临时 root：旧的音效服务已经拒绝设置时，换成新的' '[ "$st" = bad ] && [ "$(cat "$ROOT/dms.log" | tr "\n" " ")" = "启动时没目录 启动时有目录 " ] && grep -q "杜比音效：on" "$ROOT/apply.log"'
real_late; mkdir -p "$DD"; echo 乱码 > "$DD/dax_sqlite3.db"; apply; real_end
ok '临时 root：数据库坏了就挪开重建，再连一次' 'grep -q "读不出自己的数据（数据库坏了）" "$ROOT/apply.log" && grep -q "换新数据库后，杜比音效：on" "$ROOT/apply.log" && [ "$(cat "$DD/bad/dax_sqlite3.db")" = 乱码 ] && [ "$(head -c 15 "$DD/dax_sqlite3.db")" = "SQLite format 3" ]'
real_late; nohup "$L/dms" >/dev/null 2>&1 & /usr/bin/sleep 0.4; PATH="$L:$PATH" am > /dev/null; mkdir "$DD"; printf 'SQLite format 3\0' > "$DD/dax_sqlite3.db"; printf '    pkgFlags=[ SYSTEM ]\n' > "$ROOT/dump.package"; boot_now; PATH="$L:$PATH" bash "$D/webui.sh" state > "$ROOT/late.state" 2>/dev/null; real_end
ok '诊断：服务读不出数据库时，写明原因和办法' 'grep -q "bad.杜比 App 控制杜比.*原因：杜比服务读不出自己的数据库.*请删掉 $DD 再重启手机" "$ROOT/late.state"'
real_late; echo x > "$DD"; apply; printf '    pkgFlags=[ SYSTEM ]\n' > "$ROOT/dump.package"; for a in state logs; do PATH="$L:$PATH" bash "$D/webui.sh" $a > "$ROOT/late.$a" 2>/dev/null; done; real_end
ok '临时 root：目录建不出来时，写明原因和服务自己的日志' 'grep -q "杜比存设置的目录没准备好" "$ROOT/apply.log" && grep -q "^\[!\] 杜比音效没有启用" "$ROOT/apply.log" && grep -q "No profiles found" "$ROOT/apply.log" && ! grep -q "换一个新的数据库" "$ROOT/apply.log" && grep -q "bad.杜比 App 控制杜比.*原因：杜比服务放数据库的目录不存在" "$ROOT/late.state" && grep -A5 "^—— 杜比音效服务" "$ROOT/late.logs" | grep -q "数据：放数据库的目录不存在"'
svc; mkdir -p "$ROOT/data/user_de/0/org.lunaris.dolby/files"; bash "$D/service.sh"; w0=$(grep -c SPKWATCH "$D/.runtime/service.log"); echo 0 > "$ROOT/data/user_de/0/org.lunaris.dolby/files/spatial_speaker_choice"; bash "$D/service.sh"
ok '正常开机：外放的空间音频关掉过的，开机后就看着；没关过的不启动' '[ "$w0" = 0 ] && grep -qx "SPKWATCH start speaker" "$D/.runtime/service.log" && grep -qx "ctl.start mio-dolby-spkwatch" "$ROOT/setprops"'
svc; echo stock1 > "$ROOT/$MAN1"; bash "$D/service.sh"
ok '清单中途变回原样：下次停用' 'grep -q 没有保持替换 "$P/blocked"'
ok '不稳定时：不装 App、不动音效中心' '[ ! -e "$ROOT/installs" ] && [ ! -e "$ROOT/pmlog" ]'

# 正常 root 更新模块后只软重启：开机编号不变，早期检查不会再跑，清单的规则指着已删除的旧文件
svc; cat "$ROOT/proc/sys/kernel/random/boot_id" > "$D/.runtime/session"; grep -v vintf "$ROOT/rules" > "$ROOT/r.n"; cat "$ROOT/r.n" > "$ROOT/rules"
for m in "$MAN1" "$MAN2"; do rm -f "$ROOT/$m.nmorig"; done; echo stock1 > "$ROOT/$MAN1"; echo stock2 > "$ROOT/$MAN2"
bash "$D/webui.sh" state > "$ROOT/st.soft" 2>/dev/null; pfd
ok '软重启：清单换回来，不用整机重启' 'grep -q 没有替换 "$ROOT/st.soft" && ours && [ "$(grep -c "^VINTF 重新换上" "$D/.runtime/post-fs-data.log")" = 2 ]'
sed -i -E 's/^(ro\.boottime\.vendor\.audio-hal-aidl)=.*/\1=1000000000/' "$ROOT/props"; : > "$ROOT/setprops"; bash "$D/service.sh"
ok '软重启：音频服务启动得晚不算出错，不停用' 'grep -q "^STABLE" "$D/.runtime/service.log" && [ ! -e "$P/blocked" ] && grep -q "ctl.restart vendor.audio-hal-aidl" "$ROOT/setprops"'
start_boot; early; pfd
ok '真重启后不当成软重启' '[ ! -e "$D/.runtime/soft" ]'

# 一进桌面先报结果，再观察；观察期出问题照样停用
steps() { grep -oE '^(READY|ATMOS_CHECK|STABLE|UNSTABLE)' "$D/.runtime/service.log" | tr '\n' ' '; }
during() { # 观察到第几段（60 或 20 秒那段）时，哪个服务重启
  echo "[ \"\$1\" != $1 ] || sed -i 's/^init.svc_debug_pid.$2=.*/init.svc_debug_pid.$2=99/' \"\$ROOT/props\"" > "$ROOT/on_sleep"
}
svc; echo old > "$D/.runtime/atmoscheck.log"
echo "[ \"\$1\" != 60 ] || { cp '$D/module.prop' '$ROOT/prop60'; bash '$D/webui.sh' state > '$ROOT/state60'; }" > "$ROOT/on_sleep"; bash "$D/service.sh"
ok '开机检查：先报已生效并自检，观察完才算稳定' '[ "$(steps)" = "READY ATMOS_CHECK STABLE " ] && grep -qF "description=[已生效，正在观察稳定性]" "$ROOT/prop60" && grep -qF "description=[已生效]" "$D/module.prop"'
ok '开机检查：观察期间 WebUI 显示正在观察，稳定后变' 'grep -q "^active.checking" "$ROOT/state60" && ui state | grep -q "^active.stable"'
ok '开机检查：不留上次开机的自检结果' '! grep -qx old "$D/.runtime/atmoscheck.log"'
svc; during 60 audioserver; bash "$D/service.sh"
ok '开机检查：观察期音频服务重启，下次停用' '[ "$(steps)" = "READY ATMOS_CHECK UNSTABLE " ] && grep -q 音频服务重启过 "$P/blocked" && [ ! -e "$ROOT/installs" ]'
svc; during 20 vendor.audio-hal-aidl; bash "$D/service.sh"
ok '开机检查：最后 20 秒音频服务重启也能发现' 'grep -q 音频服务重启过 "$P/blocked"'
svc; during 20 mio-dolby-codec; bash "$D/service.sh"
ok '开机检查：最后 20 秒解码服务重启，下次停用' 'grep -q 反复重启 "$P/blocked"'
svc; during 60 mio-dolby-codec; bash "$D/service.sh"
ok '开机检查：解码服务早些时候重启过一次不算' '[ "$(steps)" = "READY ATMOS_CHECK STABLE " ] && [ ! -e "$P/blocked" ]'
svc; sed -i 's/ 1671 0/ 9000 0/' "$ROOT/proc/88/stat"; bash "$D/service.sh"
ok '开机检查：开机时解码服务重启过，等稳定了再自检' '[ "$(steps)" = "STABLE ATMOS_CHECK " ]'

svc; quick 没通过：系统忙 通过：好; bash "$D/service.sh"
ok '开机检查：进桌面时自检没通过，稳定后再确认一次' '[ "$(steps)" = "READY ATMOS_CHECK STABLE ATMOS_CHECK " ] && ui state | grep -q "^check.通过"'
svc; quick '没通过：放 5.1.2 时音频服务重启了' 多跑了; bash "$D/service.sh"
ok '开机检查：自检会弄重启音频服务的，不再试' '[ "$(steps)" = "READY ATMOS_CHECK STABLE " ]'

# WebUI 的状态和解除保护
S1="audioeffectcenter-disabled-by-module"
svc; bash "$D/service.sh"
for s in hwservicemanager mio-dolby-hidl mio-dolby-dms vendor.audio-hal-aidl audioserver mio-dolby-info; do echo "init.svc.$s=running" >> "$ROOT/props"; done
snap() { ui state > "$ROOT/../st"; }
it() { grep -q "^$(printf 'item\t%s\t%s\t%s\t%s' "$@")" "$W/st"; }
snap
ok 'WebUI：正常时各项都对' 'it run good 元模块 ".* 正常，模块文件只给系统进程看" && it run good 系统服务 "6 个都在运行" && it run good 模块文件 "8 个都已加载" && it run good 系统清单 "2 份都已替换" && it feature good AC4 "耳机空间音频开着时输出 7.1.4" && it feature good 音频信息 && ! grep -q "^blocked" "$W/st"'
f=$(sed -n 3p "$D/files.tsv" | cut -f2); echo changed > "$f"; rm -f "$(sed -n 5p "$D/files.tsv" | cut -f2)"; sed -i 's/^init.svc.audioserver=.*/init.svc.audioserver=restarting/' "$ROOT/props"; snap
ok 'WebUI：文件没加载、服务没运行会指出来' 'it run bad 模块文件 "已加载 6 个，没加载 2 个：$f" && it run bad 系统服务 "audioserver：restarting"'
echo 测试原因 > "$P/blocked"; : > "$P/rebooted"; start_boot; early; snap
ok 'WebUI：没启用时说明原因，不逐项报错' 'grep -q "^active.no.保护已触发：测试原因" "$W/st" && grep -q "^blocked.测试原因" "$W/st" && ! grep -q "^item.feature" "$W/st"'
ui unblock; start_boot; early
ok 'WebUI：解除保护后下次开机恢复' 'bound && [ ! -e "$P/blocked" ] && [ ! -e "$P/rebooted" ]'
ok 'WebUI：日志各节都在' '[ "$(ui logs | grep -c "^—— ")" = 20 ]'
# 问核心用的那个属性不算
sums() { (cd "$ROOT" && find . -type f ! -name calls ! -name logcat.args ! -name pmlog ! -name props ! -name setprops -exec sha256sum {} + | sort; grep -v '^debug.mio.dolby.field=' props); }
ok 'WebUI：看状态、看日志都不改任何文件' 'sums > "$W/before"; ui state > /dev/null; ui logs > /dev/null; sums | cmp - "$W/before"'

# 杜比 App 界面：编译状态和掉帧统计。gfxinfo 的写法照真机，后面每个窗口还会再列一遍
gfx() { cat <<E
Applications Graphics Acceleration Info:
Uptime: 5000 Realtime: 5000

** Graphics info for pid 4321 [org.lunaris.dolby] **

Stats since: 123456789ns
Total frames rendered: $1
Janky frames: $2
Janky frames (legacy): 99 (50.00%)
50th percentile: 5ms
90th percentile: 9ms
99th percentile: 17ms
Number Missed Vsync: 3
Number Slow UI thread: 7
HISTOGRAM: 5ms=900 6ms=10
50th gpu percentile: 2ms
99th gpu percentile: 6ms
GPU HISTOGRAM: 1ms=1
Pipeline=Skia (Vulkan)

org.lunaris.dolby/org.lunaris.dolby.ui.DolbyActivity/android.view.ViewRootImpl@1
Total frames rendered: 1
Janky frames: 1 (100.00%)
E
}
svc; bash "$D/service.sh"; snap
cp "$ROOT/dump.package" "$ROOT/dump.keep"; echo '    pkgFlags=[ SYSTEM HAS_CODE UPDATED_SYSTEM_APP ]' >> "$ROOT/dump.package"; bash "$D/webui.sh" state > "$ROOT/st1" 2>/dev/null; sed -i 's/ SYSTEM HAS/ HAS/' "$ROOT/dump.package"; bash "$D/webui.sh" state > "$ROOT/st2" 2>/dev/null; cp "$ROOT/dump.keep" "$ROOT/dump.package"
ok '诊断：App 能不能控制杜比（系统应用身份）' 'grep -q "good.杜比 App 控制杜比.正常" "$ROOT/st1" && grep -q "bad.杜比 App 控制杜比.系统没把 App 当成系统应用" "$ROOT/st2"'
ok '诊断：App 编译好了，没在运行就没有掉帧统计' 'it feature good "杜比 App 界面" "已编译成本机代码。App 没在运行，没有掉帧统计$"'
gfx 1234 '56 (4.54%)' > "$ROOT/dump.gfxinfo"; snap; ui logs > "$W/log"
ok '诊断：App 在运行时给出掉帧数' 'it feature good "杜比 App 界面" "已编译成本机代码。打开以来画了 1234 帧，掉帧 56 (4.54%)$"'
ok '诊断：日志里有编译记录和掉帧明细，只取整个 App 的那一份' 'grep -qx "编译状态：speed" "$W/log" && grep -qx "编译后：speed" "$W/log" && grep -qx "99th percentile: 17ms" "$W/log" && grep -qx "99th gpu percentile: 6ms" "$W/log" && grep -qx "Number Slow UI thread: 7" "$W/log" && [ "$(grep -c "^Total frames rendered" "$W/log")" = 1 ]'
echo '      arm64: [status=verify] [reason=install] [primary-abi]' > "$ROOT/dump.package"; gfx 0 '0 (0.00%)' > "$ROOT/dump.gfxinfo"; snap
ok '诊断：还没编译会指出来' 'it feature bad "杜比 App 界面" "还没编译好（verify）.*自动编译.*重启一次.*App 没在运行"'
# 正在运行的进程用上没有：看它映射进来的代码
echo '      arm64: [status=speed] [reason=cmdline] [primary-abi]' > "$ROOT/dump.package"; gfx 1234 '56 (4.54%)' > "$ROOT/dump.gfxinfo"
echo 4321 > "$ROOT/pid.org.lunaris.dolby"; mkdir -p "$ROOT/proc/4321"
odex='/data/app/~~a==/org.lunaris.dolby-b==/oat/arm64/base'
printf '7000-8000 r--p 00000000 fe:38 11      %s.odex (deleted)\n8000-9000 r--s 00000000 fe:38 12      %s.vdex\n9000-a000 r-xp 00000000 fe:38 13      /system/lib64/libc.so\n' "$odex" "$odex" > "$ROOT/proc/4321/maps"; snap; ui logs > "$W/log"
ok '诊断：编译好了但进程是之前启动的，说明要重启' 'it feature bad "杜比 App 界面" "已编译成本机代码，但正在运行的 App 是编译之前启动的.*重启手机后生效。打开以来画了 1234 帧" && grep -q "^正在运行的 App：是编译之前启动的" "$W/log"'
printf '8000-9000 r-xp 00200000 fe:38 11      %s.odex\n' "$odex" >> "$ROOT/proc/4321/maps"; snap; ui logs > "$W/log"
ok '诊断：进程用的是编译好的代码' 'it feature good "杜比 App 界面" "已编译成本机代码。打开以来画了 1234 帧" && grep -q "^正在运行的 App：用的是编译好的代码" "$W/log"'
rm -f "$ROOT/pid.org.lunaris.dolby" "$ROOT/dump.package"; snap
ok '诊断：查不到编译状态不算出错' 'it feature off "杜比 App 界面" "没查到编译状态"'

# WebUI 诊断里的虚拟低音、声场扩展：App 存的设置 + 核心的回应
svc; bash "$D/service.sh"
app="$ROOT/data/user_de/0/org.lunaris.dolby/shared_prefs"; mkdir -p "$app"
prefs() { # 文件，后面每个参数一行
  local f="$app/$1.xml"; shift
  { echo "<?xml version='1.0' encoding='utf-8' standalone='yes' ?>"; echo '<map>'; printf '    %s\n' "$@"; echo '</map>'; } > "$f"
}
core() { sed -i '/^debug.mio.dolby.field=/d' "$ROOT/props"; rm -f "$ROOT/field.play" "$ROOT/field.old"; [ -z "$1" ] || echo "play $1 fs=48000 ch=${CH:-2} vbm=3 $2" > "$ROOT/field.play"; snap; }
core
ok '诊断：什么都没设过，按场景默认，不算出错' 'it feature good 虚拟低音 "“动态”场景：外放“原厂”" && it feature off 声场扩展 "“动态”场景：外放“标准”，耳机“关闭”$"'
prefs dolby_prefs '<boolean name="dolby_enable" value="true" />' '<string name="dolby_profile">2</string>'
prefs profile_2 '<boolean name="dolby_virtual_bass" value="true" />' '<int name="dolby_virtual_bass_level" value="3" />' '<int name="dolby_speaker_width" value="3" />' '<int name="dolby_headphone_width" value="1" />' '<boolean name="dolby_bass" value="false" />'
core
ok '诊断：没在放歌时只显示设置，并说明怎么看' 'it feature good 虚拟低音 "“音乐”场景：外放“最强”。现在没在放歌.*放着歌再打开" && it feature good 声场扩展 "“音乐”场景：外放“最宽”，耳机“较宽”。现在没在放歌"'
core 'code=115 out=0' 'low=-25 add=-38 song=-33'
ok '诊断：外放放歌时，显示核心正在用的和加了多少' 'it feature good 虚拟低音 "“音乐”场景：外放“最强”，核心正在处理：刚才低音 -25 dB，加上的谐波 -38 dB，歌本身 -33 dB" && it feature good 声场扩展 "“音乐”场景：外放“最宽”，耳机“较宽”。现在是外放，核心正在用“最宽”"'
ok '诊断：临时文件用完就删' '! ls "$D/.runtime/" | grep -q field'
core 'code=115 out=0' 'low=-95 add=-90 song=-40'
ok '诊断：没有低音就直说' 'it feature good 虚拟低音 ".*刚才没什么低音"'
core 'code=121 out=1' 'low=-120 add=-120 song=-120'
ok '诊断：接着耳机' 'it feature good 虚拟低音 ".*现在接着耳机，虚拟低音只在外放时起作用" && it feature good 声场扩展 ".*现在接着耳机，核心正在用“较宽”"'
core 'code=100 out=0' 'low=-120 add=-120 song=-120'
ok '诊断：核心用的和设置不同，会指出来' 'it feature bad 虚拟低音 ".*但核心用的是“原厂”" && it feature bad 声场扩展 ".*但核心给外放用的是“标准”"'
core; echo 'play code=115 out=0 fs=48000 ch=2 vbm=3 low=-30 add=-42 song=-36' > "$ROOT/field.old"; snap
ok '诊断：核心没马上回应，就看最近 15 秒的日志' 'it feature good 虚拟低音 ".*低音 -30 dB，加上的谐波 -42 dB，歌本身 -36 dB" && grep -q -- "-d -T [0-9][0-9]-[0-9][0-9] [0-9:]*.000 -s DolbyField:I" "$ROOT/logcat.args"'
ui logs > "$W/st"
ok '诊断：日志里有原始设置和核心的回应' 'grep -q "^当前场景 2，杜比开关 true" "$W/st" && grep -q "^场景 2 音乐： virtual_bass=true virtual_bass_level=3 speaker_width=3 headphone_width=1 bass=false$" "$W/st" && grep -q "^核心现在：play code=115 out=0" "$W/st"'
prefs profile_2 '<boolean name="dolby_speaker_crosstalk" value="true" />' '<int name="dolby_speaker_width" value="3" />' '<int name="dolby_virtual_bass_level" value="2" />'; core 'code=134 out=0' 'low=-28 add=-40 song=-35'
ok '诊断：横屏环绕正在用' 'it feature good 声场扩展 "“音乐”场景：外放“横屏环绕”，耳机“关闭”。现在是外放，核心正在用“横屏环绕”" && it feature good 虚拟低音 ".*外放“强”，核心正在处理"'
core 'code=102 out=0' 'low=-28 add=-40 song=-35'
ok '诊断：横屏环绕没用上，会指出来' 'it feature bad 声场扩展 ".*外放“横屏环绕”.*但核心给外放用的是“标准”"'
prefs profile_2 '<boolean name="dolby_speaker_crosstalk" value="true" />' '<boolean name="dolby_spk_virtualizer" value="true" />'; core 'code=100 out=0' 'low=-120 add=-120 song=-120'
ok '诊断：横屏环绕被虚拟环绕挤掉，说明原因' 'it feature bad 声场扩展 ".*“虚拟环绕”也开着，横屏环绕让开了"'
prefs profile_2 '<int name="dolby_headphone_style" value="1" />' '<int name="dolby_headphone_width" value="2" />'; core 'code=126 out=1' 'low=-28 add=-120 song=-35'
bash "$D/webui.sh" state fast > "$ROOT/st.fast" 2>/dev/null
ok '诊断：快速状态只报版本、元模块和启用没有' 'grep -q "^version" "$ROOT/st.fast" && grep -q "^active.stable\|^active.checking" "$ROOT/st.fast" && ! grep -q "系统服务\|gamemode" "$ROOT/st.fast"'
ok '诊断：空间音频声场默认原厂' 'it feature good 空间音频声场 "原厂$"'
ok '诊断：耳机空间风格正在用，宽度也认得' 'it feature good 耳机空间风格 "“音乐”场景：“清澈”，核心正在用$" && it feature good 声场扩展 ".*现在接着耳机，核心正在用“宽”"'
core 'code=122 out=1' 'low=-28 add=-120 song=-35'
ok '诊断：耳机空间风格没用上，会指出来' 'it feature bad 耳机空间风格 ".*“清澈”，但核心用的是“标准”"'
core 'code=100 out=0' 'low=-28 add=-120 song=-35'
ok '诊断：外放时说明空间风格接上耳机才起作用' 'it feature good 耳机空间风格 ".*现在是外放，接上耳机才起作用"'
prefs profile_2 '<int name="dolby_headphone_style" value="2" />' '<boolean name="dolby_virtualizer" value="false" />'; core 'code=128 out=1' 'low=-28 add=-120 song=-35'
ok '诊断：虚拟环绕关着，说明空间风格用不上，不算出错' 'it feature off 耳机空间风格 ".*“房间”。“虚拟环绕”关着"'
prefs profile_2 '<int name="dolby_headphone_style" value="1" />' '<boolean name="dolby_virtualizer" value="false" />'; CH=12 core 'code=124 out=1' 'low=-28 add=-120 song=-35'
ok '诊断：虚拟环绕关着、空间音频在渲染时，只说空间音频，不叫人去开虚拟环绕' 'it feature good 耳机空间风格 "“音乐”场景：“清澈”。现在空间音频开着，声场由它渲染，这一项不起作用$"'
prefs profile_2 '<int name="dolby_headphone_style" value="2" />' '<int name="dolby_headphone_width" value="3" />'; CH=12 core 'code=131 out=1' 'low=-28 add=-120 song=-35'
ok '诊断：空间音频在渲染时，说明空间风格、声场扩展不起作用' 'it feature good 耳机空间风格 "“音乐”场景：“房间”。现在空间音频开着，声场由它渲染，这一项不起作用$" && it feature good 声场扩展 ".*耳机“最宽”。现在空间音频开着，声场由它渲染，这一项不起作用$"'

# 正在放的声音走了哪条路。每路声音、杜比那几行的写法照真机 2026-12-23 的 dumpsys
mkdir -p "$ROOT/data/system"; printf 'com.maxmpz.audioplayer 10475 0 /data/user/0/com.maxmpz.audioplayer x\ncom.apple.android.music 10515 0 /data/user/0/com.apple.android.music x\n' > "$ROOT/data/system/packages.list"
cat > "$ROOT/dump.media.audio_policy" <<'EOF'
  1. Port ID: 1; I/O handle: 13; IOProfile name:low_latency_out; Latency: 61; 0x0006 (AUDIO_OUTPUT_FLAG_PRIMARY|AUDIO_OUTPUT_FLAG_FAST)
  4. Port ID: 10; I/O handle: 37; IOProfile name:deep_buffer_out; Latency: 129; 0x0008 (AUDIO_OUTPUT_FLAG_DEEP_BUFFER)
  7. Port ID: 40; I/O handle: 765; IOProfile name:spatializer; Latency: 129; 0x40000 (AUDIO_OUTPUT_FLAG_SPATIALIZER)
 Spatializer:
  Supported levels: [ NONE MULTICHANNEL BED_PLUS_OBJECTS], mLevel: MULTICHANNEL
  Num Active Tracks: 1
  EffectHandle: 0x0
EOF
track() { # 编号 进程/UID 声道 采样率 用途 音量 最后几栏
  printf '            %s    yes   %s    1665     486 A  0x000 00000001 %s  %s  3   %s  0    %s     0     0     0           -2      false 00001E00   1924    1924 A         0        0      false        false  %s\n' "$@"
}
fx() { printf '    1 effects for session 0\n\tEffect ID 35:\n\t\tSession State Registered Internal Enabled Suspended:\n\t\t00000   003   y          n        y       %s\n\t\t- name: %s\n' "$1" "$2"; }
thread() { # 输出（十六进制） 类型 类型名 采样率，后面是这个输出里的内容
  printf 'Output thread 0xb4000079ec84ef80, name AudioOut_%s, tid 11795, type %s (%s):\n  Standby: no\n  Sample rate: %s Hz\n' "$1" "$2" "$3" "$4"; cat
  printf '  Local log:\n   12-23 13:54:45.871 removeTrack_l (0xb400007849b7b138)          72    yes   17246/  10515     513     146 T  0x004 00000005 00000003  48000  3   1  0    -2\n'
}
now() { cat > "$ROOT/dump.media.audio_flinger"; sed -i '/^debug.mio.dolby.spat=/d' "$ROOT/props"; echo "debug.mio.dolby.spat=$1" >> "$ROOT/props"; snap; }
rm -f "$ROOT/dump.media.audio_flinger"; snap
ok '诊断：没有声音在放' 'it feature off 正在放的声音 "没有。放着歌再打开这一页"'
{ thread 25 0 MIXER 48000 < /dev/null; { track 220 '17892/  10475' 00000003 48000 1 -2 '198.37 t    1    0   0      1    1'; fx n DAP; fx n 'Oplus Spatializer Effect'; } | thread 2FD 7 SPATIALIZER 48000; } | now 2
ok '诊断：双声道歌曲进了空间音频，也经过杜比' 'it feature good 正在放的声音 "com.maxmpz.audioplayer：2 声道 48000 Hz，经过杜比，经过空间音频（spatializer，48000 Hz）$"'
{ track 224 '29677/  10515' 00000003 48000 1 -2 '198.37 t    0    1   2      0    1'; fx y DAP; } | thread 25 0 MIXER 48000 | now 1
ok '诊断：双声道歌曲被全息音频接走，会指出来' 'it feature bad 正在放的声音 "com.apple.android.music：2 声道 48000 Hz，杜比被系统停着，被系统的全息音频接走，没进空间音频（deep_buffer_out，48000 Hz）$"'
{ track 224 '29677/  10515' 00000003 44100 1 -2 '198.37 t    0    0   0      0    0'; fx n DAP; } | thread 25 0 MIXER 48000 | now 0
ok '诊断：空间音频关着时只看杜比' 'it feature good 正在放的声音 "com.apple.android.music：2 声道 44100 Hz，经过杜比，空间音频没开（deep_buffer_out，48000 Hz）$"'
{ track 224 '29677/  10515' 00000003 44100 1 -2 '198.37 t    0    0   0      0    0'; fx n DAP; } | thread 25 0 MIXER 48000 | now 1
ok '诊断：没开双声道头部追踪时，双声道歌曲不进空间音频是正常的' 'it feature good 正在放的声音 ".*经过杜比，没进空间音频（普通歌曲默认不进，可在杜比 App 的“高级”里打开）"'
echo ro.audio.stereo_spatialization_enabled=true >> "$ROOT/props"; snap
ok '诊断：开了双声道头部追踪，歌却没进空间音频，会指出来' 'it feature bad 正在放的声音 ".*经过杜比，没进空间音频，手动切一首试试（deep_buffer_out"'
{ track 225 '29677/  10515' 00000003 48000 14 -2 '198.37 t    0    0   0      0    0'; fx n DAP; } | thread D 0 MIXER 48000 | now 1
ok '诊断：游戏的低延迟声音本来就不进空间音频，不算出错' 'it feature good 正在放的声音 ".*经过杜比，没进空间音频"'
sed -i '/^ro.audio.stereo_spatialization_enabled=/d' "$ROOT/props"
track 230 '29677/  10515' 0002D63F 48000 1 -2 '1058.53 t    0    0   0      0    0' | thread D 0 MIXER 48000 | now 0
ok '诊断：没经过杜比会指出来' 'it feature bad 正在放的声音 "com.apple.android.music：12 声道 48000 Hz，没经过杜比，空间音频没开（low_latency_out，48000 Hz）$"'
prefs dolby_prefs '<boolean name="dolby_enable" value="false" />' '<string name="dolby_profile">2</string>'; snap
ok '诊断：杜比在 App 里关着就不算出错' 'it feature good 正在放的声音 ".*12 声道 48000 Hz，杜比在 App 里关着，空间音频没开"'
prefs dolby_prefs '<boolean name="dolby_enable" value="true" />' '<string name="dolby_profile">2</string>'
track 231 '900/  10999' 00000003 192000 1 -2 'new' | thread 165 1 DIRECT 192000 | now 1
ok '诊断：直通的歌说明不经过杜比，不算出错；不认识的应用写 UID' 'it feature good 正在放的声音 "UID 10999：2 声道 192000 Hz，直通或硬件解码，不经过杜比和空间音频"'
{ track 1 '29677/  10515' 00000003 48000 1 -inf '198.37 t    0    0   0      1    0'; track 2 '17892/  10475' 00000003 48000 1 -2 '198.37 t    1    0   0      1    1'; fx n DAP; } | thread 2FD 7 SPATIALIZER 48000 | now 2
ok '诊断：几路声音同时在时，挑没静音的那一路' 'it feature good 正在放的声音 "com.maxmpz.audioplayer：.*经过空间音频"'
ui logs > "$W/st"
ok '诊断：日志里每一路声音一行，带系统的空间音频状态' 'grep -q "^—— 正在放的声音$" "$W/st" && grep -q "^com.maxmpz.audioplayer 用途 1：2 声道 48000 Hz → spatializer 类型 7 48000 Hz，杜比 on，空间音频效果 no，进空间音频 1，全息音频 0 场景 0$" "$W/st" && grep -q "^com.apple.android.music .*，静音$" "$W/st" && grep -q "mLevel: MULTICHANNEL" "$W/st" && grep -q "^Num Active Tracks: 1" "$W/st"'
rm -f "$ROOT/dump.media.audio_flinger" "$ROOT/dump.media.audio_policy"; sed -i '/^debug.mio.dolby.spat=/d' "$ROOT/props"
prefs profile_2 '<int name="dolby_headphone_style" value="2" />' '<boolean name="dolby_virtualizer" value="false" />'
prefs profile_2 '<boolean name="dolby_bass" value="false" />'; core
ok '诊断：没单独设过虚拟低音时跟着低音增强' 'it feature off 虚拟低音 "“音乐”场景：外放没开"'
prefs profile_2 '<boolean name="dolby_bass" value="false" />' '<int name="dolby_virtual_bass_level" value="2" />'; core 'code=102 out=0' 'low=-28 add=-40 song=-35'
ok '诊断：选过强度就算开着' 'it feature good 虚拟低音 "“音乐”场景：外放“强”，核心正在处理"'
prefs dolby_prefs '<boolean name="dolby_enable" value="false" />' '<string name="dolby_profile">2</string>'; core
ok '诊断：杜比关着' 'it feature off 虚拟低音 "杜比音效关着" && it feature off 声场扩展 "杜比音效关着"'
prefs dolby_prefs '<string name="dolby_profile">x;rm</string>'; core 'code=abc;x out=0' ''
ok '诊断：读到不认识的内容也不出错' 'it feature good 虚拟低音 "“动态”场景：外放“原厂”。现在没在放歌" && grep -q "^oplus" "$W/st"'

svc; bash "$D/service.sh"; up="$ROOT/data/adb/modules_update/dolby_pjz110_fix"
frozen() { sed -n 's/^FREEZE_OPLUS=//p' "$1/config.conf"; }
ok 'WebUI：显示音效中心开着' 'ui state | grep -qx "$(printf "oplus\ton")"'
cp "$D/config.conf" "$W/conf"
ok 'WebUI：停用音效中心，马上生效并记账，只改这一行设置' 'ui oplus off && [ "$(cat "$ROOT/center")" = disabled ] && [ -e "$D/.runtime/$S1" ] && [ "$(diff "$W/conf" "$D/config.conf" | grep -c "^[<>]")" = 2 ] && ui state | grep -qx "$(printf "oplus\tmodule")"'
start_boot; early; pfd; gate; bash "$D/service.sh"
ok 'WebUI：停用后重启保持' '[ "$(cat "$ROOT/center")" = disabled ] && [ "$(frozen "$D")" = 1 ]'
ok 'WebUI：再打开，马上恢复' 'ui oplus on && [ "$(cat "$ROOT/center")" = enabled ] && [ ! -e "$D/.runtime/$S1" ] && cmp "$W/conf" "$D/config.conf"'
echo disabled > "$ROOT/center"
ok 'WebUI：你自己停用的能看出来，在这里也能打开' 'ui state | grep -qx "$(printf "oplus\tuser")" && ui oplus on && [ "$(cat "$ROOT/center")" = enabled ] && [ "$(frozen "$D")" = 0 ]'
touch "$ROOT/fail_disable"
ok 'WebUI：停用没成功就报错，设置不变' '! ui oplus off 2> "$W/err" && grep -q 停用没有成功 "$W/err" && [ "$(frozen "$D")" = 0 ] && ui state | grep -qx "$(printf "oplus\ton")"'
rm -f "$ROOT/fail_disable"; mkdir -p "$up/.runtime"; cp "$D/config.conf" "$up/"
ok 'WebUI：刷了新版还没重启时，新版的设置和记账也跟着改' 'ui oplus off && [ "$(frozen "$up")" = 1 ] && [ -e "$up/.runtime/$S1" ] && ui oplus on && [ "$(frozen "$up")" = 0 ] && [ ! -e "$up/.runtime/$S1" ]'
sed -i /^FREEZE_OPLUS=/d "$D/config.conf"
ok 'WebUI：设置里没有这一行就补上' 'ui oplus off && [ "$(frozen "$D")" = 1 ]'
echo absent > "$ROOT/center"
ok 'WebUI：系统里没有音效中心就不给开关' 'ui state | grep -qx "$(printf "oplus\tnone")"'
ok 'WebUI：不认识的命令报错' '! ui 2>/dev/null && ! ui oplus 2>/dev/null && ! ui games 2>/dev/null && ! ui games drop a.b 2>/dev/null'
ok 'WebUI：打进了包，执行按钮去掉了' '[ -s "$TPL/webroot/index.html" ] && [ -s "$TPL/webroot/app.js" ] && [ -s "$TPL/webroot/style.css" ] && [ ! -e "$TPL/action.sh" ]'

# 清单换接
new; start_boot; early; pfd; touch "$ROOT/fail_nm"; gate
ok '规则加不上：改回挂载，照常可用' 'ours && [ "$(mounts)" = 2 ] && grep -q GATE_OK "$P/gate.log" && [ ! -e "$P/blocked" ]'
good_service; bash "$D/service.sh"
ok '规则加不上：稳定检查也能通过' 'grep -q STABLE "$D/.runtime/service.log"'
new; start_boot; early; pfd; touch "$ROOT/nm_wrong"; gate
ok '规则内容不对：撤掉规则，改回挂载' 'ours && [ "$(mounts)" = 2 ] && [ ! -e "$P/blocked" ]'
new; start_boot; early; pfd; touch "$ROOT/fail_umount"; gate
ok '挂载卸不掉：保留挂载，不加规则' 'ours && [ "$(mounts)" = 2 ] && [ ! -e "$ROOT/orphans" ] && grep -q GATE_OK "$P/gate.log"'
new; start_boot; early; pfd; echo x >> "$D/early/vintf/clearkey.xml"; gate
ok '备用清单损坏：只保留那一个挂载' 'ours && [ "$(mounts)" = 1 ] && grep -q GATE_OK "$P/gate.log"'
new; start_boot; early; pfd; touch "$ROOT/fail_nm"; echo 3 > "$ROOT/fail_bind"; gate
ok '规则和挂载都失败：停用并重启一次' 'grep -q 换接失败 "$P/blocked" && [ "$(wc -l < "$ROOT/reboots")" = 1 ]'
start_boot; early; pfd; gate
ok '规则和挂载都失败：重启后是原系统' 'stock && ! bound && [ ! -e "$ROOT/reboots" ]'

# 音效中心
svc; sed -i 's/^FREEZE_OPLUS=.*/FREEZE_OPLUS=1\r/' "$D/config.conf"; bash "$D/service.sh"
ok '设为停用：稳定后停用并记账' '[ "$(cat "$ROOT/center")" = disabled ] && [ -e "$D/.runtime/$S1" ]'
sed -i 's/^FREEZE_OPLUS=.*/FREEZE_OPLUS=0/' "$D/config.conf"; start_boot; early; pfd; gate; bash "$D/service.sh"
ok '改回不停用：自动恢复' '[ "$(cat "$ROOT/center")" = enabled ] && [ ! -e "$D/.runtime/$S1" ]'
svc; echo disabled > "$ROOT/center"; bash "$D/service.sh"
ok '你自己停用的：默认不去动它' '[ "$(cat "$ROOT/center")" = disabled ]'
svc; echo disabled > "$ROOT/center"; sed -i 's/^FREEZE_OPLUS=.*/FREEZE_OPLUS=1/' "$D/config.conf"; bash "$D/service.sh"
ok '你自己停用的：不记到模块名下' '[ ! -e "$D/.runtime/$S1" ]'
svc; touch "$ROOT/fail_disable"; sed -i 's/^FREEZE_OPLUS=.*/FREEZE_OPLUS=1/' "$D/config.conf"; bash "$D/service.sh"
ok '停用失败：不记账，不留脚本' '[ ! -e "$D/.runtime/$S1" ] && [ ! -e "$GUARD" ]'
svc; ui oplus off; bash "$D/service.sh"; booted
ok '模块还在用：开机后的恢复脚本什么都不做' '[ "$(cat "$ROOT/center")" = disabled ] && [ -e "$GUARD" ] && [ -e "$D/.runtime/$S1" ]'
touch "$D/disable"; booted
ok '在 KernelSU 里停用模块：开机后恢复音效中心，销账，脚本自删' '[ "$(cat "$ROOT/center")" = enabled ] && [ ! -e "$GUARD" ] && [ ! -e "$D/.runtime/$S1" ]'
rm -f "$D/disable"; start_boot; early; pfd; gate; bash "$D/service.sh"
ok '再启用模块：按设置重新停用，恢复脚本也重新放好' '[ "$(cat "$ROOT/center")" = disabled ] && [ -e "$GUARD" ] && [ -e "$D/.runtime/$S1" ]'
touch "$D/disable" "$ROOT/fail_pm"; booted
ok '恢复没成功：脚本留着，下次开机再试' '[ -e "$GUARD" ] && rm "$ROOT/fail_pm" && booted && [ "$(cat "$ROOT/center")" = enabled ] && [ ! -e "$GUARD" ]'
svc; ui oplus off; echo absent > "$ROOT/center"; touch "$D/disable"; booted
ok '停用模块时系统里已没有音效中心：脚本不留着' '[ ! -e "$GUARD" ]'
svc; ui oplus off; bash "$D/service.sh"; rm -f "$GUARD"; start_boot; early; pfd; gate; bash "$D/service.sh"
ok '从旧版更新上来：开机时补放恢复脚本' '[ -e "$GUARD" ]'
ok '在页面里打开音效中心：恢复脚本一起删掉' 'ui oplus on && [ ! -e "$GUARD" ]'
svc; ui oplus off; echo enabled > "$ROOT/center"
ok '停用后被别处打开的：还能再停用' 'ui oplus off && [ "$(cat "$ROOT/center")" = disabled ]'
svc; echo absent > "$ROOT/center"; sed -i 's/^FREEZE_OPLUS=.*/FREEZE_OPLUS=1/' "$D/config.conf"; bash "$D/service.sh"
ok '没有音效中心：跳过' '[ ! -e "$D/.runtime/$S1" ] && grep -q STABLE "$D/.runtime/service.log"'
svc; sed -i 's/^FREEZE_OPLUS=.*/FREEZE_OPLUS=1/' "$D/config.conf"; bash "$D/service.sh"; echo 测试 > "$P/blocked"; start_boot; early; pfd; bash "$D/service.sh"
ok '保护触发后：恢复音效中心' '[ "$(cat "$ROOT/center")" = enabled ] && [ ! -e "$D/.runtime/$S1" ]'

# AC4 的 7.1.4 开关
svc; sed -i 's/^AC4_MC=.*/AC4_MC=0/' "$D/config.conf"; : > "$ROOT/setprops"; bash "$D/service.sh"
ok 'AC4：设为 0 就不打开' '! grep -q debug.mio.dolby.ac4 "$ROOT/setprops" && grep -q STABLE "$D/.runtime/service.log"'
svc; sed -i 's/^AC4_IMS=.*/AC4_IMS=1/' "$D/config.conf"; : > "$ROOT/setprops"; bash "$D/service.sh"
ok 'AC4_IMS：设为 1 时 IMS 交空间音频，7.1.4 与调音照开' 'grep -qx "debug.mio.dolby.ac4ims 1" "$ROOT/setprops" && grep -qx "debug.mio.dolby.ac4mc 12" "$ROOT/setprops" && grep -qx "AC4_IMS 1" "$D/.runtime/service.log"'
svc; sed -i '/^AC4_IMS=/d; /^AC4_TUNE=/d' "$D/config.conf"; : > "$ROOT/setprops"; bash "$D/service.sh"
ok 'AC4_IMS/TUNE：设置里没有这两项按默认（IMS=0、TUNE=2）' 'grep -qx "debug.mio.dolby.ac4ims 0" "$ROOT/setprops" && grep -qx "debug.mio.dolby.ac4tune 2" "$ROOT/setprops"'
svc; sed -i 's/^AC4_TUNE=.*/AC4_TUNE=0/' "$D/config.conf"; : > "$ROOT/setprops"; bash "$D/service.sh"
ok 'AC4_TUNE：设为 0 时关闭调音' 'grep -qx "debug.mio.dolby.ac4tune 0" "$ROOT/setprops" && grep -qx "AC4_TUNE 0" "$D/.runtime/service.log"'
svc; sed -i 's/^AC4_TUNE=.*/AC4_TUNE=3/' "$D/config.conf"; : > "$ROOT/setprops"; bash "$D/service.sh"
ok 'AC4_TUNE：设为 3 时开启 3 档调音' 'grep -qx "debug.mio.dolby.ac4tune 3" "$ROOT/setprops" && grep -qx "AC4_TUNE 3" "$D/.runtime/service.log"'
# 索尼 DSEE：带不带看 files.tsv 里有没有转接库
sony() { printf 'system/vendor/lib64/soundfx/libsdsee.so\t/vendor/lib64/soundfx/libsdsee.so\t1\tx\n' >> "$D/files.tsv"; }
svc; sed -i '/libsdsee/d' "$D/files.tsv"; sed -i 's/^DSEE=.*/DSEE=1/' "$D/config.conf"; : > "$ROOT/setprops"; bash "$D/service.sh"
ok 'DSEE：不带它的包什么都不做，页面也不显示' '! grep -q mio.dsee "$ROOT/setprops" && ! bash "$D/webui.sh" state 2>/dev/null | grep -q "^dsee" && ! bash "$D/webui.sh" dsee on 2>/dev/null'
svc; sed -i '/libsdsee/d' "$D/files.tsv"; sony; : > "$ROOT/setprops"; bash "$D/service.sh"
ok 'DSEE：默认关着，开机设为 0' 'grep -qx DSEE=0 "$D/config.conf" && grep -qx "debug.mio.dsee 0" "$ROOT/setprops" && grep -qx "DSEE 0" "$D/.runtime/service.log" && bash "$D/webui.sh" state 2>/dev/null | grep -q "^dsee.off"'
: > "$ROOT/setprops"; bash "$D/webui.sh" dsee on; a=$?; sed -i '/^debug.mio.dsee=/d' "$ROOT/props"; bash "$D/webui.sh" state > "$ROOT/st.d0" 2>/dev/null; echo debug.mio.dsee=1 >> "$ROOT/props"; bash "$D/webui.sh" state > "$ROOT/st.d1" 2>/dev/null
ok 'DSEE：页面打开马上生效并保存；没生效就说明' '[ $a = 0 ] && grep -qx DSEE=1 "$D/config.conf" && grep -qx "debug.mio.dsee 1" "$ROOT/setprops" && grep -q "^dsee.bad.*重启" "$ROOT/st.d0" && grep -q "^dsee.on.*普通档" "$ROOT/st.d1"'
: > "$ROOT/setprops"; bash "$D/webui.sh" dsee 2; bash "$D/webui.sh" dsee 9 2>/dev/null; a=$?
ok 'DSEE：高码率档能设，不认得的不收' '[ $a != 0 ] && grep -qx DSEE=2 "$D/config.conf" && [ "$(cat "$ROOT/setprops")" = "debug.mio.dsee 2" ]'
bash "$D/webui.sh" dsee off; ok 'DSEE：能关掉' 'grep -qx DSEE=0 "$D/config.conf" && tail -n 1 "$ROOT/setprops" | grep -qx "debug.mio.dsee 0"'; sed -i '/^debug.mio.dsee=/d' "$ROOT/props"
svc; sed -i 's/^FIX_SPAT=.*/FIX_SPAT=0/' "$D/config.conf"; : > "$ROOT/setprops"; bash "$D/service.sh"
ok 'AC4：不配合空间音频时不打开' '! grep -q debug.mio.dolby.ac4 "$ROOT/setprops"'
new; sed -i 's/fp1/fp2/' "$ROOT/props"; start_boot; early; pfd; good_service; : > "$ROOT/setprops"; bash "$D/service.sh"
ok 'AC4：模块本次没生效就不打开' '! grep -q debug.mio.dolby.ac4 "$ROOT/setprops" && grep -q INACTIVE "$D/.runtime/service.log"'
svc; : > "$ROOT/setprops"; bash "$D/post-fs-data.sh"
ok 'AC4：post-fs-data 阶段不用 setprop（会卡开机）' '! grep -q . "$ROOT/setprops" && ! grep -v resetprop "$D/post-fs-data.sh" | grep -q setprop'

# 杜比 App 与卸载
svc; echo "$ROOT/data/app/mine/base.apk" > "$ROOT/app"; bash "$D/service.sh"
ok 'App：你原来装的不记到模块名下' '[ ! -e "$D/.runtime/app-installed-by-module" ]'
svc; touch "$ROOT/fail_install"; bash "$D/service.sh"
ok 'App：安装失败不记账' '[ ! -e "$D/.runtime/app-installed-by-module" ]'
svc; touch "$ROOT/fail_pm"; bash "$D/service.sh"
ok 'App：包管理没响应就不装' '[ ! -e "$ROOT/installs" ] && grep -q APP_SKIP "$D/.runtime/service.log"'
settle() { # 等卸载脚本的后台部分结束，最多 20 秒
  if ! command -v pgrep >/dev/null; then /usr/bin/sleep 5; return; fi
  for i in $(seq 200); do pgrep -f "$D/uninstall.sh" >/dev/null || return; /usr/bin/sleep 0.1; done
}
svc; sed -i 's/^FREEZE_OPLUS=.*/FREEZE_OPLUS=1/' "$D/config.conf"; bash "$D/service.sh"; mkdir -p "$ROOT/data/vendor/dolby"; echo db > "$ROOT/data/vendor/dolby/x"
rm -f "$GUARD"; bash "$D/uninstall.sh"; rm -rf "$D"; settle
ok '卸载：恢复音效中心，不留脚本' '[ "$(cat "$ROOT/center")" = disabled ] && booted && [ "$(cat "$ROOT/center")" = enabled ] && [ ! -e "$GUARD" ]'
ok '卸载：卸掉模块装的 App' '[ ! -e "$ROOT/app" ]'
ok '卸载：清掉早期文件，保留杜比数据' '[ ! -e "$P" ] && [ -e "$ROOT/data/vendor/dolby/x" ]'
svc; echo "$ROOT/data/app/mine/base.apk" > "$ROOT/app"; bash "$D/service.sh"; rm -f "$ROOT/pmlog"; bash "$D/uninstall.sh"; settle
ok '卸载：你自己装的 App 不动，也不碰音效中心' '[ -e "$ROOT/app" ] && [ ! -e "$ROOT/pmlog" ]'

# 系统播放器 AC3
PL=system_ext/lib64/liboplusmediaplayerservice.so
NU=system/lib64/libmediaplayerservice.so
WITH_NU=
NUV=17.0.1.202   # 模拟的系统版本：17.0.1.202 或 17.0.2.300
nuv() { # 这个版本的代码段位置、调用处、补丁放哪、改好的调用指令
  case $NUV in
    17.0.1.202) NT=0007b000 NC=d62d8 NA=17e580 NB=aaa00294 ;;
    17.0.2.300) NT=0007c000 NC=d74b0 NA=17f760 NB=aca00294 ;;
  esac
}
nhex() { dd if="$ROOT/proc/77/mem" bs=1 skip=$((0x4100000 + 0x$1)) count=${2:-4} 2>/dev/null | od -An -v -tx1 | tr -d ' \n'; }
nput() { printf "$2" | dd of="$ROOT/proc/77/mem" bs=1 seek=$((0x4100000 + 0x$1)) conv=notrunc 2>/dev/null; }
hex() { dd if="$ROOT/proc/77/mem" bs=1 skip=$((0x4000000 + 0x$1)) count=4 2>/dev/null | od -An -tx1 | tr -d ' \n'; }
fresh_player() { # 系统播放器刚启动：内存里是原来的指令
  mkdir -p "$ROOT/proc/77" "$ROOT/system_ext/lib64"
  echo lib > "$ROOT/$PL"
  sed -i "s/^PLAYER_STOCK=.*/PLAYER_STOCK=$(h "$ROOT/$PL")/" "$D/stock.conf"
  rm -f "$ROOT/proc/77/mem"; truncate -s $((0x4030000)) "$ROOT/proc/77/mem"
  printf '\000\003\000\064' | dd of="$ROOT/proc/77/mem" bs=1 seek=$((0x401b454)) conv=notrunc 2>/dev/null
  printf '\340\004\000\064' | dd of="$ROOT/proc/77/mem" bs=1 seek=$((0x401bdfc)) conv=notrunc 2>/dev/null
  { echo "04000000-0400e000 r--p 00000000 fe:14 1 $ROOT/$PL"; echo "0400e000-04021000 r-xp 0000e000 fe:14 1 $ROOT/$PL"; } > "$ROOT/proc/77/maps"
  if [ -n "$WITH_NU" ]; then
    nuv; mkdir -p "$ROOT/system/lib64"; echo "nu $NUV" > "$ROOT/$NU"
    # 只把这个版本登记的校验值换成假库的，其他版本照旧
    sed -i "/^NUPLAYER_STOCK=/s/[0-9a-f]\{64\}:$NT:$NUV/$(h "$ROOT/$NU"):$NT:$NUV/" "$D/stock.conf"
    truncate -s $((0x4300000)) "$ROOT/proc/77/mem"
    nput $NC '\150\007\111\071'
    printf '%08x-%08x r--p 00000000 fe:14 2 %s\n%08x-%08x r-xp %s fe:14 2 %s\n' $((0x4100000)) $((0x4100000 + 0x$NT)) "$ROOT/$NU" \
      $((0x4100000 + 0x$NT)) $((0x4100000 + 0x$NT + 0x104000)) $NT "$ROOT/$NU" >> "$ROOT/proc/77/maps"
  fi
  sed -i '/svc_debug_pid.media=/d' "$ROOT/props"; echo init.svc_debug_pid.media=77 >> "$ROOT/props"
}
play() { echo "$1.0" > "$ROOT/proc/uptime"; bash "$D/player.sh"; }
pl() { new; start_boot; early; pfd; gate; fresh_player; }
plog() { grep -q "$1" "$D/.runtime/player.log"; }
fixed() { [ "$(hex 1b454)" = 18000014 ] && [ "$(hex 1bdfc)" = 27000014 ]; }
untouched() { [ "$(hex 1b454)" = 00030034 ] && [ "$(hex 1bdfc)" = e0040034 ]; }
ok 'AC3：两处指令表正确' '[ "$(cut -f1-3 "$TPL/player.tsv" | tr "\t\n" "  ")" = "1b454 00030034 18000014 1bdfc e0040034 27000014 " ]'
ok 'AC3：系统播放器启动时会自动运行' 'grep -qx "on property:init.svc.media=running" "$TPL/initrc/dolby.rc" && [ "$(tail -n 1 "$TPL/initrc/dolby.rc")" = "    start mio-dolby-player" ]'
pl; before=$(h "$ROOT/$PL"); play 20
ok 'AC3：两处都改好，文件没动' 'fixed && plog "OK 已修改 2 处" && [ "$(h "$ROOT/$PL")" = "$before" ]'
ok 'AC3：其他位置一个字节都没动' '[ "$(stat -c %s "$ROOT/proc/77/mem")" = $((0x4030000)) ] && [ "$(tr -d "\000" < "$ROOT/proc/77/mem" | wc -c)" = 4 ]'
play 300
ok 'AC3：重复运行不出错' 'fixed && [ "$(grep -c "OK 已修改" "$D/.runtime/player.log")" = 2 ]'
fresh_player; play 900
ok 'AC3：系统播放器重启后重新改好' 'fixed && [ ! -e "$D/.runtime/player.off" ]'
pl; for t in 20 30 40; do fresh_player; play $t; done
ok 'AC3：快速重启两次以内还会改' 'fixed && [ ! -e "$D/.runtime/player.off" ]'
fresh_player; play 50
ok 'AC3：第三次快速重启就停手' 'untouched && grep -q 反复重启 "$D/.runtime/player.off"'
good_service; bash "$D/service.sh"; start_boot; early; pfd; gate; fresh_player; play 20
ok 'AC3：停手后下次开机也不改' 'untouched && bound && plog "OFF 系统播放器反复重启"'
sed -i 's/^FIX_AC3=.*/FIX_AC3=0/' "$D/config.conf"; play 30; sed -i 's/^FIX_AC3=.*/FIX_AC3=1/' "$D/config.conf"; play 40
ok 'AC3：改成 0 再改回 1 可以重试' 'fixed'
pl; sed -i 's/^FIX_AC3=.*/FIX_AC3=0/' "$D/config.conf"; play 20
ok 'AC3：设为不修就不改' 'untouched'
pl; echo other > "$ROOT/$PL"; play 20
ok 'AC3：系统播放器版本不同就不改' 'untouched && plog 版本不同'
pl; printf '\001' | dd of="$ROOT/proc/77/mem" bs=1 seek=$((0x401bdfc)) conv=notrunc 2>/dev/null; play 20
ok 'AC3：有一处对不上就都不改' '[ "$(hex 1b454)" = 00030034 ] && plog 和预期不同'
pl; : > "$ROOT/proc/77/maps"; play 20
ok 'AC3：库没加载就放弃' 'untouched && plog 没有加载'
pl; sed -i '/svc_debug_pid.media=/d' "$ROOT/props"; play 20
ok 'AC3：系统播放器不在就放弃' 'untouched && plog SKIP'
pl; /usr/bin/chmod 0444 "$ROOT/proc/77/mem"; play 20
ok 'AC3：写不进去会如实记录' 'untouched && plog "FAIL 没有写进去"'
pl; touch "$D/disable"; play 20
ok 'AC3：模块已停用就不改' 'untouched'
new; start_boot; fresh_player; play 20
ok 'AC3：本次开机没启用模块就不改' 'untouched'
pl; echo x > "$P/blocked"; play 20
ok 'AC3：保护已触发就不改' 'untouched'
pl; play 20; good_service; bash "$D/service.sh"
ok 'AC3：不影响稳定检查' 'grep -q STABLE "$D/.runtime/service.log"'

# 系统播放器 12 声道
WITH_NU=1
NUCODE=$(od -An -v -tx1 "$HERE/patch/out/nuplayer.bin" | tr -d ' \n')
nfixed() { [ "$(nhex $NC)" = $NB ] && [ "$(nhex $NA 72)" = "$NUCODE" ]; }
nclean() { [ "$(nhex $NC)" = 68074939 ]; }
ntab() { # 系统版本 补丁放哪的前缀 调用处 改好的调用指令
  t="$TPL/nuplayer-$1.tsv"
  [ "$(tail -n 1 "$t" | cut -f1-3 | tr "\t" " ")" = "$3 68074939 $4" ] && [ "$(wc -l < "$t")" = 18 ] && ! head -n 17 "$t" | cut -f1 | grep -qv "^$2"
}
ok '空间音频：指令表里最后才改调用的地方（17.0.1.202）' 'ntab 17.0.1.202 17e5 d62d8 aaa00294'
ok '空间音频：指令表里最后才改调用的地方（17.0.2.300）' 'ntab 17.0.2.300 17f7 d74b0 aca00294'
ok '空间音频：两版补丁代码相同，只是位置不同' '[ "$(head -n 17 "$TPL/nuplayer-17.0.1.202.tsv" | cut -f2-)" = "$(head -n 17 "$TPL/nuplayer-17.0.2.300.tsv" | cut -f2-)" ]'
ok '空间音频：两个版本都登记了' '[ "$(sed -n "s/^NUPLAYER_STOCK=\"\(.*\)\"$/\1/p" "$TPL/stock.conf" | tr " " "\n" | cut -d: -f2- | tr "\n" " ")" = "0007b000:17.0.1.202 0007c000:17.0.2.300 " ] && [ ! -e "$TPL/nuplayer.tsv" ]'
pl; play 20
ok '空间音频：两个库都改好' 'fixed && nfixed && plog "空间音频：OK 已修改 18 处" && plog "s OK 已修改 2 处"'
ok '空间音频：其他位置没动' '[ "$(tr -d "\000" < "$ROOT/proc/77/mem" | wc -c)" = $((4 + 4 + $(tr -d "\000" < "$HERE/patch/out/nuplayer.bin" | wc -c))) ]'
play 300
ok '空间音频：重复运行不出错' 'nfixed && [ "$(grep -c "空间音频：OK" "$D/.runtime/player.log")" = 2 ] && [ ! -e "$D/.runtime/player.off" ]'
pl; sed -i 's/^FIX_SPAT=.*/FIX_SPAT=0/' "$D/config.conf"; play 20
ok '空间音频：设为不管就只修 AC3' 'fixed && nclean'
pl; sed -i 's/^FIX_AC3=.*/FIX_AC3=0/' "$D/config.conf"; play 20
ok '空间音频：不修 AC3 也能单独用' 'untouched && nfixed'
pl; sed -i 's/^FIX_AC3=.*/FIX_AC3=0/; s/^FIX_SPAT=.*/FIX_SPAT=0/' "$D/config.conf"; play 20
ok '空间音频：两个都关就什么都不改' 'untouched && nclean'
pl; echo other > "$ROOT/$NU"; play 20
ok '空间音频：播放器版本不同只跳过这一项' 'fixed && nclean && plog "空间音频：SKIP 系统播放器和适配的版本不同"'
pl; nput 17e590 '\001'; play 20
ok '空间音频：空白处不空就不改' 'fixed && nclean && [ "$(nhex 17e580)" = 00000000 ] && plog "空间音频：SKIP 内容和预期不同：17e590"'
pl; nput d62d8 '\001'; play 20
ok '空间音频：调用处对不上就不改' 'fixed && [ "$(nhex 17e580)" = 00000000 ] && plog "空间音频：SKIP 内容和预期不同：d62d8"'
pl; echo other > "$ROOT/$PL"; play 20
ok '空间音频：AC3 那项跳过不影响这项' 'untouched && nfixed'
pl; for t in 20 30 40 50; do fresh_player; play $t; done
ok '空间音频：反复重启时两项都停' 'untouched && nclean && grep -q 反复重启 "$D/.runtime/player.off"'
pl; echo x > "$P/blocked"; play 20
ok '空间音频：保护已触发就不改' 'untouched && nclean'
# 系统更新到 17.0.2.300（PMA120 和 PJZ110 这一版的库相同）：库挪了位置，用那一版的指令表
NUV=17.0.2.300
pl; play 20
ok '17.0.2.300：两个库都改好' 'fixed && nfixed && plog "空间音频：OK 已修改 18 处"'
ok '17.0.2.300：旧版的位置一个字节都没动' '[ "$(nhex d62d8)" = 00000000 ] && [ "$(nhex 17e580 72 | tr -d 0)" = "" ] && [ "$(tr -d "\000" < "$ROOT/proc/77/mem" | wc -c)" = $((4 + 4 + $(tr -d "\000" < "$HERE/patch/out/nuplayer.bin" | wc -c))) ]'
pl; nput 17f770 '\001'; play 20
ok '17.0.2.300：空白处不空就不改' 'fixed && nclean && [ "$(nhex 17f760)" = 00000000 ] && plog "空间音频：SKIP 内容和预期不同：17f770"'
pl; nput d74b0 '\001'; play 20
ok '17.0.2.300：调用处对不上就不改' '[ "$(nhex 17f760)" = 00000000 ] && plog "空间音频：SKIP 内容和预期不同：d74b0"'
pl; echo other > "$ROOT/$NU"; play 20
ok '17.0.2.300：库再变就只跳过这一项' 'fixed && nclean && plog "空间音频：SKIP 系统播放器和适配的版本不同"'
NUV=17.0.1.202; nuv
WITH_NU=

# 空间音频的标记
spat_run() { # 日志内容；返回写过的标记
  printf '%s\n' "$@" > "$ROOT/spat.txt"
  echo init.svc_debug_pid.vendor.audio-hal-aidl=66 >> "$ROOT/props"
  : > "$ROOT/setprops"
  bash "$D/spat.sh"
}
marks() { sed -n 's/^debug.mio.dolby.spat \([0-9]\)/\1/p' "$ROOT/setprops" | tr '\n' ' '; }
sp() { new; start_boot; early; pfd; inject; gate; }
L1='setDevice, mCurrentDevice 0x80, dev_id 1'
L2='setDevice, mCurrentDevice 0x2, dev_id 0'
LN='setSpatializationLevel: NONE'
LM='setSpatializationLevel: MULTICHANNEL'
ok '标记：音频服务启动时自动运行' 'grep -x -A1 "on property:init.svc.vendor.audio-hal-aidl=running" "$TPL/initrc/dolby.rc" | grep -qx "    restart mio-dolby-spat"'
sp; spat_run "$L1" "$LN" "$LM"
ok '标记：耳机打开、开始处理' '[ "$(marks)" = "0 1 2 0 " ]'
ok '标记：只看音频服务的空间音频日志' 'grep -q -- "--pid=66 .* -s OplusSpatEffect_AIDL:D -e " "$ROOT/logcat.args" && ! grep -q "\*:" "$ROOT/logcat.args"'
sp; spat_run "$L1" "$LM" "$LN" "$LM"
ok '标记：换歌时短暂停一下不来回切' '[ "$(marks)" = "0 1 2 0 " ]'
sp; spat_run "$L1" "$LM" "$LN" WAIT4 "$LM"
ok '标记：停 3 秒以上才算没在处理' '[ "$(marks)" = "0 1 2 1 2 0 " ]'
sp; spat_run "$L1" "$LM" 'release()' "$L2" "$LN"
ok '标记：关掉马上清掉，扬声器不算开着' '[ "$(marks)" = "0 1 2 0 " ]'
sp; spat_run "$L2" "$LN" "$LM"
ok '标记：扬声器在处理' '[ "$(marks)" = "0 3 0 " ]'
sp; spat_run 'release() out 0x0 0x0' 'releaseProfileBuffers start!' '--------- beginning of main' 'setDevice() supportDevice 128 mCurrentDevice 128 x' ''
ok '标记：无关的行不理' '[ "$(marks)" = "0 " ]'
sp; spat_run "$L1" "$LM" 'setDevice same device, mCurrentDevice 0x80'
ok '标记：同一个设备再报一次不变' '[ "$(marks)" = "0 1 2 0 " ]'
dumps() { # 等级 在处理的音轨数 设备
  printf 'Output thread 0xb4, name AudioOut_D, tid 1, type 0 (MIXER):\n  Output devices: 0x2 (SPEAKER)\nOutput thread 0xb5, name AudioOut_15D, tid 2, type 7 (SPATIALIZER):\n  Output devices: %s (X)\nOutput thread 0xb6, name Z, tid 3, type 2 (DUPLICATING):\n  Output devices: 0x4 (Y)\n' "$3" > "$ROOT/dump.media.audio_flinger"
  printf 'Other:\n  Num Active Tracks: 9\n\n Spatializer:\n  Supported levels: [ NONE MULTICHANNEL], mLevel: %s\n  Num Active Tracks: %s\n  EffectHandle: 0xb4\n' "$1" "$2" > "$ROOT/dump.media.audio_policy"
}
# 音频信息小程序
ai() { new; start_boot; early; pfd; gate; printf '#!/bin/bash
echo "$*" >> "$ROOT/ai"
' > "$D/audioinfo"; /usr/bin/chmod +x "$D/audioinfo"; }
ai; bash "$D/audioinfo.sh"
ok '音频信息：退出会再启动，最多 10 次' '[ "$(wc -l < "$ROOT/ai")" = 10 ] && grep -qxF "$D/quiet.dex $D/.runtime/info-full" "$ROOT/ai" && grep -q STOP "$D/.runtime/audioinfo.log"'
ai; sed -i 's/^AUDIO_INFO=.*/AUDIO_INFO=0/' "$D/config.conf"; bash "$D/audioinfo.sh"
ok '音频信息：设置为不提供时小程序照样启动，只服务音乐页' '[ -s "$ROOT/ai" ] && [ ! -e "$D/.runtime/info-full" ]'
ai; touch "$D/disable"; bash "$D/audioinfo.sh"
ok '音频信息：模块停用就不启动' '[ ! -e "$ROOT/ai" ]'
ai; echo x > "$P/blocked"; bash "$D/audioinfo.sh"
ok '音频信息：保护触发时小程序照样启动，只服务音乐页' '[ -s "$ROOT/ai" ] && [ ! -e "$D/.runtime/info-full" ]'
svc; bash "$D/service.sh"
ok '音频信息：确认稳定后放开全部功能' 'grep -qx "ctl.start mio-dolby-info" "$ROOT/setprops" && [ -e "$D/.runtime/info-full" ]'
start_boot; early; pfd
ok '音频信息：每次开机先收回，等再次确认稳定' '[ ! -e "$D/.runtime/info-full" ]'
svc; sed -i 's/^AUDIO_INFO=.*/AUDIO_INFO=0/' "$D/config.conf"; bash "$D/service.sh"
ok '音频信息：设置为不提供时，稳定后也不放开' 'grep -q STABLE "$D/.runtime/service.log" && [ ! -e "$D/.runtime/info-full" ]'
new; start_boot; early; echo 测试 > "$P/skip"; rm -f "$P/bound"; echo sys.boot_completed=1 >> "$ROOT/props"; : > "$ROOT/setprops"; bash "$D/service.sh"
ok '音乐页：杜比本次没生效时小程序也启动，但不放开其余功能' 'grep -qx "ctl.start mio-dolby-info" "$ROOT/setprops" && grep -q INACTIVE "$D/.runtime/service.log" && [ ! -e "$D/.runtime/info-full" ]'
svc; sed -i 's/codec=running/codec=restarting/' "$ROOT/props"; bash "$D/service.sh"
ok '音频信息：不稳定时不放开' '[ -e "$P/blocked" ] && [ ! -e "$D/.runtime/info-full" ]'
ok '音频信息：登记了后台服务，不会自己启动' 'grep -A5 "^service mio-dolby-info " "$TPL/initrc/dolby.rc" | grep -qx "    disabled" && ! grep -q "start mio-dolby-info" "$TPL/initrc/dolby.rc"'
first() { echo init.svc_debug_pid.vendor.audio-hal-aidl=66 >> "$ROOT/props"; : > "$ROOT/setprops"; bash "$D/spat.sh"; set -- $(marks); echo "$1"; }
sp; dumps MULTICHANNEL 1 0x80; ok '标记：中途启动，耳机正在处理' '[ "$(first)" = 2 ]'
sp; dumps MULTICHANNEL 0 0x80; ok '标记：中途启动，耳机开着没处理' '[ "$(first)" = 1 ]'
sp; dumps NONE 0 0x2; ok '标记：中途启动，没开' '[ "$(first)" = 0 ]'
sp; dumps MULTICHANNEL 2 0x2; ok '标记：中途启动，扬声器正在处理' '[ "$(first)" = 3 ]'
sp; : > "$ROOT/dump.media.audio_flinger"; printf ' Spatializer:\n  mLevel: MULTICHANNEL\n  Num Active Tracks: 1\n' > "$ROOT/dump.media.audio_policy"; ok '标记：找不到空间音频线程就算没开' '[ "$(first)" = 0 ]'
sp; first > /dev/null
ok '标记：读不到日志时会停，不会一直转' '[ "$(grep -c OplusSpat "$ROOT/logcat.args")" = 30 ] && grep -q STOP "$D/.runtime/spat.log" && [ -z "$(getprop debug.mio.dolby.spat)" ]'
sp; : > "$ROOT/setprops"; bash "$D/spat.sh"
ok '标记：音频服务一直不在，最后算不知道' '[ "$(marks)" = "0 " ] && [ -z "$(getprop debug.mio.dolby.spat)" ] && [ ! -e "$ROOT/logcat.args" ]'
sp; echo debug.mio.dolby.spat=2 >> "$ROOT/props"; sed -i 's/^FIX_SPAT=.*/FIX_SPAT=0/' "$D/config.conf"; bash "$D/spat.sh"
ok '标记：设为不管就清掉并退出' '[ -z "$(getprop debug.mio.dolby.spat)" ] && [ ! -e "$ROOT/logcat.args" ]'
sp; touch "$D/disable"; bash "$D/spat.sh"
ok '标记：模块已停用就不运行' '[ ! -e "$ROOT/logcat.args" ]'
new; start_boot; bash "$D/spat.sh"
ok '标记：本次开机没启用模块就不运行' '[ ! -e "$ROOT/logcat.args" ]'
sp; echo x > "$P/blocked"; bash "$D/spat.sh"
ok '标记：保护已触发就不运行' '[ ! -e "$ROOT/logcat.args" ]'

# 出错存档
tomb() { # 编号 程序 pid 时间
  mkdir -p "$ROOT/data/tombstones"
  {
    echo "Process name is $2"; echo "Build fingerprint: 'x'"; echo "Timestamp: $4"; echo 'Process uptime: 0s'; echo "Cmdline: $2"
    echo "pid: $3, ppid: 1, tid: 9, name: binder:$3_2  >>> $2 <<<"; echo 'signal 7 (SIGBUS), code 1 (BUS_ADRALN), fault addr 0x9 (read)'
    echo '    x0  ffff'; echo 'backtrace:'; echo '      #00 pc 00000000002dc490  /system_ext/lib64/a.so (f+16)'; echo 'memory near x2:'; echo '    SECRETMEM'
  } > "$ROOT/data/tombstones/tombstone_$1"
}
state() { sed -i "/^init\.svc\.$1=/d" "$ROOT/props"; echo "init.svc.$1=$2" >> "$ROOT/props"; }
cr() { new; start_boot; early; pfd; gate; L="$ROOT/data/adb/dolby_pjz110_fix/logs"; mkdir -p "$ROOT/data/tombstones"; }
crash() { bash "$D/crash.sh"; }
dirs() { ls -1 "$L/crash" 2>/dev/null | grep -c '^[0-9]'; }
lines() { if [ -e "$L/errors.log" ]; then wc -l < "$L/errors.log"; else echo 0; fi; }
DC=/system_ext/bin/hw/dolbycodecservice
RC="$TPL/initrc/dolby.rc"
ok '存档：六个服务出错都会触发' 'for s in mio-dolby-codec mio-dolby-hidl mio-dolby-dms media audioserver vendor.audio-hal-aidl; do grep -x -A2 "on property:init.svc.$s=restarting" "$RC" | grep -qx "    start mio-dolby-crash" || return 1; done'
ok '存档：解码服务启动时开始记录，重启时先停' 'grep -x -A1 "on property:init.svc.mio-dolby-codec=running" "$RC" | grep -qx "    start mio-dolby-log" && grep -x -A1 "on property:init.svc.mio-dolby-codec=restarting" "$RC" | grep -qx "    stop mio-dolby-log"'
cr; state mio-dolby-codec restarting; tomb 16 $DC 100 '2026-12-03 00:34:28.9+0100'
mkdir -p "$L"; echo 'C2SoftAc4Dec: -> initDecoder' > "$L/codec.log"; crash; X="$L/crash/$(ls "$L/crash" | grep '^[0-9]')"
ok '存档：崩溃记录原样存下' '[ "$(dirs)" = 1 ] && gzip -dc "$X/tombstone-mio-dolby-codec-100.txt.gz" | cmp -s - "$ROOT/data/tombstones/tombstone_16"'
ok '存档：总表记了一行' '[ "$(lines)" = 1 ] && grep -q "mio-dolby-codec 崩溃：signal 7 (SIGBUS)，pid=100，发生于 2026-12-03 00:34:28，详情 crash/" "$L/errors.log"'
ok '存档：存了解码服务之前的日志' 'grep -q initDecoder "$X/codec.txt"'
ok '存档：摘要有崩溃位置，没有内存内容' 'grep -q "#00 pc" "$X/info.txt" && grep -qF "$(sed -n "s/^version=//p" "$HERE/module/module.prop")" "$X/info.txt" && ! grep -q SECRETMEM "$X/info.txt"'
ok '存档：系统日志只取指定标签，去掉通知' 'grep -q "allocate(c2.dolby" "$X/audio.txt" && ! grep -qi notification "$X/audio.txt" && grep -q -- "-s CCodec:D" "$ROOT/logcat.args" && ! grep -q "\*:" "$ROOT/logcat.args" && ! grep -q NuPlayer "$ROOT/logcat.args"'
ok '存档：内核日志只留相关行' 'grep -q "mio-dolby-codec.*SIGBUS" "$X/info.txt" && grep -q "Service .media. (pid 5)" "$X/info.txt" && ! grep -q mediadrm "$X/info.txt"'
state mio-dolby-codec running; crash; crash
ok '存档：同一次崩溃不重复存' '[ "$(dirs)" = 1 ] && [ "$(lines)" = 1 ]'
good_service; bash "$D/service.sh"; start_boot; early; pfd; gate; state mio-dolby-codec running; crash
ok '存档：重启手机后记录还在，也不重复存' 'bound && [ "$(dirs)" = 1 ] && [ "$(lines)" = 1 ]'
tomb 16 $DC 100 '2026-12-04 10:00:00.1+0100'; crash
ok '存档：同一进程号的新崩溃算新的' '[ "$(dirs)" = 2 ] && [ "$(lines)" = 2 ]'
cr; tomb 01 com.example.app 5 '2026-12-03 00:00:00.1+0100'; tomb 02 "$DC.fake" 6 '2026-12-03 00:00:00.1+0100'; crash
ok '存档：别的程序崩溃不管' '[ "$(dirs)" = 0 ] && [ "$(lines)" = 0 ] && [ ! -e "$L/crash/.new" ]'
cr; state media restarting; crash
ok '存档：没有崩溃记录的重启也记' '[ "$(dirs)" = 1 ] && grep -q "media 重启，没有找到崩溃记录" "$L/errors.log"'
cr; state media restarting; state mio-dolby-codec restarting; tomb 03 $DC 7 '2026-12-03 00:00:00.1+0100'; tomb 04 /system/bin/mediaserver 8 '2026-12-03 00:00:00.2+0100'; crash
ok '存档：两个服务一起崩也都存' '[ "$(dirs)" = 1 ] && [ "$(lines)" = 2 ] && [ "$(ls "$L"/crash/2*/tombstone-*.gz | wc -l)" = 2 ]'
cr; tomb 16 $DC 100 '2026-12-03 00:34:28.9+0100'; tomb 17 $DC 101 '2026-12-03 00:58:54.8+0100'; crash
ok '存档：能补存之前漏掉的' '[ "$(lines)" = 2 ] && [ ! -e "$(ls -d "$L"/crash/2*)/audio.txt" ]'
cr; sed -i 's/^SAVE_LOG=.*/SAVE_LOG=0/' "$D/config.conf"; state media restarting; tomb 16 $DC 1 '2026-12-03 00:34:28.9+0100'; crash; echo init.svc_debug_pid.mio-dolby-codec=88 >> "$ROOT/props"; bash "$D/codeclog.sh"
ok '存档：设为不存就什么都不写' '[ ! -e "$L" ]'
new; start_boot; L="$ROOT/data/adb/dolby_pjz110_fix/logs"; state media restarting; crash
ok '存档：模块没生效时不记别人的错' '[ ! -e "$L" ]'
cr; i=0; while [ $i -lt 25 ]; do i=$((i+1)); tomb 05 $DC $i "2026-12-03 01:00:$i.1+0100"; crash; done
ok '存档：反复崩溃会停，文件夹有上限' '[ "$(lines)" = 21 ] && grep -q 出错太多 "$L/errors.log" && [ "$(dirs)" = 15 ]'
good_service; bash "$D/service.sh"; start_boot; early; pfd; gate; tomb 05 $DC 99 '2026-12-03 02:00:00.1+0100'; crash
ok '存档：下次开机重新计数' '[ "$(lines)" = 22 ] && [ "$(dirs)" = 15 ]'
cr; echo init.svc_debug_pid.mio-dolby-codec=88 >> "$ROOT/props"; bash "$D/codeclog.sh"
ok '存档：默认（1）平时不常驻记日志，省电' '[ ! -e "$ROOT/logcat.args" ] && [ ! -e "$L/codec.log" ]'
cr; sed -i 's/^SAVE_LOG=.*/SAVE_LOG=2/' "$D/config.conf"; echo init.svc_debug_pid.mio-dolby-codec=88 >> "$ROOT/props"; bash "$D/codeclog.sh"
ok '存档：平时只记解码服务一个进程' 'grep -q -- "--pid=88 " "$ROOT/logcat.args" && grep -q -- "-f $L/codec.log -r 128 -n 2 AidlBufferPool:S AidlBufferPoolAcc:S \*:D" "$ROOT/logcat.args" && grep -q "解码服务启动，pid=88" "$L/codec.log"'
cr; sed -i 's/^SAVE_LOG=.*/SAVE_LOG=2/' "$D/config.conf"; bash "$D/codeclog.sh"
ok '存档：拿不到进程号就不记' '[ ! -e "$ROOT/logcat.args" ] && [ ! -e "$L/codec.log" ]'
cr; good_service; bash "$D/service.sh"
ok '存档：稳定检查时补存，并确认记录在跑' 'grep -qx "ctl.start mio-dolby-crash" "$ROOT/setprops" && grep -qx "ctl.start mio-dolby-log" "$ROOT/setprops" && [ "$(lines)" = 0 ]'
cr; good_service; sed -i 's/^init.svc.mio-dolby-codec=.*/init.svc.mio-dolby-codec=stopped/' "$ROOT/props"; bash "$D/service.sh"
ok '存档：稳定检查没过也记' 'grep -q "开机检查没通过：杜比解码服务没有运行" "$L/errors.log" && grep -qx "ctl.start mio-dolby-crash" "$ROOT/setprops"'
new; start_boot; L="$ROOT/data/adb/dolby_pjz110_fix/logs"; echo sys.boot_completed=1 >> "$ROOT/props"; echo 测试 > "$P/skip"; bash "$D/service.sh"
ok '存档：没生效的原因也记' 'grep -q "本次开机没有生效：测试" "$L/errors.log"'
pl; L="$ROOT/data/adb/dolby_pjz110_fix/logs"; printf '\001' | dd of="$ROOT/proc/77/mem" bs=1 seek=$((0x401bdfc)) conv=notrunc 2>/dev/null; play 20
ok '存档：AC3 没改成也记' 'grep -q "系统播放器 AC3：SKIP 内容和预期不同" "$L/errors.log"'
WITH_NU=1; pl; WITH_NU=; L="$ROOT/data/adb/dolby_pjz110_fix/logs"; play 20
ok '存档：AC3 正常时不记' '[ ! -e "$L" ]'
cr; mkdir -p "$L"; seq 1 400 > "$L/errors.log"; state media restarting; crash
ok '存档：总表有上限' '[ "$(lines)" = 300 ] && tail -n 1 "$L/errors.log" | grep -q 重启'
svc; L="$ROOT/data/adb/dolby_pjz110_fix/logs"; mkdir -p "$L"; echo x > "$L/errors.log"; bash "$D/uninstall.sh"; settle
ok '存档：卸载时删除，不碰别的' '[ ! -e "$ROOT/data/adb/dolby_pjz110_fix" ] && [ -e "$ROOT/data/adb/ksu/bin/busybox" ]'

# 两个库的补丁
in_zip() { unzip -p "$ZIP" "$1" 2>/dev/null | sha256sum | cut -d' ' -f1; }
SRC="$HERE/一加13官方c17103杜比全景+解码器_KSU_1.zip"
AIDL=system/vendor/lib64/soundfx/libswdapaidl.so
HAL=system/system_ext/lib64/libdmshal_dolby.so
AC4=system/system_ext/lib64/libcodec2_soft_ac4dec_dolby.so
SWDAP=system/vendor/lib64/soundfx/libswdap.so
APK=system/system_ext/priv-app/LunarisDolby.apk
orig() { case "$1" in "$APK") echo system/system_ext/priv-app/LunarisDolby/LunarisDolby.apk ;; system/system_ext/lib64/*/*) echo "$1" ;; system/system_ext/lib64/*) echo "system/system_ext/lib64/dolbyaidl/${1##*/}" ;; *) echo "$1" ;; esac; }
ok '补丁：杜比音效那个库是补好的' '[ "$(in_zip $AIDL)" = 4ea073f978f64c61e6cc0fad5ae16111c1eb905812cd291599a5c4a177dca5e9 ]'
ok '不建新目录：没有放进 dolbyaidl 或 /vendor/etc/dolby' '! unzip -p "$ZIP" files.tsv | cut -f2 | grep -qE "^/(system_ext/lib64/dolbyaidl|vendor/etc/dolby)/" && ! unzip -l "$ZIP" | grep -qE "lib64/dolbyaidl/|vendor/etc/dolby/"'
ok '不建新目录：杜比 App 直接放进 /system_ext/priv-app' 'unzip -p "$ZIP" files.tsv | cut -f1,2 | grep -qx "$APK	/${APK#system/}" && ! unzip -l "$ZIP" | grep -q "LunarisDolby/" && unzip -p "$ZIP" labels.tsv | grep -q "^$APK	0644	u:object_r:" && ! unzip -p "$ZIP" install-app.sh | grep -q "LunarisDolby/" && unzip -p "$ZIP" install-app.sh | grep -qxF "APK=\"\$M/$APK\""'
ok '音频信息：小程序、App 和生成时的一致' '( while read -r s f; do case "$f" in *.apk) f=$APK ;; esac; [ "$(in_zip "$f")" = "$s" ] || exit 1; done < "$HERE/app/out/sha256.txt" ) && unzip -Z "$ZIP" audioinfo | grep -q "^-rwxr-xr-x"'
ok '不建新目录：两个服务从 /system_ext/lib64 找库' '( for f in dolbycodecservice vendor.dolby.dms.service; do unzip -p "$ZIP" system/system_ext/bin/hw/$f | grep -qa "\$ORIGIN/../../lib64/dolbyaidl" && exit 1; unzip -p "$ZIP" system/system_ext/bin/hw/$f | grep -qa "\$ORIGIN/../../lib64" || exit 1; done )'
ok '不建新目录：杜比配置改读 /odm/etc/dolby' '( for f in system/system_ext/lib64/libdlbdsservice_dolby.so system/vendor/lib64/libdlbdsservice.so; do unzip -p "$ZIP" $f | grep -qa "/vendor/etc/dolby" && exit 1; unzip -p "$ZIP" $f | grep -qa "/odm/etc////dolby/dax-default.xml" || exit 1; done )'
ok '不加新文件名：/vendor/etc 只替换原厂就有的解码清单' '[ "$(unzip -p "$ZIP" files.tsv | cut -f2 | grep -E "^/vendor/etc/[^/]+$")" = /vendor/etc/media_codecs_vendor_audio.xml ] && ! unzip -l "$ZIP" | grep -q media_codecs_c2_audio'
MC=system/vendor/etc/media_codecs_vendor_audio.xml
ok '解码清单：去掉杜比那两段就是原厂文件' '[ "$(unzip -p "$ZIP" $MC | sed "/<MediaCodec name=\"c2.dolby/,/<.MediaCodec>/d" | sha256sum | cut -d" " -f1)" = 7243761f12b860cd9edc37295f3f3452d159e11249baab8525e59f65f5e392dc ]'
ok '解码清单：杜比那两段和原模块一样' '[ "$(unzip -p "$ZIP" $MC | sed -n "/<MediaCodec name=\"c2.dolby/,/<.MediaCodec>/p" | sha256sum)" = "$(unzip -p "$SRC" system/vendor/etc/media_codecs_c2_audio.xml | sed -n "/<MediaCodec name=\"c2.dolby/,/<.MediaCodec>/p" | sha256sum)" ]'
ok '补丁：AC4 解码器是补好的' '[ "$(in_zip $AC4)" = 2b22e8c322b8c7994571e97ab1b842e4e8555d47ab79bc6b77742ebd6ddee072 ]'
ok '补丁：解码器那个库是补好的' '[ "$(in_zip $HAL)" = 53b86a55f9a43dd7fdf0cdf4441db5746d7e7102a2bba1e1b97f74fe8b320e04 ]'
ok '补丁：杜比服务按输出送声场设置（两份都补了）' '[ "$(in_zip system/vendor/lib64/libdlbdsservice.so)" = ba8834d7cfe0e1daf1a6a67d704bea841de83b544979d9639b9b9ca7334f73fb ] && [ "$(in_zip system/system_ext/lib64/libdlbdsservice_dolby.so)" = 993544ed40b0bc408a78c586cef6d8b3bdb1f0919dbaa7021367cfd4df32668d ]'
ok '补丁：杜比音效核心是补好的' '[ "$(in_zip $SWDAP)" = d7d4892c94eb86bf1c6dd9cf834ed878a4a458277064d280376013456d46e355 ]'
# AC4 解码器改过的地方（从 0 数的 4 字节，每处都得改到）：代码段大小 2 处（0x140、0x148）、
# 两条调用（崩溃修复，0x2cf3cc、0x2cf4f0）、多声道/7.1.4 9 处、客户端只留 2 声道地方的 7 处；另外只有代码段末尾的补丁代码（0x2e25c0 起 6712 字节）
ac4_diff_ok() {
  cmp -l <(unzip -p "$SRC" "$(orig $AC4)") <(unzip -p "$ZIP" $AC4) | awk '
    BEGIN { n = split("320 328 2945588 2945996 2946288 2948844 2949500 2950368 2951928 2952664 2952752 2958584 2958612 2966904 2946376 2946692 2946856 2946860 2946872 2946996 2947592", a, " "); for (i = 1; i <= n; i++) want[a[i]] = 1 }
    { o = $1 - 1; k = o - o % 4; if (k in want) seen[k] = 1; else if (o < 3024320 || o >= 3031032) bad = 1 }
    END { for (k in want) if (!(k in seen)) bad = 1; exit bad }'
}
ok '补丁：AC4 解码器只改了该改的地方' 'ac4_diff_ok'
_NDK_BIN=${NDK_BIN:-}
[ -z "$_NDK_BIN" ] && [ -n "$ANDROID_NDK_HOME" ] && _NDK_BIN=$(echo "$ANDROID_NDK_HOME"/toolchains/llvm/prebuilt/*/bin | awk '{print $1}')
[ -z "$_NDK_BIN" ] && [ -x /f/sdk/android/ndk/29.0.14206865/toolchains/llvm/prebuilt/windows-x86_64/bin/llvm-objdump.exe ] && _NDK_BIN=/f/sdk/android/ndk/29.0.14206865/toolchains/llvm/prebuilt/windows-x86_64/bin
_PY=$(command -v python3 2>/dev/null || command -v python 2>/dev/null || true)
if [ -n "$_NDK_BIN" ] && { [ -x "$_NDK_BIN/llvm-objdump" ] || [ -x "$_NDK_BIN/llvm-objdump.exe" ]; } && [ -n "$_PY" ]; then
  ok '补丁：AC4 多声道代码逐条执行' 'NDK_BIN="$_NDK_BIN" PYTHONIOENCODING=utf-8 "$_PY" "$HERE/patch/run_hook_ac4.py" "$ZIP" > "$W/ac4.log" 2>&1 && tail -1 "$W/ac4.log" | grep -q "失败 0 ；.*没跑到的 \[\]"'
else
  echo '跳过  补丁：AC4 多声道代码逐条执行（未找到 NDK llvm-objdump 或 python；可设置 NDK_BIN 后另跑 python patch/run_hook_ac4.py）'
fi
if [ -n "$_PY" ] && "$_PY" -c 'import unicorn' 2>/dev/null; then
  ok '补丁：E-AC3 解码器没有空间音频时只出 2 声道' '"$_PY" "$HERE/tests/test_ddpdec.py" > "$W/ddp.log" 2>&1 && grep -q "失败 0$" "$W/ddp.log"'
  ok '补丁：杜比音效核心用模拟器照手机的顺序跑一遍' '"$_PY" "$HERE/tests/test_swdap.py" 15 > "$W/swdap.log" 2>&1 && grep -q "失败 0$" "$W/swdap.log"'
else
  echo '跳过  补丁：杜比音效核心用模拟器跑一遍（pip install unicorn 后可跑 python3 tests/test_swdap.py）'
fi
same=0; diff=
while IFS=$'	' read -r s _ _; do # 除了补过的库和精简过的解码清单，都和原模块一样
  if [ "$(in_zip "$s")" = "$(unzip -p "$SRC" "$(orig "$s")" | sha256sum | cut -d' ' -f1)" ]; then same=$((same+1)); else diff="$diff ${s##*/}"; fi
done < <(unzip -p "$ZIP" files.tsv)
ok '补丁：除移植改的音效配置和空间音频库外，其他文件和原模块完全一样' '[ "$(echo $diff | tr " " "
" | sort | tr "
" " ")" = "LunarisDolby.apk audio_effects_config.xml audio_effects_config.xml dolbycodecservice libOplusSpatializerAidl.so libcodec2_soft_ac4dec_dolby.so libcodec2_soft_ddpdec_dolby.so libdlbdsservice.so libdlbdsservice_dolby.so libdmshal_dolby.so libspatializerparamstorage.so libswdap.so libswdapaidl.so libswgdp.so libswgdpaidl.so media_codecs_vendor_audio.xml privapp-permissions-dolby.xml vendor.dolby.dms.service " ] && [ "$same" = 40 ]'
ok '补丁：文件大小没变，登记表对得上' '[ "$(unzip -p "$ZIP" files.tsv | awk -F"	" -v a=$AIDL -v b=$HAL -v c=$AC4 -v d=$SWDAP "\$1==a||\$1==b||\$1==c||\$1==d{print \$3}" | sort | tr "
" " ")" = "2836545 337721 348113 3664001 " ]'
if command -v gcc >/dev/null; then
  ok '补丁：设备换算 18 种情况' 'gcc -O2 -o "$W/test_hook" "$HERE/patch/test_hook.c" && [ "$("$W/test_hook" | grep -c ^通过)" = 18 ] && "$W/test_hook" | grep -qx "合计：失败 0"'
  ok '补丁：解码器问设备 56 种情况' 'gcc -O2 -o "$W/test_hook_dms" "$HERE/patch/test_hook_dms.c" && [ "$("$W/test_hook_dms" | grep -c ^通过)" = 56 ] && "$W/test_hook_dms" | grep -qx "合计：失败 0"'
else
  echo '跳过  补丁：设备换算、问设备（没有 gcc）'
fi
if command -v gcc >/dev/null && command -v python3 >/dev/null; then
  ok '音频信息：小程序 101 项' 'python3 "$HERE/tests/test_audioinfo.py" "$HERE/app/helper/audioinfo.c" > "$W/ai.log" 2>&1 && grep -qx "小程序合计：通过 101，失败 0" "$W/ai.log"'
else
  echo '跳过  音频信息小程序（没有 gcc 或 python3）'
fi

# 刷入
real_codecs() {
# 解码清单：包里的真文件，手机上的先和一加 13 一样
VCF=vendor/etc/media_codecs_vendor_audio.xml; VE="$ROOT/vendor/etc"
mkdir -p "$ROOT/pkg/system/vendor/etc"; unzip -p "$ZIP" "system/$VCF" > "$ROOT/pkg/system/$VCF"
for l in files labels; do sed -i "\|$VCF|d" "$ROOT/pkg/$l.tsv"; unzip -p "$ZIP" $l.tsv | grep "$VCF" | sed "s|	/vendor|	$ROOT/vendor|" >> "$ROOT/pkg/$l.tsv"; done
nodolby() { awk '/<MediaCodec name="c2.dolby/{s=1} !s{print} s&&/<\/MediaCodec>/{s=0}' "$1"; }
nodolby "$ROOT/pkg/system/$VCF" > "$VE/media_codecs_vendor_audio.xml"
printf '<MediaCodecs>\n    <Include href="media_codecs_vendor_audio.xml" />\n    <Include href="media_codecs_c2_audio.xml" />\n</MediaCodecs>\n' > "$VE/media_codecs.xml"
mkdir -p "$ROOT/data/app/~~a==/com.dolby.game-b==/lib/arm64"; : > "$ROOT/data/app/~~a==/com.dolby.game-b==/lib/arm64/libDolbyAtmosRenderer.so"
}
flash() { # 已有 $D 时相当于更新
  N="$ROOT/data/adb/modules_update/dolby_pjz110_fix"
  mkdir -p "$ROOT/data/adb/modules_update"; cp -R "$ROOT/pkg" "$N"
  printf '#!/bin/bash\nexit 0\n' > "$ROOT/data/adb/ksud"; /usr/bin/chmod +x "$ROOT/data/adb/ksud"
  ( MODPATH="$N" KSU=true; export MODPATH KSU
    abort() { echo "ABORT $*"; exit 1; }; ui_print() { echo "$*"; }
    set_perm() { :; }; set_perm_recursive() { :; }
    . "$N/customize.sh" ) > "$ROOT/flash.log" 2>&1
}
new; cp -R "$D" "$ROOT/pkg"; ( cd "$ROOT/pkg" && rm -f skip_mount )   # 包里不带这个标记
echo fx > "$ROOT/odm/etc/audio_effects_config.xml"; sed -i "s/^EFFECTS_STOCK=.*/EFFECTS_STOCK=$(h "$ROOT/odm/etc/audio_effects_config.xml")/" "$ROOT/pkg/stock.conf"; echo sku > "$ROOT/vendor/etc/audio/sku_canoe/audio_effects_config.xml"; sed -i "s/^SKU_STOCK=.*/SKU_STOCK=$(h "$ROOT/vendor/etc/audio/sku_canoe/audio_effects_config.xml")/" "$ROOT/pkg/stock.conf"; rm -f "$ROOT/pkg/skip_mount"; real_codecs
rm -rf "$D" "$P"; flash
ok '首次刷入：成功，不动应用' '[ -e "$N/skip_mount" ] && [ -e "$P/gate.sh" ] && ! grep -q ABORT "$ROOT/flash.log" && [ ! -e "$ROOT/pmlog" ]'
ok '首次刷入：带杜比插件的游戏自动进名单' 'grep -qx com.dolby.game "$N/games.list"'
ok '解码清单：和一加 13 相同，用包里那份' 'cmp -s "$N/system/$VCF" "$ROOT/pkg/system/$VCF" && cmp -s "$N/files.tsv" "$P/files.tsv" && ! grep -q "解码" "$ROOT/flash.log"'
size_ok() { [ "$(grep "$1" "$N/files.tsv" | cut -f3)" = "$(stat -c %s "$N/system/vendor/etc/$1")" ] && grep -q "$1" "$N/labels.tsv" && cmp -s "$N/files.tsv" "$P/files.tsv"; }
mv "$N" "$ROOT/first"; cp "$VE/media_codecs_vendor_audio.xml" "$ROOT/vc.bak"
sed -i 's|<Decoders>|<Decoders>\n        <MediaCodec name="c2.x9u.decoder" type="audio/x9u"/>|' "$VE/media_codecs_vendor_audio.xml"; cp "$VE/media_codecs_vendor_audio.xml" "$ROOT/vc.x9u"; flash
ok '解码清单：本机的不同就照本机的生成，原有的一个不少' '! grep -q ABORT "$ROOT/flash.log" && size_ok media_codecs_vendor_audio.xml && [ "$(grep -c "c2.dolby" "$N/system/$VCF")" = 2 ] && nodolby "$N/system/$VCF" | cmp -s - "$ROOT/vc.x9u" && python3 -c "import sys,xml.dom.minidom as m; m.parse(sys.argv[1])" "$N/system/$VCF"'
cp "$N/system/$VCF" "$W/gen.xml"; cp "$N/system/$VCF" "$VE/media_codecs_vendor_audio.xml"; rm -rf "$N"; flash
ok '解码清单：覆盖安装时读到的是上次那份，结果不变' '! grep -q ABORT "$ROOT/flash.log" && cmp -s "$N/system/$VCF" "$W/gen.xml"'
cp "$ROOT/vc.bak" "$VE/media_codecs_vendor_audio.xml"; sed -i /vendor_audio/d "$VE/media_codecs.xml"; rm -rf "$N"; flash
ok '解码清单：主清单没引用它，退回单独一份' '! grep -q ABORT "$ROOT/flash.log" && [ ! -e "$N/system/$VCF" ] && size_ok media_codecs_c2_audio.xml && [ "$(grep -c "c2.dolby" "$N/system/vendor/etc/media_codecs_c2_audio.xml")" = 2 ] && python3 -c "import sys,xml.dom.minidom as m; m.parse(sys.argv[1])" "$N/system/vendor/etc/media_codecs_c2_audio.xml"'
rm -f "$VE/media_codecs_vendor_audio.xml"; rm -rf "$N"; flash
ok '解码清单：系统里没有这份，也退回单独一份' '! grep -q ABORT "$ROOT/flash.log" && size_ok media_codecs_c2_audio.xml'
cp "$ROOT/vc.bak" "$VE/media_codecs_vendor_audio.xml"; printf '<MediaCodecs>\n    <Include href="media_codecs_vendor_audio.xml" />\n    <Include href="media_codecs_c2_audio.xml" />\n</MediaCodecs>\n' > "$VE/media_codecs.xml"
rm -rf "$N"; flash
ok '首次刷入：默认不停用音效中心' 'grep -qx FREEZE_OPLUS=0 "$N/config.conf"'
ok '首次刷入：AC4 默认输出 7.1.4，IMS 默认原样双声道 + 2 档调音' 'grep -qx AC4_MC=1 "$N/config.conf" && grep -qx AC4_IMS=0 "$N/config.conf" && grep -qx AC4_TUNE=2 "$N/config.conf"'
ok '首次刷入：启动配置写好了路径' '! grep -q @PREINIT@ "$N/initrc/dolby.rc" && grep -q "$P/gate.sh" "$N/initrc/dolby.rc"'
mv "$N" "$D"; sed -i 's/^FREEZE_OPLUS=.*/FREEZE_OPLUS=1/; s/^FIX_AC3=.*/FIX_AC3=0/; s/^FIX_SPAT=.*/FIX_SPAT=0/; s/^AC4_MC=.*/AC4_MC=0/; s/^AC4_IMS=.*/AC4_IMS=1/; s/^AC4_TUNE=.*/AC4_TUNE=3/; s/^AUDIO_INFO=.*/AUDIO_INFO=0/; s/^SAVE_LOG=.*/SAVE_LOG=0/; s/^DSEE=.*/DSEE=2/' "$D/config.conf"; mkdir -p "$D/.runtime"; echo a > "$D/.runtime/app-installed-by-module"; echo a > "$D/.runtime/player.off"
start_boot; early; pfd; gate
# 假手机里的文件内容是空白，登记成“已装本模块时的内容”
sed -i "s/^EFFECTS_OURS=.*/EFFECTS_OURS=$(h "$ROOT/odm/etc/audio_effects_config.xml")/" "$ROOT/pkg/stock.conf"
sed -i "s/^SKU_OURS=.*/SKU_OURS=$(h "$ROOT/vendor/etc/audio/sku_canoe/audio_effects_config.xml")/" "$ROOT/pkg/stock.conf"
echo com.example.game > "$D/games.list"
flash
ok '更新模块：保留游戏列表' 'cmp "$D/games.list" "$N/games.list"'
ok '更新模块：保留设置和记账' 'grep -qx FREEZE_OPLUS=1 "$N/config.conf" && grep -qx FIX_AC3=0 "$N/config.conf" && grep -qx FIX_SPAT=0 "$N/config.conf" && grep -qx AC4_MC=0 "$N/config.conf" && grep -qx AC4_IMS=1 "$N/config.conf" && grep -qx AC4_TUNE=3 "$N/config.conf" && grep -qx AUDIO_INFO=0 "$N/config.conf" && grep -qx SAVE_LOG=0 "$N/config.conf" && grep -qx DSEE=2 "$N/config.conf" && [ ! -e "$N/.runtime/player.off" ] && [ -e "$N/.runtime/app-installed-by-module" ] && ! grep -q ABORT "$ROOT/flash.log"'
rm -rf "$N"; sed -i '/^AC4_MC=/d; /^AC4_IMS=/d; /^AC4_TUNE=/d' "$D/config.conf"; flash
ok '从旧版更新：旧设置里没有的新项用默认' 'grep -qx AC4_MC=1 "$N/config.conf" && grep -qx AC4_IMS=0 "$N/config.conf" && grep -qx AC4_TUNE=2 "$N/config.conf" && grep -qx FIX_AC3=0 "$N/config.conf" && ! grep -q ABORT "$ROOT/flash.log"'
# 覆盖安装：手机读到的是旧版移植版挂上的音效配置（1.5.0 起本版的配置变了）
cp "$ROOT/pkg/stock.conf" "$ROOT/stock.bak"
sed -i "s/^EFFECTS_OURS=.*/EFFECTS_OURS=0/; s/^SKU_OURS=.*/SKU_OURS=0/" "$ROOT/pkg/stock.conf"
sed -i "s/^EFFECTS_PREV=.*/EFFECTS_PREV=$(h "$ROOT/odm/etc/audio_effects_config.xml")/; s/^SKU_PREV=.*/SKU_PREV=$(h "$ROOT/vendor/etc/audio/sku_canoe/audio_effects_config.xml")/" "$ROOT/pkg/stock.conf"
rm -rf "$N"; flash
ok '从旧版移植版覆盖安装：认得旧版挂上的音效配置' '! grep -q ABORT "$ROOT/flash.log"'
sed -i "s/^EFFECTS_PREV=.*/EFFECTS_PREV=0/" "$ROOT/pkg/stock.conf"; rm -rf "$N"; flash
ok '音效配置三种都不是：拒绝刷入' 'grep -q "ABORT 系统音效配置与适配版本不同" "$ROOT/flash.log"'
J="$ROOT/data/adb/modules/ainur_jamesdsp"; mkdir -p "$J/system/odm/etc"; cp "$ROOT/odm/etc/audio_effects_config.xml" "$J/system/odm/etc/"
rm -rf "$N"; flash
ok '音效配置被别的模块改了：点名是哪个模块' 'grep -q "ABORT 系统音效配置与适配版本不同：被模块 ainur_jamesdsp 改过" "$ROOT/flash.log"'
touch "$J/disable"; rm -rf "$N"; flash
ok '停用的模块不算' 'grep -q "ABORT 系统音效配置与适配版本不同$" "$ROOT/flash.log"'
rm -rf "$J"
cp "$ROOT/stock.bak" "$ROOT/pkg/stock.conf"
rm -rf "$N"; echo changed > "$ROOT/$MAN1"; flash
ok '系统清单不同：拒绝刷入' 'grep -q "ABORT 系统清单与适配版本不同" "$ROOT/flash.log"'
rm -rf "$N"; mkdir -p "$ROOT/data/adb/modules/dolby_pjz110_nm"; flash; rm -rf "$ROOT/data/adb/modules/dolby_pjz110_nm"
ok '还装着测试版：拒绝刷入' 'grep -q "ABORT 请先卸载之前的测试版" "$ROOT/flash.log"'
rm -rf "$N"; echo stock1 > "$ROOT/$MAN1"; other_meta; flash
ok '其他元模块刷入：不留禁止加载的标记（meta-overlayfs 见到就不复制文件），游戏库放进 system/' '! grep -q ABORT "$ROOT/flash.log" && [ ! -e "$N/skip_mount" ] && [ -f "$N/system/system_ext/lib64/libgameextimpl.so" ] && grep -q "不是 NoMount：功能一样" "$ROOT/flash.log"'
ok '其他元模块：可以刷入并提示' '! grep -q ABORT "$ROOT/flash.log" && grep -q "元模块：其他元模块" "$ROOT/flash.log" && grep -q "不是 NoMount" "$ROOT/flash.log"'
# 系统里已有同名库：说清楚是谁放的
LIB=android.hardware.media.c2-V1-ndk_dolby.so; SL64="$ROOT/system_ext/lib64"; X="$ROOT/data/adb/modules/other_dolby"
row=$(grep "^system/system_ext/lib64/$LIB" "$ROOT/pkg/files.tsv" | cut -f1); cp "$ROOT/pkg/customize.sh" "$ROOT/cust.bak"
sed -i "s# /system_ext/lib64/# $ROOT/system_ext/lib64/#g; s#;; /system_ext/lib64/#;; $ROOT/system_ext/lib64/#g" "$ROOT/pkg/customize.sh"
mkdir -p "$SL64" "$D/${row%/*}"; cp "$ROOT/pkg/$row" "$SL64/$LIB"; cp "$ROOT/pkg/$row" "$D/$row"; rm -rf "$N"; flash
ok '同名库：是本模块自己的，照常更新' '[ -n "$row" ] && ! grep -q ABORT "$ROOT/flash.log"'
mv "$D/$row" "$ROOT/own.bak"; rm -rf "$N"; flash
ok '同名库：内容和本模块相同但没有来源，提示重启' 'grep -q "ABORT 系统里已有同名库：.*$LIB。内容和本模块的相同.*请重启后再装" "$ROOT/flash.log" && grep -q "已装的模块：.*meta_x" "$ROOT/flash.log"'
echo other > "$SL64/$LIB"; rm -rf "$N"; flash
ok '同名库：找不到来源，列出已装模块' 'grep -q "ABORT 系统里已有同名库：.*没找到是哪个模块" "$ROOT/flash.log" && grep -q "已装的模块：.*meta_x" "$ROOT/flash.log"'
mkdir -p "$X/system/system_ext/lib64"; cp "$SL64/$LIB" "$X/system/system_ext/lib64/"; rm -rf "$N"; flash
ok '同名库：别的模块放的，点名并请卸载' 'grep -q "ABORT 系统里已有同名库，来自模块 other_dolby：.*卸载 other_dolby，重启后再装" "$ROOT/flash.log"'
touch "$X/remove"; rm -rf "$N"; flash
ok '同名库：那个模块已卸载但没重启，请重启' 'grep -q "ABORT 系统里已有同名库，来自模块 other_dolby：.*请重启后再装" "$ROOT/flash.log" && ! grep -q "请在 KernelSU 里卸载" "$ROOT/flash.log"'
rm -rf "$X"; rm -f "$SL64/$LIB"; mv "$ROOT/own.bak" "$D/$row"; cp "$ROOT/cust.bak" "$ROOT/pkg/customize.sh"
rm -rf "$N"; touch "$ROOT/data/adb/modules/meta_x/disable"; flash
ok '其他元模块已停用：拒绝刷入' 'grep -q "ABORT 元模块不可用：元模块已停用" "$ROOT/flash.log"'
rm -rf "$N"; rm -f "$ROOT/metamodule"; flash
ok '没有元模块：拒绝刷入' 'grep -q "ABORT 元模块不可用：没有安装元模块" "$ROOT/flash.log"'

# 双声道空间音频：实验性，默认关闭；设成 1 并重刷才会装库 + 开机开开关
SL=odm/lib64/soundfx/libOplusSpatializerAidl.so
spat_label() { echo "$ROOT/$SL|u:object_r:vendor_file:s0" >> "$ROOT/labels"; echo "$ROOT/odm/lib64/soundfx/libother.so|u:object_r:vendor_file:s0" >> "$ROOT/labels"; }
new; cp -R "$D" "$ROOT/pkg"; ( cd "$ROOT/pkg" && rm -f skip_mount )   # 包里不带这个标记
echo fx > "$ROOT/odm/etc/audio_effects_config.xml"; sed -i "s/^EFFECTS_STOCK=.*/EFFECTS_STOCK=$(h "$ROOT/odm/etc/audio_effects_config.xml")/" "$ROOT/pkg/stock.conf"; echo sku > "$ROOT/vendor/etc/audio/sku_canoe/audio_effects_config.xml"; sed -i "s/^SKU_STOCK=.*/SKU_STOCK=$(h "$ROOT/vendor/etc/audio/sku_canoe/audio_effects_config.xml")/" "$ROOT/pkg/stock.conf"; rm -f "$ROOT/pkg/skip_mount"; real_codecs
mkdir -p "$ROOT/odm/lib64/soundfx" "$ROOT/pkg/system/odm/lib64/soundfx"
echo spat > "$ROOT/$SL"; echo x > "$ROOT/odm/lib64/soundfx/libother.so"; spat_label
sed -i "s/^SPAT_STOCK=.*/SPAT_STOCK=$(h "$ROOT/$SL")/" "$ROOT/pkg/stock.conf"
echo ours > "$ROOT/pkg/system/$SL"
printf 'system/%s\t%s/%s\t5\t@SPATLABEL@\n' "$SL" "$ROOT" "$SL" >> "$ROOT/pkg/files.tsv"
printf 'system/%s\t0644\t@SPATLABEL@\n' "$SL" >> "$ROOT/pkg/labels.tsv"
printf '#!/bin/bash\n[ "$1" = -n ] || exit 1\nshift\necho "$*" >> "$ROOT/resetprop.log"\nsed -i "/^$1=/d" "$ROOT/props"\necho "$1=$2" >> "$ROOT/props"\n' > "$ROOT/data/adb/ksu/bin/resetprop"; /usr/bin/chmod +x "$ROOT/data/adb/ksu/bin/resetprop"
ok '双声道空间音频：默认关闭' 'grep -qx STEREO_SPAT=0 "$ROOT/pkg/config.conf"'

# 默认关闭：不装这个库，扬声器不受影响
rm -rf "$D" "$P"; flash
ok '双声道空间音频：默认关闭就不装库（扬声器安全）' '! grep -q ABORT "$ROOT/flash.log" && grep -qx STEREO_SPAT=0 "$N/config.conf" && ! grep -q libOplusSpatializerAidl "$N/files.tsv" "$N/labels.tsv" "$P/files.tsv" && [ ! -e "$N/system/$SL" ] && grep -q "普通歌曲也进耳机空间音频（头部追踪）：没开" "$ROOT/flash.log"'

# 开启：设 1 重刷，才装库并按原厂库填标签
rm -rf "$N"; sed -i 's/^STEREO_SPAT=.*/STEREO_SPAT=1/' "$ROOT/pkg/config.conf"; flash
ok '双声道空间音频：开启后库和适配相同，按原厂库填标签' '! grep -q ABORT "$ROOT/flash.log" && grep -q "libOplusSpatializerAidl.so	.*	u:object_r:vendor_file:s0$" "$N/files.tsv" && grep -q "libOplusSpatializerAidl.so	0644	u:object_r:vendor_file:s0$" "$N/labels.tsv" && ! grep -q @SPATLABEL@ "$N/files.tsv" "$P/files.tsv" && [ -f "$N/system/$SL" ] && grep -q "头部追踪）：开着" "$ROOT/flash.log"'
mv "$N" "$D"; start_boot; early; pfd
ok '双声道空间音频：开启后开机打开系统开关' 'grep -qx "ro.audio.stereo_spatialization_enabled true" "$ROOT/resetprop.log" && grep -qx "STEREO_SPAT true" "$D/.runtime/post-fs-data.log" && grep -q "^LOAD" "$D/.runtime/post-fs-data.log"'
inject; gate; good_service; bash "$D/service.sh"
sed -i 's/^STEREO_SPAT=.*/STEREO_SPAT=0/' "$D/config.conf"; sed -i '/stereo_spatialization/d' "$ROOT/props"; rm -f "$ROOT/resetprop.log"
start_boot; early; pfd
ok '双声道空间音频：设成 0 就不开系统开关' '[ ! -e "$ROOT/resetprop.log" ] && grep -q "^LOAD" "$D/.runtime/post-fs-data.log" && ! grep -q STEREO_SPAT "$D/.runtime/post-fs-data.log"'
inject; gate; good_service; bash "$D/service.sh"
# 只改设置、重启：库放上去，开关打开；再关掉重启：撤下来。两份清单始终一样，gate.sh 才不会误判
ss() { bash "$D/stereospat.sh" "$1"; }
fb() { start_boot; early; pfd; inject; gate; good_service; bash "$D/service.sh"; }
want() { sed -i "s/^STEREO_SPAT=.*/STEREO_SPAT=$1/" "$D/config.conf"; }
sed -i "s/^SPAT_OURS=.*/SPAT_OURS=$(h "$D/stereospat/lib.so")/" "$D/stock.conf"   # 模拟用的库是假内容
s0=$(ss status); s1=$(ss 1); want 1; s2=$(ss status); fb; s3=$(ss status)
ok '双声道空间音频：在 App 里打开，重启就生效，不用重刷' '[ "$s0|$s1|$s2|$s3" = "stereospat 0 0|STEREO_SPAT 1 ok|stereospat 1 0|stereospat 1 1" ] && [ -f "$D/system/$SL" ] && [ "$(grep -c "libOplusSpatializerAidl.so	.*	u:object_r:vendor_file:s0$" "$D/files.tsv")" = 1 ] && grep -q libOplusSpatializerAidl "$D/labels.tsv" && cmp -s "$D/files.tsv" "$P/files.tsv" && [ ! -e "$P/blocked" ]'
n1=$(grep -c . "$D/files.tsv"); fb
ok '双声道空间音频：打开后再重启，清单不重复' '[ "$(grep -c . "$D/files.tsv")" = "$n1" ] && [ "$(ss status)" = "stereospat 1 1" ]'
want 0; fb
ok '双声道空间音频：关掉再重启就撤下，软重启留下的开关也清掉' '[ "$(ss status)" = "stereospat 0 0" ] && [ ! -e "$D/system/$SL" ] && ! grep -q libOplusSpatializerAidl "$D/files.tsv" "$D/labels.tsv" && cmp -s "$D/files.tsv" "$P/files.tsv" && [ "$(grep -c . "$D/files.tsv")" = $((n1-1)) ] && [ ! -e "$P/blocked" ]'
mv "$D/stereospat/lib.so" "$D/stereospat/lib.bak"; echo 库的版本不同 > "$D/stereospat/why"; want 1; fb
ok '双声道空间音频：用不了的手机不动系统，并说明原因' '[ "$(ss status)" = "stereospat 1 2" ] && [ "$(ss 1)" = "STEREO_SPAT 1 fail 库的版本不同" ] && ! grep -q libOplusSpatializerAidl "$D/files.tsv" && [ ! -e "$D/system/$SL" ] && [ ! -e "$P/blocked" ]'
want 0; fb
for k in EFFECTS:odm/etc/audio_effects_config.xml SKU:vendor/etc/audio/sku_canoe/audio_effects_config.xml SPAT:$SL; do
  sed -i "s|^${k%%:*}_OURS=.*|${k%%:*}_OURS=$(h "$ROOT/${k#*:}")|" "$ROOT/pkg/stock.conf"
done
spat_label; flash
ok '双声道空间音频：关闭时更新不装库' '! grep -q ABORT "$ROOT/flash.log" && grep -qx STEREO_SPAT=0 "$N/config.conf" && ! grep -q libOplusSpatializerAidl "$N/files.tsv" "$N/labels.tsv"'

# 开着时系统库不同：只跳过这一项，不影响其他
mv "$N" "$D"; sed -i 's/^STEREO_SPAT=.*/STEREO_SPAT=1/' "$D/config.conf"
rm -rf "$N"; echo other > "$ROOT/$SL"; spat_label; flash
ok '双声道空间音频：开着但系统库不同，只跳过这一项' '! grep -q ABORT "$ROOT/flash.log" && ! grep -q libOplusSpatializerAidl "$N/files.tsv" "$N/labels.tsv" "$P/files.tsv" && [ ! -e "$N/system/$SL" ] && grep -q "双声道头部追踪跳过：库的版本不同" "$ROOT/flash.log"'

# 开着、测试挂载盖住库：标签照同目录原厂库取
mv "$N" "$D"; sed -i 's/^STEREO_SPAT=.*/STEREO_SPAT=1/' "$D/config.conf"
rm -rf "$N"; sed -i "s/^SPAT_OURS=.*/SPAT_OURS=$(h "$ROOT/pkg/system/$SL")/" "$ROOT/pkg/stock.conf"; cp "$ROOT/pkg/system/$SL" "$ROOT/$SL"
spat_label; echo "$ROOT/$SL|u:object_r:app_data_file:s0" >> "$ROOT/labels"; flash
ok '双声道空间音频：开着时库被测试挂载盖住，标签照同目录原厂库' '! grep -q ABORT "$ROOT/flash.log" && grep -q "libOplusSpatializerAidl.so	.*	u:object_r:vendor_file:s0$" "$N/files.tsv" && ! grep -q app_data_file "$N/files.tsv" "$N/labels.tsv"'

# 开着、读不到标签：跳过并说明原因
mv "$N" "$D"; sed -i 's/^STEREO_SPAT=.*/STEREO_SPAT=1/' "$D/config.conf"
rm -rf "$N"; : > "$ROOT/labels"; flash
ok '双声道空间音频：开着但读不到标签就跳过并说明原因' '! grep -q ABORT "$ROOT/flash.log" && ! grep -q libOplusSpatializerAidl "$N/files.tsv" && grep -q "双声道头部追踪跳过：读不到安全标签" "$ROOT/flash.log"'

# 机型：Find X9 Ultra 普通版 PMA110 和卫星版 PMA120 都能装，别的机型拒绝
rm -rf "$N"; sed -i 's/^ro.product.model=.*/ro.product.model=PMA110/' "$ROOT/props"; flash
ok '机型：PMA110 可以刷入' '! grep -q ABORT "$ROOT/flash.log" && grep -q "已适配 PMA110" "$ROOT/flash.log"'
rm -rf "$N"; sed -i 's/^ro.product.model=.*/ro.product.model=PJZ110/' "$ROOT/props"; flash
ok '机型：其他机型拒绝刷入' 'grep -q "ABORT 只支持 OPPO Find X9 Ultra" "$ROOT/flash.log"'
sed -i 's/^ro.product.model=.*/ro.product.model=PMA120/' "$ROOT/props"

# clearkey 清单写法和记录的不同（别的系统版本）：在本机那份末尾加上杜比服务，按新内容记账
CK="$ROOT/$MAN2"
ck10() { printf '<!--\n    Input:\n-->\n<manifest version="10.0" type="device">\n    <hal format="aidl">\n        <name>android.hardware.drm</name>\n        <fqname>IDrmFactory/clearkey</fqname>\n    </hal>\n</manifest>\n'; }
row2() { sed -n 2p "$1" | cut -f"$2"; }
start_boot; ck10 > "$CK"; H10=$(h "$CK"); rm -rf "$N"; flash
ok 'clearkey 清单不同：按本机的重新生成并记账' '! grep -q ABORT "$ROOT/flash.log" && grep -q "已按本机的 android.hardware.drm-service.clearkey.xml 重新生成" "$ROOT/flash.log" && [ "$(row2 "$N/early/vintf.tsv" 3)" = "$H10" ] && [ "$(row2 "$N/early/vintf.tsv" 4)" = "$(h "$N/early/vintf/clearkey.xml")" ] && cmp -s "$N/early/vintf.tsv" "$P/vintf.tsv" && cmp -s "$N/early/vintf/clearkey.xml" "$P/vintf/clearkey.xml"'
ok 'clearkey 清单不同：保留本机写法，杜比服务加在末尾' 'grep -q "version=\"10.0\"" "$N/early/vintf/clearkey.xml" && grep -q IDrmFactory/clearkey "$N/early/vintf/clearkey.xml" && grep -q "<name>vendor.dolby.dms</name>" "$N/early/vintf/clearkey.xml" && grep -q IComponentStore/default9 "$N/early/vintf/clearkey.xml" && [ "$(tail -n 1 "$N/early/vintf/clearkey.xml")" = "</manifest>" ] && [ "$(grep -c "<hal " "$N/early/vintf/clearkey.xml")" = 4 ]'
rm -rf "$D"; mv "$N" "$D"; rm -f "$P/boot_try" "$P/bound"; start_boot; early
ok 'clearkey 清单不同：开机照样替换上' 'bound && ours && [ "$(h "$CK")" = "$(row2 "$P/vintf.tsv" 4)" ]'
flash
ok 'clearkey 重新生成过的覆盖安装：用上次留的底稿，记账不变' '! grep -q ABORT "$ROOT/flash.log" && [ "$(row2 "$N/early/vintf.tsv" 3)" = "$H10" ] && [ "$(row2 "$N/early/vintf.tsv" 4)" = "$(row2 "$D/early/vintf.tsv" 4)" ]'
start_boot; [ "$(h "$CK")" = "$H10" ] || ck10 > "$CK"
O="$ROOT/data/adb/modules/other_drm/system/vendor/etc/vintf/manifest"; mkdir -p "$O"; ck10 > "$O/android.hardware.drm-service.clearkey.xml"
rm -rf "$N"; flash
ok 'clearkey 清单被别的模块改了：点名是哪个模块' 'grep -q "ABORT 系统清单被模块 other_drm 改过" "$ROOT/flash.log"'
rm -rf "$ROOT/data/adb/modules/other_drm"
sed 's#</manifest>#    <hal format="aidl">\n        <name>vendor.dolby.dms</name>\n    </hal>\n</manifest>#' "$D/early/vintf/clearkey.base.xml" > "$CK"; rm -rf "$N"; flash
ok 'clearkey 清单里已经有杜比服务：拒绝刷入' 'grep -q "ABORT 系统清单里已经有杜比服务" "$ROOT/flash.log"'
echo '<manifest version="10.0" type="device"></manifest>' > "$CK"; rm -rf "$N"; flash
ok 'clearkey 清单格式不认识：拒绝刷入' 'grep -q "ABORT 系统清单与适配版本不同（格式不认识）" "$ROOT/flash.log"'
echo stock2 > "$CK"

# 游戏杜比自检：按音效核心收到的设备号写结论
AC="$ROOT/ac"; mkdir -p "$AC/bin"; sed "s,/system/bin/sh,bash,g" "$HERE/module/atmoscheck.sh" > "$AC/atmoscheck.sh"; cp "$HERE/module/config.conf" "$AC/"
printf 'BB=%s\n' "$AC/bin/bb" > "$AC/common.sh"; printf 'echo "atmosgame 3 3"\n' > "$AC/atmosgame.sh"
printf '#!/bin/bash\nshift 4; exec "$@"\n' > "$AC/bin/bb"; printf '#!/bin/bash\necho "create=0 realize=0 buffers=295 seconds=3"\n' > "$AC/atmosprobe"
printf '#!/bin/bash\ncat "%s"\n' "$AC/log" > "$AC/bin/logcat"; /bin/chmod 755 "$AC/bin/bb" "$AC/bin/logcat" "$AC/atmosprobe"
achk() { { echo 'D AudioMixer: setParameter(GAMEEXT, process type, -1)'; echo 'I DlbDapBufferAdapter: configure(sampleRate = 48000, format = 5, inChannelMask = 0xC003F, outChannelMask = 0x3)'; printf '%b' "$1"; } > "$AC/log"; PATH="$AC/bin:$PATH" bash "$AC/atmoscheck.sh"; }
W0='W DlbGameEffectContext: process() called when active device is not configured.\n'; D0='D DlbGameEffectContext: setDevice'
ok '游戏自检：核心收到扬声器' 'achk "$D0(00000002)\n" | grep -q "^ATMOS_CHECK 通过.*（这次按扬声器）$"'
ok '游戏自检：核心收到蓝牙耳机' 'achk "$D0(00000080)\n" | grep -q "（这次按耳机）$"'
ok '游戏自检：核心没收到设备、自己当成有线耳机，如实写明' 'achk "$W0$D0(00000008)\n" | grep -q "没告诉它当前设备" && achk "" | grep -q "没告诉它当前设备"'
ok '游戏自检：先自己填了、随后收到扬声器' 'achk "$W0$D0(00000008)\n$D0(00000002)\n" | grep -q "（这次按扬声器）$"'
# ColorOS 音乐增强（并入 enhance/）
SOLO="$ROOT/data/adb/modules/coloros_music_enhance"
rm -rf "$N"; flash
ok '音乐增强：装进 enhance/，不是 NoMount 也不中止' '! grep -q ABORT "$ROOT/flash.log" && [ -f "$N/enhance/common/direct.sh" ] && [ -f "$N/enhance/common/reload.dex" ] && grep -q "ColorOS 音乐增强" "$ROOT/flash.log" && grep -qx MUSIC_ENHANCE=1 "$N/config.conf"'
rm -rf "$D/enhance"; echo DIRECT_88K=0 >> "$D/config.conf"; rm -rf "$N"; flash
ok '音乐增强：1.5.6 的 DIRECT_88K 设置沿用' 'grep -qx DIRECT_88K=0 "$N/enhance/config.conf"'
sed -i '/^DIRECT_88K=/d' "$D/config.conf"
mkdir -p "$SOLO/.policy_state"; printf 'com.salt.music\ncom.example.player\n' > "$SOLO/packages.txt"; echo 'com.aspiro.tidal direct 4' > "$SOLO/apps.conf"
cp "$TPL/enhance/config.conf" "$SOLO/config.conf"; sed -i 's/^DIRECT_VOLUME=.*/DIRECT_VOLUME=-3/; s/^POLICY_TEMPLATE=.*/POLICY_TEMPLATE=heytap/; s/^STEREO_SPATIAL=.*/STEREO_SPATIAL=com.example.player/; s/^RESAMPLER_HQ=.*/RESAMPLER_HQ=0/' "$SOLO/config.conf"
echo src > "$SOLO/.policy_state/system_multimedia.source.xml"; : > "$SOLO/.policy_state/meta_cloud"
rm -rf "$N"; flash
ok '音乐增强：从独立模块搬来名单、播放器设置、选项和原始策略副本' '! grep -q ABORT "$ROOT/flash.log" && cmp -s "$SOLO/packages.txt" "$N/enhance/packages.txt" && cmp -s "$SOLO/apps.conf" "$N/enhance/apps.conf" && grep -qx DIRECT_VOLUME=-3 "$N/enhance/config.conf" && grep -qx POLICY_TEMPLATE=heytap "$N/enhance/config.conf" && grep -qx STEREO_SPATIAL=com.example.player "$N/enhance/config.conf" && grep -qx RESAMPLER_HQ=0 "$N/enhance/config.conf" && [ -f "$N/enhance/.policy_state/system_multimedia.source.xml" ] && [ -e "$N/enhance/.policy_state/meta_cloud" ] && grep -q "已从独立模块搬来全部设置" "$ROOT/flash.log"'
ok '音乐增强：独立模块打上卸载标记' '[ -e "$SOLO/remove" ] && grep -q "已给独立模块 coloros_music_enhance 打上卸载标记" "$ROOT/flash.log"'
rm -rf "$D/enhance"; cp -R "$N/enhance" "$D/enhance"; echo com.example.mine > "$D/enhance/packages.txt"; sed -i 's/^MUSIC_ENHANCE=.*/MUSIC_ENHANCE=0/' "$D/config.conf"; rm -rf "$N"; flash
ok '音乐增强：更新时本模块自己的设置优先，总开关沿用' 'grep -qx com.example.mine "$N/enhance/packages.txt" && grep -qx MUSIC_ENHANCE=0 "$N/config.conf" && grep -q "设置为关闭" "$ROOT/flash.log"'
rm -rf "$SOLO"
start_boot; pfd
ok '音乐增强：关着时开机不跑，状态写明' 'grep -qx "ENHANCE off" "$D/.runtime/post-fs-data.log" && grep -q "状态: 已关闭（config.conf 的 MUSIC_ENHANCE=0）" "$D/enhance/module.prop"'
sed -i 's/^MUSIC_ENHANCE=.*/MUSIC_ENHANCE=1/' "$D/config.conf"; start_boot; pfd
ok '音乐增强：开着时开机准备照常（杜比部分不影响它）' 'grep -qx "ENHANCE post-fs-data" "$D/.runtime/post-fs-data.log" && [ -s "$D/enhance/.policy_state/boot_id" ]'
# 手机的 awk 不接受带换行的 -v 参数（报 newline in string），这里用一个同样会拒绝的替身
mkdir -p "$ROOT/awkbin"; printf '%s\n' '#!/bin/bash' 'for a in "$@"; do case "$a" in packages=*$'"'\\n'"'*) echo "awk: newline in string" >&2; exit 2 ;; esac; done' "exec $(command -v awk) \"\$@\"" > "$ROOT/awkbin/awk"; chmod 755 "$ROOT/awkbin/awk"
printf '%s\n' '<A><MetaAudioItem><name>com.tencent.qqmusic</name></MetaAudioItem></A>' > "$ROOT/pol.xml"
( MODDIR="$D/enhance"; LOG="$ROOT/pol.log"; : > "$LOG"; PATH="$ROOT/awkbin:$PATH"; . "$MODDIR/common/policy.sh"; policy_transform meta_audio "$ROOT/pol.xml" "$ROOT/pol.out" "$(printf 'com.a.b\ncom.c.d')" ) > /dev/null 2> "$ROOT/pol.err"
ok '音乐增强：名单里有两个以上应用时，系统的 awk 也收得下' '! grep -q "newline in string" "$ROOT/pol.err" "$ROOT/pol.log"'
# 开机慢：手机的 awk 是 one-true-awk，长字符串反复截取时按文件大小的平方变慢，20 万字节的系统策略要几分钟
EA="$(command -v original-awk || command -v awk)"
python3 - "$ROOT/big.xml" <<'PY'
import sys
item='    <other-app>\n      <name>com.vendor.app%d</name>\n      <!-- 说明 %d -->\n      <scene id="%d" mode=\'music\'/>\n    </other-app>\n'
open(sys.argv[1],'w').write('<?xml version="1.0" encoding="UTF-8" ?>\n<filter-conf>\n  <version>20260805</version>\n  <hires>\n    <name>com.tencent.qqmusic</name>\n    <attribute>q &amp; a</attribute>\n  </hires>\n  <list>\n'+''.join(item%(k,k,k) for k in range(1500))+'  </list>\n</filter-conf>\n')
PY
t0=$(date +%s%N); timeout 60 "$EA" -v kind=multimedia -v packages=com.example.a -v model=com.tencent.qqmusic -f "$D/enhance/common/policy_xml.awk" "$ROOT/big.xml" > "$ROOT/big.out"; brc=$?; bms=$(( ($(date +%s%N) - t0) / 1000000 ))
ok "音乐增强：20 万字节的系统策略几秒内处理完（这次 $bms 毫秒），只多出加进去的应用" '[ "$brc" = 0 ] && [ "$bms" -lt 5000 ] && [ "$(diff "$ROOT/big.xml" "$ROOT/big.out" | grep -c "^<")" -le 1 ] && [ "$(grep -c "com.vendor.app" "$ROOT/big.out")" = 1500 ] && [ "$(grep -c "com.example.a<" "$ROOT/big.out")" = 1 ]'
# 有缓存时不再重新解析；系统策略一变就重新做
( MODDIR="$ROOT/pc"; mkdir -p "$MODDIR/t/system_ext/etc"; cp -R "$D/enhance/common" "$MODDIR/common"; LOG="$ROOT/pc.log"; : > "$LOG"; echo com.example.a > "$MODDIR/packages.txt"; cp "$ROOT/big.xml" "$MODDIR/t/system_ext/etc/Multimedia_Daemon_List.xml"
  sh() { command bash "$@"; }
  . "$MODDIR/common/policy.sh"; policy_nomount_active() { return 1; }; policy_is_mounted() { return 1; }
  X="$MODDIR/t/system_ext/etc/Multimedia_Daemon_List.xml"
  policy_prepare multimedia m1 "$X" > "$ROOT/pc1"; policy_version() { echo CALLED >> "$ROOT/pc.called"; return 1; }; rm -f "$ROOT/pc.called"
  policy_prepare multimedia m1 "$X" > "$ROOT/pc2"; [ -e "$ROOT/pc.called" ] && echo again > "$ROOT/pc.again"
  sed -i 's/20260805/20260901/' "$X"; policy_prepare multimedia m1 "$X" > "$ROOT/pc3" ) > /dev/null 2>&1
ok '音乐增强：系统策略没变就直接用上次的结果，不重新解析' 'grep -q "|20260805$" "$ROOT/pc1" && cmp -s "$ROOT/pc1" "$ROOT/pc2" && grep -q "m1 cached" "$ROOT/pc.log" && [ ! -e "$ROOT/pc.again" ]'
ok '音乐增强：系统策略变了就重新解析，解析不过不交付' 'grep -q CALLED "$ROOT/pc.called" && [ ! -s "$ROOT/pc3" ] && [ ! -e "$ROOT/pc/.policy_state/m1.fingerprint" ]'
# 双声道头部追踪开着（STEREO_SPAT=1）：音乐应用的双声道歌曲不能让全息音频接走，否则既没有杜比也没有空间音频
mkdir -p "$ROOT/sa/etc"
python3 - "$ROOT/sa/etc" <<'PY'
import sys
d=sys.argv[1]
app=lambda n,s:'  <MetaAudioItem>\n    <name>%s</name>\n    <scene>%s</scene>\n    <denyFast>false</denyFast>\n  </MetaAudioItem>\n'%(n,s)
open(d+'/Meta_Audio_Policy.xml','w').write('<?xml version="1.0" encoding="UTF-8" ?>\n<filter-conf>\n  <version>20260805</version>\n'
  +app('com.heytap.music',1)+app('com.tencent.qqmusic',2)+app('com.netease.cloudmusic',2)+app('com.kugou.android',2)+app('com.ximalaya.ting.android',3)+app('tv.danmaku.bili',4)+app('com.example.zero',0)
  +'  <MetaAudioSceParam>\n    <scene>2</scene>\n    <pos>1.0</pos>\n  </MetaAudioSceParam>\n</filter-conf>\n')
open(d+'/Multimedia_Daemon_List.xml','w').write('<?xml version="1.0" encoding="UTF-8" ?>\n<filter-conf>\n  <version>20260805</version>\n  <hires>\n    <name>com.tencent.qqmusic</name>\n    <attribute>q</attribute>\n  </hires>\n'
  '  <spatializer-whitelist>\n    <name>com.tencent.qqmusic</name>\n    <attribute>2,3</attribute>\n    <name>com.system.only</name>\n    <attribute>2</attribute>\n  </spatializer-whitelist>\n</filter-conf>\n')
PY
holo() { # 双声道头部追踪 true/空，结果放在 $ROOT/sa.$2.*
  ( MODDIR="$ROOT/sa/m$2"; mkdir -p "$MODDIR"; cp -R "$D/enhance/common" "$MODDIR/common"; LOG="$ROOT/sa.$2.log"; : > "$LOG"
    printf 'com.apple.android.music\ncom.example.plain\n' > "$MODDIR/packages.txt"; printf 'POLICY_TEMPLATE=qqmusic\nSTEREO_SPATIAL=com.apple.android.music\nSTEREO_SPATIAL_OFF=\n' > "$MODDIR/config.conf"
    sed -i '/^ro.audio.stereo_spatialization_enabled=/d' "$ROOT/props"; [ -z "$1" ] || echo "ro.audio.stereo_spatialization_enabled=$1" >> "$ROOT/props"
    sh() { command bash "$@"; }
    . "$MODDIR/common/policy.sh"; policy_nomount_active() { return 1; }; policy_is_mounted() { return 1; }
    policy_prepare multimedia multimedia_x "$ROOT/sa/etc/Multimedia_Daemon_List.xml" && policy_prepare meta_audio meta_audio_x "$ROOT/sa/etc/Meta_Audio_Policy.xml" ) > "$ROOT/sa.$2" 2>&1
}
names() { sed -n "/<$2>/,/<\/$2>/s/.*<name>\(.*\)<\/name>.*/\1/p" "$1" | sort -u | tr '\n' ' '; }
holo '' off; holo true on; A="$ROOT/sa/moff/policy"; B="$ROOT/sa/mon/policy"
ok '全息音频名单：双声道头部追踪关着时照原模块的规则' '[ "$(names "$A/meta_audio_x.xml" MetaAudioItem)" = "com.apple.android.music com.example.zero com.heytap.music com.kugou.android com.netease.cloudmusic com.tencent.qqmusic com.ximalaya.ting.android tv.danmaku.bili " ] && names "$A/multimedia_x.xml" spatializer-whitelist | grep -q com.apple.android.music'
ok '全息音频名单：双声道头部追踪开着时，音乐应用都不在里面，听书、视频不动' '[ "$(names "$B/meta_audio_x.xml" MetaAudioItem)" = "com.example.zero com.ximalaya.ting.android tv.danmaku.bili " ] && [ "$(grep -c "<MetaAudioSceParam>" "$B/meta_audio_x.xml")" = 1 ]'
ok '全息音频名单：开着时系统的空间音频名单不用再加应用' '[ "$(names "$B/multimedia_x.xml" spatializer-whitelist)" = "com.system.only com.tencent.qqmusic " ] && grep -q "com.apple.android.music" "$B/multimedia_x.xml"'
ok '全息音频名单：两份都是完整的 XML' 'python3 -c "import sys,xml.dom.minidom as m; [m.parse(f) for f in sys.argv[1:]]" "$A/meta_audio_x.xml" "$B/meta_audio_x.xml" "$A/multimedia_x.xml" "$B/multimedia_x.xml"'
for a in mawk original-awk "busybox awk"; do
  command -v ${a%% *} >/dev/null || continue
  $a -v packages="com.apple.android.music " -v models=" com.heytap.music com.tencent.qqmusic com.netease.cloudmusic" -f "$D/enhance/common/meta_drop.awk" "$ROOT/sa/mon/.policy_state/meta_audio_x.base.xml" "$ROOT/sa/mon/.policy_state/meta_audio_x.base.xml" > "$ROOT/sa.awk"
  ok "全息音频名单：$a 的结果一样" 'cmp -s "$ROOT/sa.awk" "$B/meta_audio_x.xml"'
done
sed -i '/^ro.audio.stereo_spatialization_enabled=/d' "$ROOT/props"
# 直通用的两个系统库：拿手机原文件打补丁，结果要和登记的校验值一致。双声道头部追踪开着时，音频策略扩展库多改四处（见 test_reroute.py）
libs() { # 双声道头部追踪 true/空，后面是另外要跑的命令
  cp "$HERE/stock/libaudiopolicyextimpl.so" "$ROOT/ext.so"; cp "$HERE/stock/libaudiopolicymanagerdefault.so" "$ROOT/apm.so"; /usr/bin/chmod u+w "$ROOT/ext.so" "$ROOT/apm.so"
  sed -i '/^ro.audio.stereo_spatialization_enabled=/d' "$ROOT/props"; [ -z "$1" ] || echo "ro.audio.stereo_spatialization_enabled=$1" >> "$ROOT/props"
  ( MODDIR="$D/enhance"; LOG="$ROOT/ext.log"; . "$MODDIR/common/policy.sh"; . "$MODDIR/common/direct.sh"
    echo "$(policy_hash "$ROOT/ext.so") $DIRECT_EXT_STOCK"; echo "$(policy_hash "$ROOT/apm.so") $DIRECT_APM_STOCK"
    direct_patch_ext "$ROOT/ext.so"; direct_patch_apm "$ROOT/apm.so"
    echo "$(policy_hash "$ROOT/ext.so") $DIRECT_EXT_OUT"; echo "$(policy_hash "$ROOT/apm.so") $DIRECT_APM_OUT" ) > "$ROOT/lib.hash" 2>/dev/null
  same=$(awk 'length($1) == 64 && $1 == $2' "$ROOT/lib.hash" | wc -l)
  where=$(cmp -l "$HERE/stock/libaudiopolicyextimpl.so" "$ROOT/ext.so" | awk '{ a[int(($1 - 1) / 4) * 4] = 1 } END { for (k in a) print k }' | sort -n | tr '\n' ' ')
  sed -i '/^ro.audio.stereo_spatialization_enabled=/d' "$ROOT/props"
}
# 全局规则加不上时改用只给系统进程的规则，撤得干净，日志里有原因
( MODDIR="$D/enhance"; LOG="$ROOT/put.log"; POLICY_NOMOUNT_MODULE="$ROOT/data/adb/modules/nomount"; . "$MODDIR/common/policy.sh"
  t="$ROOT/system_ext/etc/put.xml"; mkdir -p "${t%/*}" "$MODDIR/policy"; echo old > "$t"; echo new > "$MODDIR/policy/put.xml"
  policy_rule_put "$t" "$MODDIR/policy/put.xml" && echo "1 $(cat "$t") $(grep -c "put.xml$" "$ROOT/rules")"; policy_rule_del "$t"; echo "2 $(cat "$t") $(grep -c put.xml "$ROOT/rules")"
  : > "$ROOT/fail_global"; policy_rule_put "$t" "$MODDIR/policy/put.xml" && echo "3 $(cat "$t") $(grep -c "put.xml \[UID: 0-9999\]$" "$ROOT/rules")"
  policy_withdraw; echo "4 $(cat "$t") $(grep -c put.xml "$ROOT/rules")"
  : > "$ROOT/fail_uid"; policy_rule_put "$t" "$MODDIR/policy/put.xml" || echo "5 $(cat "$t") $(grep -c put.xml "$ROOT/rules")"
  rm -f "$ROOT/fail_global" "$ROOT/fail_uid" "$t" "$MODDIR/policy/put.xml" ) > "$ROOT/put.out" 2>&1
ok '音乐增强：全局规则加不上时改用只给系统进程的，撤得干净，日志写明原因' '[ "$(tr "\n" "," < "$ROOT/put.out")" = "1 new 1,2 old 0,3 new 1,4 old 0,5 old 0," ] && grep -q "scope=all code=1 said=\[nm: refused\]" "$ROOT/put.log"'
# 主题、字体类模块会让 NoMount 的规则列表超过 128 KB：手机的 sh（mksh）没有自带 printf，整份列表当参数传会“参数太长”，规则明明好用也判失败
if command -v mksh > /dev/null; then
  cp "$ROOT/rules" "$ROOT/rules.keep"
  awk 'BEGIN { for (i = 0; i < 2000; i++) printf "/product/overlay/SomeThemePackage%04d.apk -> /data/adb/modules/some_theme/system/product/overlay/SomeThemePackage%04d.apk\n", i, i }' >> "$ROOT/rules"
  cat > "$ROOT/many.sh" <<'EOS'
MODDIR="$1/enhance"; LOG="$2/many.log"; POLICY_NOMOUNT_MODULE="$2/data/adb/modules/nomount"; . "$MODDIR/common/policy.sh"
t="$2/system_ext/etc/many.xml"; mkdir -p "${t%/*}" "$MODDIR/policy"; echo old > "$t"; echo new > "$MODDIR/policy/many.xml"
policy_rule_put "$t" "$MODDIR/policy/many.xml" && policy_nomount_matches "$t" "$MODDIR/policy/many.xml" && echo "1 $(cat "$t")"
policy_nomount_matches "$t" "$MODDIR/policy/other.xml" || echo 2
policy_rule_del "$t"; policy_nomount_matches "$t" "$MODDIR/policy/many.xml" || echo "3 $(cat "$t")"
rm -f "$t" "$MODDIR/policy/many.xml"
EOS
  mksh "$ROOT/many.sh" "$D" "$ROOT" > "$ROOT/many.out" 2>&1
  ok '音乐增强：规则有两千多条时照样认得出自己的规则' '[ "$(wc -c < "$ROOT/rules")" -gt 131072 ] && [ "$(tr "\n" "," < "$ROOT/many.out")" = "1 new,2,3 old," ] && [ ! -s "$ROOT/many.log" ]'
  mv -f "$ROOT/rules.keep" "$ROOT/rules"
fi
libs ''
ok '直通：手机原来的两个系统库打完补丁，和登记的校验值一致；没开双声道头部追踪时和原模块的结果相同' '[ "$same" = 4 ] && [ "$where" = "313764 " ] && grep -q "^b1297128187a15cd361a3e5b859d4b0e6cede362b99f3d844facc2c8e38c1352 " "$ROOT/lib.hash"'
libs true
ok '直通：开了双声道头部追踪，多改的四处都在，校验值也一致' '[ "$same" = 4 ] && [ "$where" = "300420 308160 313764 347688 347808 " ]'
# 开机等待有上限
cp "$D/enhance/post-mount.sh" "$ROOT/pm.keep"; mkdir -p "$ROOT/realbin"; ln -sf /usr/bin/sleep "$ROOT/realbin/sleep"; printf 'sleep 11\n' > "$D/enhance/post-mount.sh"
t0=$(date +%s); PATH="$ROOT/realbin:$PATH" bash "$D/post-mount.sh"; pmt=$(( $(date +%s) - t0 ))
ok "音乐增强：准备卡住时开机最多等 8 秒多（这次 $pmt 秒），之后转到后台" '[ "$pmt" -ge 7 ] && [ "$pmt" -le 10 ] && grep -q "^LATE" "$D/.runtime/post-mount.log"'
"$ROOT/realbin/sleep" 5; ok '音乐增强：转到后台的准备做完会记一笔' 'grep -q "^DONE" "$D/.runtime/post-mount.log"'
printf 'exit 0\n' > "$D/enhance/post-mount.sh"; t0=$(date +%s); PATH="$ROOT/realbin:$PATH" bash "$D/post-mount.sh"; pmt=$(( $(date +%s) - t0 ))
ok '音乐增强：平时做完就走，不多等' '[ "$pmt" -le 1 ] && grep -q "^DONE" "$D/.runtime/post-mount.log" && ! grep -q "^LATE" "$D/.runtime/post-mount.log"'
cp "$ROOT/pm.keep" "$D/enhance/post-mount.sh"
mkdir -p "$SOLO"; start_boot; pfd
ok '音乐增强：又装了独立模块时让它来，本模块这份不跑' 'grep -qx "ENHANCE off" "$D/.runtime/post-fs-data.log" && grep -q "独立模块 coloros_music_enhance 在运行" "$D/enhance/module.prop"'
rm -rf "$SOLO"
bash "$D/enhance_ui.sh" master 0 > "$ROOT/ui.log"
ok '音乐页：总开关写进 config.conf' 'grep -qx MUSIC_ENHANCE=0 "$D/config.conf" && grep -qx exit=0 "$ROOT/ui.log"'
bash "$D/enhance_ui.sh" master 1 > /dev/null; bash "$D/enhance_ui.sh" 'rm -rf /' > "$ROOT/ui.log"; bash "$D/enhance_ui.sh" master 7 >> "$ROOT/ui.log"
ok '音乐页：不认得的命令和参数一律拒绝' '[ "$(grep -c "^exit=2$" "$ROOT/ui.log")" = 2 ] && grep -qx MUSIC_ENHANCE=1 "$D/config.conf"'
start_boot; pfd; bash "$D/enhance_ui.sh" state > "$ROOT/ui1.log"; bash "$D/enhance_ui.sh" master 0 >/dev/null; bash "$D/enhance_ui.sh" state > "$ROOT/ui2.log"; bash "$D/enhance_ui.sh" master 1 >/dev/null; bash "$D/enhance_ui.sh" state > "$ROOT/ui3.log"
ok '音乐页：总开关改了报告待重启，改回来就不报' 'grep -qx masterpending=0 "$ROOT/ui1.log" && grep -qx masterpending=1 "$ROOT/ui2.log" && grep -qx masterpending=0 "$ROOT/ui3.log"'
bash "$D/enhance_ui.sh" state > "$ROOT/ui.log"
ok '音乐页：双声道头部追踪没开时写明' 'grep -qx stereoall=0 "$ROOT/ui.log"'
echo ro.audio.stereo_spatialization_enabled=true >> "$ROOT/props"; bash "$D/enhance_ui.sh" state > "$ROOT/ui4.log"; sed -i '/^ro.audio.stereo_spatialization_enabled=/d' "$ROOT/props"
ok '音乐页：双声道头部追踪开着时写明' 'grep -qx stereoall=1 "$ROOT/ui4.log" && tail -n 1 "$ROOT/ui4.log" | grep -qx exit=0'
ok '音乐页：读状态带上总开关和 NoMount' 'grep -qx master=1 "$ROOT/ui.log" && grep -qx running=1 "$ROOT/ui.log" && grep -q "^nomount=" "$ROOT/ui.log" && grep -q "^template=" "$ROOT/ui.log" && tail -n 1 "$ROOT/ui.log" | grep -q "^exit="'
echo
echo "合计：通过 $pass，失败 $fail，用时 $SECONDS 秒"
[ "$fail" = 0 ]
