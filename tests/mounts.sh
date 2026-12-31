#!/bin/bash
# 用真的挂载测“其他元模块”这条路：独立的挂载命名空间 + 独立的根目录，不碰本机文件。要 root、util-linux 的 unshare、内核支持 overlayfs。
# 用法：bash tests/mounts.sh [模块 zip]
HERE=$(cd "$(dirname "$0")/.." && pwd)
ZIP=${1:-$(ls -t "$HERE"/dist/dolby_x9ultra-*.zip | head -n 1)}
if [ "$2" != in ]; then exec unshare -m -p -f --propagation private bash "$0" "$ZIP" in; fi
R=$(mktemp -d); mount -t tmpfs -o size=1g t "$R"
for d in bin sbin usr lib lib64 etc; do [ -e "/$d" ] && { mkdir "$R/$d"; mount --rbind "$(readlink -f "/$d")" "$R/$d"; }; done
mkdir -p "$R"/{proc,dev,tmp,t} "$R"/stock/{system,system_ext,vendor,odm} "$R"/{system,system_ext,vendor,odm} "$R/data/adb/modules" "$R/data/adb/ksu/bin" "$R/data/oplus"
mount -t proc proc "$R/proc"; mount --rbind /dev "$R/dev"
cp "$ZIP" "$R/t/m.zip"
cat > "$R/t/run.sh" <<'IN'
ID=dolby_pjz110_fix; M=/data/adb/modules/$ID; pass=0; fail=0
ok() { if eval "$2"; then pass=$((pass+1)); echo "通过  $1"; else fail=$((fail+1)); echo "失败  $1  [$2]"; fi; }
sum() { sha256sum < "$1" | cut -d' ' -f1; }
# 本机没有 SELinux：标签记在文件的扩展属性里（stat -c %C、chcon 换成读写它），overlayfs、bind 照样跟着文件走
mkdir -p /t/bin
cat > /t/bin/chcon <<'X'
#!/bin/bash
l=$1; shift; for f; do setfattr -n trusted.lbl -v "$l" "$f" || exit 1; done
X
cat > /t/bin/stat <<'X'
#!/bin/bash
f=$2; shift 2; rc=0
for x; do
  [ -e "$x" ] || { rc=1; continue; }
  l=$(getfattr --only-values --absolute-names -n trusted.lbl "$x" 2>/dev/null); /usr/bin/stat -c "${f//%C/${l:-none}}" "$x"
done; exit $rc
X
printf '#!/bin/bash\n[ "$1" = timeout ] && { shift 2; exec "$@"; }; exec "$@"\n' > /data/adb/ksu/bin/busybox
/bin/chmod 755 /t/bin/* /data/adb/ksu/bin/busybox; export PATH=/t/bin:$PATH
mkdir -p $M; cd $M && python3 -m zipfile -e /t/m.zip $M && cd /
/bin/chmod 755 $M/bindmap/bin/nm
sed -i 's/@SPATLABEL@/u:object_r:vendor_file:s0/' $M/files.tsv
while IFS=$'\t' read -r s t n l; do chcon "$l" "$M/$s"; done < $M/files.tsv
# 原厂系统：只有会被替换的那几个文件，外加目录里的邻居
stock() {
  mkdir -p /stock/system/lib64 /stock/system_ext/{lib64,bin/hw,priv-app,etc/permissions} /stock/vendor/{lib64/soundfx,bin/hw,etc/audio/sku_canoe} /stock/odm/{lib64/soundfx,etc/spatializer}
  for f in system_ext/lib64/neighbor.so vendor/lib64/neighbor.so vendor/lib64/soundfx/neighbor.so system/lib64/libwilhelm.so system/lib64/libaudioflinger.so odm/lib64/soundfx/libOplusSpatializerAidl.so; do echo "stock $f" > /stock/$f; case $f in system*) l=system_lib_file ;; *) l=vendor_file ;; esac; chcon u:object_r:$l:s0 /stock/$f; done
  for f in odm/etc/audio_effects_config.xml vendor/etc/media_codecs_vendor_audio.xml vendor/etc/audio/sku_canoe/audio_effects_config.xml odm/etc/spatializer/SPAT_AUDIOX_ROOMMODEL_MUSIC.bin odm/etc/spatializer/SPAT_AUDIOX_ROOMMODEL_MOVIE.bin; do echo "stock $f" > /stock/$f; chcon u:object_r:vendor_configs_file:s0 /stock/$f; done
  find /stock -type d | while read -r d; do chcon u:object_r:dir_of_stock:s0 "$d"; done
}
stock
boot() { # 一次新开机：系统分区只读
  for p in system system_ext vendor odm; do while mountpoint -q /$p; do umount -l /$p; done; done
  grep -oE ' /(system|system_ext|vendor|odm)/[^ ]*' /proc/1/mountinfo | sort -r | while read -r x; do umount -l "$x"; done 2>/dev/null
  for p in system system_ext vendor odm; do mount --bind /stock/$p /$p && mount -o remount,bind,ro /$p; done
}
meta() { mkdir -p /data/adb/modules/$1; echo "name=$1" > /data/adb/modules/$1/module.prop; ln -sfn /data/adb/modules/$1 /data/adb/metamodule; }
allgood() { local s t n l; while IFS=$'\t' read -r s t n l; do cmp -s "$M/$s" "$t" && [ "$(stat -c %C "$t")" = "$l" ] || { echo "   不对：$t"; return 1; }; done < $M/files.tsv; }
sh=/system/bin/sh
fill() { bash $M/fill.sh; }
sed -i 's#/system/bin/sh#/bin/bash#g' $M/*.sh $M/enhance/*.sh $M/enhance/common/*.sh $M/bindmap/bin/nm

meta meta_none; boot; . $M/common.sh
gx_place; ok '不是 NoMount：libgameextimpl.so 放进模块的 system/' '[ -f $M/$GX_SRC ] && [ "$(gx_row | cut -f2)" = /system_ext/lib64/libgameextimpl.so ]'
ok '系统分区是只读的，直接放不进去' '! cp /etc/hostname /system_ext/lib64/x 2>/dev/null'
time fill > /t/fill.log; cat /t/fill.log
ok '元模块一个文件都没加载：全部补上，内容和标签都对' 'allgood && cmp $M/$GX_SRC /system_ext/lib64/libgameextimpl.so && grep -q "补上 $(($(wc -l < $M/files.tsv)+1)) 个" /t/fill.log'
ok '补上以后，原来的文件都还在' 'grep -q stock /system_ext/lib64/neighbor.so && grep -q stock /vendor/lib64/neighbor.so && grep -q stock /vendor/lib64/soundfx/neighbor.so && grep -q stock /system/lib64/libwilhelm.so'
ok '目录的标签、权限和原来一样' '[ "$(stat -c "%C %a %u" /vendor/lib64/soundfx)" = "$(stat -c "%C %a %u" /stock/vendor/lib64/soundfx)" ] && [ "$(stat -c "%C %a" /system_ext/lib64)" = "$(stat -c "%C %a" /stock/system_ext/lib64)" ]'
ok '解码服务可以执行' '[ -x /system_ext/bin/hw/dolbycodecservice ] && [ -x "/vendor/bin/hw/vendor.dolby.hardware.dms@2.0-service" ]'
ok '临时目录收掉了' '! grep -q " $M/.fill " /proc/1/mountinfo'
n=$(wc -l < /proc/1/mountinfo); fill > /t/fill2.log
ok '再跑一次：什么也不做' 'grep -q "^FILL 0" /t/fill2.log && [ "$(wc -l < /proc/1/mountinfo)" = $n ]'
ok '不碰系统原件' '[ ! -e /stock/system_ext/lib64/libdeccfg_dolby.so ] && grep -q stock /stock/odm/etc/audio_effects_config.xml'

# overlayfs 类元模块，正常加载
boot; for p in system_ext vendor odm; do mount -t overlay KSU -o lowerdir=$M/system/$p:/stock/$p /$p; done
fill > /t/f3; ok 'overlayfs 元模块全加载了：不用补' 'grep -q "^FILL 0" /t/f3 && allgood'
# 不管 /odm 的
boot; for p in system_ext vendor; do mount -t overlay KSU -o lowerdir=$M/system/$p:/stock/$p /$p; done
fill > /t/f4; ok '元模块不管 /odm：只补 /odm 的几个' 'allgood && grep -q "漏了 3 个，补上 3 个" /t/f4 && ! grep -q /vendor /t/f4'
# magic mount 类：目录换成 tmpfs，每个文件单独挂
boot; mount -t tmpfs t /system_ext/lib64; chcon u:object_r:dir_of_stock:s0 /system_ext/lib64
for f in /stock/system_ext/lib64/* $M/system/system_ext/lib64/*; do : > /system_ext/lib64/${f##*/}; mount --bind "$f" /system_ext/lib64/${f##*/}; done
fill > /t/f5; ok 'magic mount 元模块加载了一部分：补齐其余的' 'allgood && ! grep -q "system_ext/lib64" /t/f5'
ok 'magic mount：元模块挂的模块文件不算替身挂的，撤不掉' '[ -z "$(bash $M/bindmap/bin/nm rule list)" ] && bash $M/bindmap/bin/nm rule del /system_ext/lib64/libdeccfg_dolby.so && allgood'

# 头部模型、游戏全景声：换上、换档、撤回
echo hrir2 > $M/hrir/d2.bin; echo hrir1 > $M/hrir/d1.bin
sed -i "s/^OUT_SHA1=.*/OUT_SHA1=$(sum $M/hrir/d1.bin)/;s/^OUT_SHA2=.*/OUT_SHA2=$(sum $M/hrir/d2.bin)/" $M/hrir.sh
S=/odm/etc/spatializer/SPAT_AUDIOX_ROOMMODEL_MUSIC.bin
bash $M/hrir.sh 2 > /t/h2; a=$(cat $S); s2=$(bash $M/hrir.sh status); bash $M/hrir.sh 1 >> /t/h2; b=$(cat $S); s1=$(bash $M/hrir.sh status); bash $M/hrir.sh 0 >> /t/h2; c=$(cat $S)
ok '头部模型：换上、换档、撤回原厂' '[ "$a $b" = "hrir2 hrir1" ] && [ "${s2##* }${s1##* }" = 21 ] && [ "$c" = "stock odm/etc/spatializer/SPAT_AUDIOX_ROOMMODEL_MUSIC.bin" ] && [ "$(grep -c ok /t/h2)" = 3 ]'
ok '头部模型：标签和原文件一样' 'bash $M/hrir.sh 2 >/dev/null; [ "$(stat -c %C $S)" = u:object_r:vendor_configs_file:s0 ] && [ "$(grep -c " $S " /proc/1/mountinfo)" = 1 ]'
# 空间音频声场：用假的原厂文件（内容不同时表也能照改），只核对改的位置、替换和撤回
mkhp() { python3 -c "import sys,random;r=random.Random($1);sys.stdout.buffer.write(bytes(r.randrange(256) for _ in range(56280)))"; }
want() { python3 -c "
import sys;b=bytearray(open(sys.argv[1],'rb').read())
for l in open(sys.argv[2]):
    o,v=l.split();o=int(o);b[o:o+4]=bytes(int(x,8) for x in v.split(chr(92))[1:])
import hashlib;print(hashlib.sha256(b).hexdigest())" "$1" "$2"; }
Z=/odm/etc/spatializer; mkhp 1 > /t/mu; mkhp 2 > /t/mo
for c in BLUETOOTH ANALOG DIGITAL GALILEO; do cp /t/mu /stock$Z/HP_MUSIC_$c.bin; cp /t/mo /stock$Z/HP_MOVIE_$c.bin; done
chcon u:object_r:vendor_configs_file:s0 /stock$Z/HP_*
for k in mu:music mo:movie; do f=/t/${k%%:*}; k=${k#*:}; sed -i "s/^SHA_${k}_0=.*/SHA_${k}_0=$(sum $f)/" $M/spatstyle.sh; i=0; for n in clear wide cinema; do i=$((i+1)); sed -i "s/^SHA_${k}_$i=.*/SHA_${k}_$i=$(want $f $M/spatstyle/${n}_$k.tab)/" $M/spatstyle.sh; done; done
bash $M/hrir.sh 2 > /dev/null
r=; for i in 1 2 3; do bash $M/spatstyle.sh $i | tail -n 1 >> /t/sty; r="$r$(bash $M/spatstyle.sh status | tail -c 2 | head -c 1)"; for c in BLUETOOTH ANALOG DIGITAL GALILEO; do cmp -s $M/spatstyle/music$i.bin $Z/HP_MUSIC_$c.bin && cmp -s $M/spatstyle/movie$i.bin $Z/HP_MOVIE_$c.bin && r="$r+"; done; done
ok '声场：三档都换上，八个文件都对，状态也对' '[ "$r" = "1++++2++++3++++" ] && [ "$(grep -c " ok$" /t/sty)" = 3 ]'
ok '声场：标签对，每个文件只挂一层，不影响头部模型' '[ "$(stat -c %C $Z/HP_MOVIE_ANALOG.bin)" = u:object_r:vendor_configs_file:s0 ] && [ "$(grep -c " $Z/HP_" /proc/1/mountinfo)" = 8 ] && [ "$(cat $S)" = hrir2 ]'
ok '声场：回到原厂' 'bash $M/spatstyle.sh 0 | grep -qx "SPAT_STYLE 0 ok" && cmp -s /t/mu $Z/HP_MUSIC_BLUETOOTH.bin && cmp -s /t/mo $Z/HP_MOVIE_GALILEO.bin && [ "$(bash $M/spatstyle.sh status)" = "spatstyle 0 0" ] && [ "$(cat $S)" = hrir2 ]'
echo other > /stock$Z/HP_MUSIC_ANALOG.bin; bash $M/spatstyle.sh 2 > /t/sty2
ok '声场：有一个原厂文件不同，只跳过那一个' 'grep -q " ok$" /t/sty2 && grep -qx other $Z/HP_MUSIC_ANALOG.bin && cmp -s $M/spatstyle/music2.bin $Z/HP_MUSIC_BLUETOOTH.bin'
bash $M/spatstyle.sh 0 >/dev/null; for c in BLUETOOTH ANALOG DIGITAL GALILEO; do echo other > /stock$Z/HP_MOVIE_$c.bin; done
ok '声场：原厂文件都不同就不换，并说明原因' 'bash $M/spatstyle.sh 1 | grep -q "fail 原厂空间音频参数和适配的版本不同" && ! grep -q " $Z/HP_" /proc/1/mountinfo'
echo wil > $M/atmosgame/libwilhelm3.so; echo af > $M/atmosgame/libaudioflinger.so
sed -i "s/^OUT_SHA3=[0-9a-f]*/OUT_SHA3=$(sum $M/atmosgame/libwilhelm3.so)/;s/^AF_STOCK_1=[0-9a-f]*/AF_STOCK_1=$(sum /system/lib64/libaudioflinger.so)/;s/^AF_OUT_1=[0-9a-f]*/AF_OUT_1=$(sum $M/atmosgame/libaudioflinger.so)/" $M/atmosgame.sh
bash $M/atmosgame.sh > /t/g; cat /t/g
ok '游戏全景声：三个库都换上，状态 3 3' 'grep -qx "ATMOS_GAME 3 ok" /t/g && [ "$(cat /system/lib64/libwilhelm.so) $(cat /system/lib64/libaudioflinger.so)" = "wil af" ] && [ "$(bash $M/atmosgame.sh status)" = "atmosgame 3 3" ]'
ok '游戏名单：不分应用，直接算放行' '[ "$(bash $M/atmosgame.sh games)" = "GAMES all" ]'
sed -i 's/^ATMOS_GAME=.*/ATMOS_GAME=0/' $M/config.conf; bash $M/atmosgame.sh > /t/g0
ok '游戏全景声关掉：系统库回到原厂' 'grep -qx "ATMOS_GAME 0 ok" /t/g0 && grep -q stock /system/lib64/libwilhelm.so && grep -q stock /system/lib64/libaudioflinger.so'

# ColorOS 音乐增强：换策略名单和两个音频策略库
(
  MODDIR=$M/enhance; LOG=/t/en.log; : > $LOG; . $MODDIR/common/policy.sh; . $MODDIR/common/direct.sh
  direct_set_label() { chcon "$DIRECT_LABEL" "$1"; }; direct_label_ok() { [ "$(stat -c %C "$1")" = "$DIRECT_LABEL" ]; }; direct_audio_pid() { :; }
  policy_nomount_ready && echo ready > /t/en.ready; echo "$POLICY_BIND" >> /t/en.ready
  X=/odm/etc/audio_effects_config.xml; policy_nomount_active /system/lib64/libwilhelm.so; echo "active=$?" >> /t/en.ready
  mkdir -p $MODDIR/.policy_state $MODDIR/policy; mkdir -p /data/oplus/multimedia; echo online > /data/oplus/multimedia/Multimedia_Daemon_Online_List.xml; chcon u:object_r:oplus_file:s0 /data/oplus/multimedia/Multimedia_Daemon_Online_List.xml
  T=/data/oplus/multimedia/Multimedia_Daemon_Online_List.xml; O=$MODDIR/policy/multimedia_online.xml; echo patched > $O
  printf 'multimedia_online|multimedia|%s|%s|%s|%s|1\n' $T $O $(policy_hash $T) $(policy_hash $O) > $MODDIR/.policy_state/manifest
  policy_nomount_apply && cat $T >> /t/en.ready; policy_nomount_matches $T $O && echo match >> /t/en.ready; stat -c %C $T >> /t/en.ready
)
cat /t/en.log
ok '音乐增强：其他元模块下可用，策略换上了' '[ "$(tr "\n" " " < /t/en.ready)" = "ready 1 active=1 patched match u:object_r:oplus_file:s0 " ]'
ok '撤回一条没有的规则：不算出错，也不动别人的挂载' 'n=$(wc -l < /proc/1/mountinfo); bash $M/bindmap/bin/nm rule del /system_ext/lib64/neighbor.so && [ "$(wc -l < /proc/1/mountinfo)" = $n ]'
unshare -m --propagation private bash $M/hrir.sh 1 > /t/ns; ok '在别的挂载命名空间里运行：挂到 init 的命名空间' '[ "$(cat $S)" = hrir1 ]'
# 临时 root 软重启：内核没换，NoMount 的规则还在，其余从头来过。假 nm 用硬链接，和真的一样认准加规则时的那个文件；
# 文件被换掉以后，列出来带 (deleted)
NMD=/data/adb/modules/nomount; mkdir -p $NMD/bin; echo versionCode=876 > $NMD/module.prop
cat > $NMD/bin/nm <<'X'
#!/bin/bash
db=/t/nm.db; touch $db; real() { case "$1" in /data/*) echo "$1" ;; *) echo "/stock$1" ;; esac; }
case "$1 $2" in 'version '*) echo 876; exit ;; esac
op=$2; shift 2; uid=
case "$1" in --uid-range|--uid) uid=" [UID: $2]"; shift 2 ;; esac
case $op in
  list) while IFS='|' read -r t r u; do d=; [ "$(/usr/bin/stat -c %i "$(real "$t")")" = "$(/usr/bin/stat -c %i "$r" 2>/dev/null)" ] || d=' (deleted)'; echo "$t -> $r$d$u"; done < $db ;;
  add) while [ $# -ge 2 ]; do f=$(real "$1"); if grep -q "^$1|" $db; then grep -v "^$1|" $db > $db.n; cat $db.n > $db; else mv "$f" "$f.orig"; fi; rm -f "$f"; ln "$2" "$f" || exit 1; echo "$1|$2|$uid" >> $db; shift 2; done ;;
  del) for t; do grep -qxF "$(grep "^$t|" $db | cut -d'|' -f1,2)|$uid" $db || continue; f=$(real "$t"); mv -f "$f.orig" "$f"; grep -v "^$t|" $db > $db.n; cat $db.n > $db; done ;;
esac
exit 0
X
/bin/chmod 755 $NMD/bin/nm; umount /data/oplus/multimedia/*.xml 2>/dev/null; rm -f /data/oplus/multimedia/*; boot; meta nomount; echo versionCode=876 >> $NMD/module.prop
printf '#!/bin/bash\necho "$*" >> /t/reload.log\n' > /t/bin/app_process; printf '#!/bin/bash\n[ "$1" = init.svc.mio-dolby-early ] && cat /t/early 2>/dev/null\nexit 0\n' > /t/bin/getprop; printf '#!/bin/bash\necho 1\n' > /t/bin/pidof; printf '#!/bin/bash\necho reboot >> /t/reboots\n' > /t/bin/svc; /bin/chmod 755 /t/bin/*
mkdir -p /stock/system_ext/etc
mkxml() { printf '<?xml version="1.0" encoding="UTF-8" ?>\n<filter-conf>\n  <version>20260805</version>\n  <hires>\n    <name>com.tencent.qqmusic</name>\n    <attribute>q</attribute>\n  </hires>\n  <spatializer-whitelist>\n    <name>com.tencent.qqmusic</name>\n    <attribute>2,3</attribute>\n    <name>com.luna.music</name>\n    <attribute>2</attribute>\n  </spatializer-whitelist>\n</filter-conf>\n'; }
X=/system_ext/etc/Multimedia_Daemon_List.xml; mkxml > /stock$X; cp /stock$X /t/x.stock
E=$M/enhance; ST=$E/.policy_state; rm -rf /data/adb/modules/dolby_pjz110_fix/enhance/.policy_state; sed -i 's/^DIRECT_88K=.*/DIRECT_88K=0/' $E/config.conf; echo com.salt.music > $E/packages.txt
stage() { bash $E/post-fs-data.sh; bash $E/post-mount.sh; }
has() { grep -c "<name>$1</name>" $X; }
stage; ok '软重启：第一次临时 root 照常交付' '[ "$(has com.salt.music)" -ge 1 ] && [ -s $ST/complete ]'
echo com.example.new >> $E/packages.txt; stage
ok '软重启：新加的播放器生效，待重启的提示消失' '[ "$(has com.example.new)" -ge 1 ] && [ "$(has com.salt.music)" -ge 1 ] && bash $E/common/webui.sh state 2>/dev/null | grep -qx policypending=0'
ok '软重启：存下的系统名单仍是原版，没有把改过的当成原版' 'cmp -s $ST/multimedia_system_ext.source.xml /t/x.stock'
# 覆盖安装模块后软重启：旧文件没了，规则还指着它
cp -R $E /t/en.new; ( cd /t/en.new/.policy_state && rm -f boot_id complete manifest *.base.xml *.fingerprint ); mv $E /t/en.old; mv /t/en.new $E; ( cd $E/policy && rm -f *.xml )
echo com.example.two >> $E/packages.txt
ok '（前提）规则列出来带 (deleted)' 'bash $NMD/bin/nm rule list | grep -q "$X -> .*(deleted)"'
stage; ok '更新模块后软重启：旧规则撤得掉，名单重新交付' '[ "$(has com.example.two)" -ge 1 ] && [ -s $ST/complete ] && cmp -s $ST/multimedia_system_ext.source.xml /t/x.stock && ! bash $NMD/bin/nm rule list | grep -q deleted'
# App 里改名单：当场应用
echo com.luna.music >> $E/packages.txt; mkdir -p $M/.runtime; echo "$(cat /proc/sys/kernel/random/boot_id)|active" > $ST/direct
bash $M/enhance_ui.sh policy add com.example.three > /t/ui; n=0; while ! grep -q 完成 $M/.runtime/reapply.log 2>/dev/null && [ $n -lt 40 ]; do sleep 0.5; n=$((n+1)); done
ok '临时 root：App 里加播放器，不用重启就换上，并让系统重读' 'grep -qx exit=0 /t/ui && [ "$(has com.example.three)" -ge 1 ] && grep -q "rom_update=true" /t/reload.log && [ ! -e /t/reboots ]'
ok '临时 root：只改名单时，直通的状态不动' 'grep -q "|active$" $ST/direct'
ok '临时 root：App 知道现在是临时 root' 'bash $M/enhance_ui.sh state | grep -qx late=1; echo stopped > /t/early; bash $M/enhance_ui.sh state | grep -qx late=0'
rm -f /t/early; echo old > $M/hrir/d2.bin; echo new > /t/d2.new; sed -i "s/^OUT_SHA2=.*/OUT_SHA2=$(sum /t/d2.new)/" $M/hrir.sh
$NMD/bin/nm rule add --uid-range 0-9999 $S $M/hrir/d2.bin; mv /t/d2.new $M/hrir/d2.bin
ok '头部模型：旧规则带 (deleted) 也撤得掉，换上新的' 'bash $M/hrir.sh 2 | grep -qx "HRIR 2 ok" && [ "$(cat $S)" = new ]'
rm -f /t/bin/getprop /t/bin/app_process /t/bin/pidof /t/bin/svc
# 是 NoMount 时用它自己的 nm
mkdir -p /data/adb/modules/nomount/bin; printf '#!/bin/bash\necho real "$@"\n' > /data/adb/modules/nomount/bin/nm; /bin/chmod 755 /data/adb/modules/nomount/bin/nm; meta nomount
ok 'NoMount：用它自己的 nm，不用替身' '[ "$(nm_dir)" = /data/adb/modules/nomount ] && [ "$(MODDIR=$M/enhance; . $M/enhance/common/nomount.sh; echo $POLICY_NOMOUNT_MODULE$POLICY_BIND)" = /data/adb/modules/nomount ]'
echo "合计：通过 $pass，失败 $fail"; [ "$fail" = 0 ]
IN
cd "$R" && mkdir old && pivot_root . old && umount -l old && exec /bin/bash /t/run.sh   # 1 号进程换根，/proc/1/mountinfo 和 nsenter 看到的才和手机一样
