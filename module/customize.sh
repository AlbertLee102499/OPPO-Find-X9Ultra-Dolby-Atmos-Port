#!/system/bin/sh
tab=$(printf '\t')
M="$MODPATH"
. "$MODPATH/common.sh"

[ "$KSU" = true ] || abort '只支持 KernelSU'
# 临时 root（开机后才装上 KernelSU）没有模块启动配置（initrc）也能用：每次开机完成后由 service.sh 自动补应用
LATE_ONLY=
/data/adb/ksud initrc --help >/dev/null 2>&1 || LATE_ONLY=1
[ -x "$BB" ] || abort '缺少 KernelSU busybox'
# OPPO Find X9 Ultra：PMA110 普通版、PMA120 卫星版，系统相同；下面还会逐个核对系统文件
model=$(getprop ro.product.model)
case "$model" in PMA110|PMA120) ;; *) abort "只支持 OPPO Find X9 Ultra（PMA110 / PMA120），这台是 $model" ;; esac
[ "$(getprop ro.build.version.sdk)" = 37 ] || abort '只支持 Android 17'
[ ! -d "/data/adb/modules/$OLD_ID" ] || abort '请先卸载原来的杜比模块并重启'
[ ! -d /data/adb/modules/dolbycodec2 ] || abort '请先卸载 Flyfish233 的杜比模块（dolbycodec2）并重启'
[ ! -d "/data/adb/modules/$TEST_ID" ] || abort '请先卸载之前的测试版（dolby_pjz110_nm）并重启'
problem=$(mount_problem)
[ -z "$problem" ] || abort "元模块不可用：$problem"
[ -d /metadata ] || abort '没有 /metadata 分区'

sha() { set -- $(sha256sum "$1" 2>/dev/null); echo "$1"; }
# 系统里已有同名库：说清楚是谁放的、该怎么办，再停下
lib_abort() { # 目标路径 包里的文件
    f=${1##*/}; mods=; gone=
    for d in /data/adb/modules/*/; do
        [ -d "$d" ] || continue
        n=${d%/}; n=${n##*/}; mods="$mods $n"
        [ "$n" != "$ID" ] && [ -n "$(find "$d" -name "$f" 2>/dev/null | head -n 1)" ] || continue
        # 停用或标记卸载后没重启，文件还挂着
        if [ -e "$d/disable" ] || [ -e "$d/remove" ]; then gone=$n; continue; fi
        abort "系统里已有同名库，来自模块 $n：$1。两套杜比不能同时装：请在 KernelSU 里卸载 $n，重启后再装本模块"
    done
    [ -z "$gone" ] || abort "系统里已有同名库，来自模块 $gone：$1。它已停用或卸载，但要重启才会撤掉：请重启后再装本模块"
    ui_print "- 已装的模块：${mods:- 无}"
    if cmp -s "$1" "$MODPATH/$2"; then
        abort "系统里已有同名库：$1。内容和本模块的相同，多半是卸载后没重启留下的：请重启后再装。重启后还这样，把这份日志发给作者"
    fi
    abort "系统里已有同名库：$1（$(sha "$1" | cut -c1-12)），没找到是哪个模块放的。请卸载其他杜比模块，重启后再装；还这样就把这份日志发给作者"
}
# 解码器的库直接放进 /system_ext/lib64，系统里不能已有同名文件（本模块自己放的除外）
rules=
if is_nomount; then rules=$("$NM_DIR/bin/nm" rule list 2>/dev/null); fi
while IFS="$tab" read -r source target size label; do
    case "$target" in /system_ext/lib64/*/*) continue ;; /system_ext/lib64/*) ;; *) continue ;; esac
    [ -e "$target" ] || continue
    if is_nomount; then
        echo "$rules" | grep -qF "$target -> /data/adb/modules/$ID/" || lib_abort "$target" "$source"
    else
        # 其他元模块：已装本模块时读到的就是本模块的文件
        cmp -s "$target" "/data/adb/modules/$ID/$source" || lib_abort "$target" "$source"
    fi
done < "$MODPATH/files.tsv"
# 已装本模块时读到的是替换后的内容，也算正常
# clearkey 清单是一个只有一条 DRM 服务的小文件，不同系统版本写法不同（例如 manifest version 8.0 / 9.0）：
# 和记录的都不一样时，在手机自己的那份末尾加上杜比的三条服务，按新内容记账（开机时照样逐字节核对）
CK_ADD="$MODPATH/early/vintf/clearkey.add"
vintf_owner() { # 目标路径 → 带同一个文件的其他模块名
    for d in /data/adb/modules/*/; do
        n=${d%/}; n=${n##*/}
        [ "$n" != "$ID" ] && [ ! -e "$d/disable" ] && [ ! -e "$d/remove" ] || continue
        for f in "$d/system${1#${1%%/vendor/*}}" "$d/${1#${1%%/vendor/*}/}"; do
            [ -e "$f" ] && { printf '%s' "$n"; return 0; }
        done
    done
    return 1
}
ck_merge() { # 原清单 → 写好 $MODPATH/early/$source，并记下 stock / ours
    if who=$(vintf_owner "$target"); then
        abort "系统清单被模块 $who 改过：$target。请先在模块管理里停用或卸载 $who，重启后再装本模块"
    fi
    grep -q 'vendor\.dolby' "$1" && abort "系统清单里已经有杜比服务（可能还装着别的杜比模块，或没重启）：$target"
    [ "$(grep -c '^</manifest>' "$1")" = 1 ] && grep -q 'IDrmFactory/clearkey' "$1" || abort "系统清单与适配版本不同（格式不认识）：$target"
    cp "$1" "$MODPATH/early/vintf/clearkey.base.xml" || abort '准备系统清单失败'
    awk -v add="$CK_ADD" '/^<\/manifest>/ { while ((getline l < add) > 0) print l } { print }' "$1" > "$MODPATH/early/$source" || abort '准备系统清单失败'
    stock=$(sha "$1"); ours=$(sha "$MODPATH/early/$source")
    [ "$stock" != "$ours" ] && grep -q 'vendor\.dolby\.dms' "$MODPATH/early/$source" || abort '准备系统清单失败'
    ui_print "- 系统清单和记录的版本不同，已按本机的 $(basename "$target") 重新生成"
}
OLD_VT="/data/adb/modules/$ID/early/vintf.tsv"
: > "$MODPATH/early/vintf.tsv.new"
while IFS="$tab" read -r source target stock ours label; do
    now=$(sha "$target")
    if [ "$now" = "$stock" ] || [ "$now" = "$ours" ]; then
        [ "$(sha "$MODPATH/early/$source")" = "$ours" ] || abort "安装包损坏：$source"
    elif [ "$source" = vintf/clearkey.xml ] && [ -f "$CK_ADD" ]; then
        # 覆盖安装：上次就是重新生成的，手机读到的是上次那份，原清单从上次留的底稿拿
        base="$target"
        old=$(awk -F'\t' -v s="$source" '$1 == s { print $3 " " $4 }' "$OLD_VT" 2>/dev/null)
        b="/data/adb/modules/$ID/early/vintf/clearkey.base.xml"
        if [ -n "$old" ] && [ "${old#* }" = "$now" ] && [ "$(sha "$b")" = "${old%% *}" ]; then base="$b"; fi
        ck_merge "$base" </dev/null
    else
        abort "系统清单与适配版本不同：$target"
    fi
    printf '%s\t%s\t%s\t%s\t%s\n' "$source" "$target" "$stock" "$ours" "$label" >> "$MODPATH/early/vintf.tsv.new"
done < "$MODPATH/early/vintf.tsv"
mv -f "$MODPATH/early/vintf.tsv.new" "$MODPATH/early/vintf.tsv" || abort '准备系统清单失败'
. "$MODPATH/stock.conf"
# 音效配置对不上时，多半是别的音频模块（JamesDSP、ViPER4Android 等）挂了自己改过的配置：点名出来
fx_owner() { # 相对路径（odm/…）→ 带同一份文件的其他模块名
    for d in /data/adb/modules/*/; do
        n=${d%/}; n=${n##*/}
        [ "$n" != "$ID" ] && [ ! -e "$d/disable" ] && [ ! -e "$d/remove" ] || continue
        [ "$(sha "$d/system/$1")" = "$2" ] && { printf '%s' "$n"; return 0; }
    done
    return 1
}
fx_abort() { # 相对路径 当前校验值 提示
    if who=$(fx_owner "$1" "$2"); then
        abort "$3：被模块 $who 改过（它挂了自己的音效配置）。请先在模块管理里停用或卸载 $who，重启后再装本模块"
    fi
    abort "$3"
}
now=$(sha /odm/etc/audio_effects_config.xml)
[ "$now" = "$EFFECTS_STOCK" ] || [ "$now" = "$EFFECTS_OURS" ] || [ "$now" = "$EFFECTS_PREV" ] || fx_abort odm/etc/audio_effects_config.xml "$now" '系统音效配置与适配版本不同'
now=$(sha /vendor/etc/audio/sku_canoe/audio_effects_config.xml)
[ "$now" = "$SKU_STOCK" ] || [ "$now" = "$SKU_OURS" ] || [ "$now" = "$SKU_PREV" ] || fx_abort vendor/etc/audio/sku_canoe/audio_effects_config.xml "$now" '系统音效配置（sku_canoe）与适配版本不同'

# 杜比解码器并进系统原有的 media_codecs_vendor_audio.xml，/vendor/etc 里不多出文件。包里那份按一加 13 的原文件做；
# 本机的原文件不同就照本机的重新生成。系统的主清单没引用它、或格式不认识时，退回以前的做法（单独一份 media_codecs_c2_audio.xml）。
VC=vendor/etc/media_codecs_vendor_audio.xml
C2=vendor/etc/media_codecs_c2_audio.xml
is_dolby='/<MediaCodec name="c2\.dolby\./'
codecs_base() { awk "$is_dolby{s=1} !s{print} s&&/<\/MediaCodec>/{s=0}" "$1"; }    # 去掉杜比的（已装本模块时读到的带着）
codecs_dolby() { awk "$is_dolby{s=1} s{print} s&&/<\/MediaCodec>/{s=0}" "$1"; }
codecs_included() { # 引用 c2_audio 的主清单都要也引用 vendor_audio
    n=0
    for f in /vendor/etc/media_codecs*.xml /odm/etc/media_codecs*.xml; do
        [ -f "$f" ] && grep -q 'Include href="media_codecs_c2_audio\.xml"' "$f" || continue
        grep -q 'Include href="media_codecs_vendor_audio\.xml"' "$f" || return 1
        n=$((n+1))
    done
    [ "$n" -gt 0 ]
}
codecs_row() { # 新的相对路径：改两份清单里的路径和大小
    size=$(wc -c < "$MODPATH/system/$1"); size=$((size))
    awk -F'\t' -v OFS='\t' -v o="system/$VC" -v n="system/$1" -v t="/$1" -v z="$size" '$1 == o { $1 = n; $2 = t; $3 = z } { print }' "$MODPATH/files.tsv" > "$MODPATH/files.tmp" &&
        mv -f "$MODPATH/files.tmp" "$MODPATH/files.tsv" && sed -i "s|^system/$VC$tab|system/$1$tab|" "$MODPATH/labels.tsv" || abort '写入文件清单失败'
}
codecs_dolby "$MODPATH/system/$VC" > "$MODPATH/codecs.dolby"
codecs_base "$MODPATH/system/$VC" > "$MODPATH/codecs.pack"
[ "$(grep -c '</MediaCodec>' "$MODPATH/codecs.dolby")" = 2 ] || abort '安装包损坏：解码清单'
codecs_why=
if [ ! -f "/$VC" ]; then codecs_why='系统里没有这份清单'
elif ! codecs_included; then codecs_why='系统的主清单没有引用它'
elif codecs_base "/$VC" > "$MODPATH/codecs.base"; cmp -s "$MODPATH/codecs.base" "$MODPATH/codecs.pack"; then :
elif [ "$(grep -c '^[[:space:]]*</Decoders>' "$MODPATH/codecs.base")" -ge 1 ] && grep -q '</Included>' "$MODPATH/codecs.base"; then
    awk -v add="$MODPATH/codecs.dolby" '!done && /^[[:space:]]*<\/Decoders>/ { while ((getline l < add) > 0) print l; done = 1 } { print }' "$MODPATH/codecs.base" > "$MODPATH/system/$VC" || abort '准备解码清单失败'
    codecs_row "$VC"
    ui_print '- 系统的解码清单和一加 13 的不同，已照本机的那份加上杜比'
else codecs_why='格式不认识'
fi
if [ -n "$codecs_why" ]; then
    rm -f "$MODPATH/system/$VC"
    { printf '%s\n' "<?xml version='1.0' encoding='utf-8'?>" '<Included>' '    <Decoders>'; cat "$MODPATH/codecs.dolby"; printf '%s\n' '    </Decoders>' '</Included>'; } > "$MODPATH/system/$C2" || abort '准备解码清单失败'
    codecs_row "$C2"
    ui_print "- 杜比解码器单独放一份清单（${codecs_why}），功能不受影响"
fi
rm -f "$MODPATH/codecs.dolby" "$MODPATH/codecs.pack" "$MODPATH/codecs.base"

# 双声道空间音频（头部追踪）：实验性，默认关闭。开着会把所有双声道都塞进空间音频，
# 走扬声器时视频可能卡顿/没声音，所以默认不装这个库，只备一份在 stereospat/，
# 在杜比 App → 高级里打开后，重启时由 stereospat.sh sync 放上去，不用重刷。
SPAT_T=/odm/lib64/soundfx/libOplusSpatializerAidl.so
SPAT_S=system/odm/lib64/soundfx/libOplusSpatializerAidl.so
# 取实际生效的开关：优先沿用已装版本的设置，没有就用本包默认（0）
want_spat=$(sed -n 's/^STEREO_SPAT=\([01]\).*/\1/p' "/data/adb/modules/$ID/config.conf" 2>/dev/null | tail -n 1)
[ -n "$want_spat" ] || want_spat=$(sed -n 's/^STEREO_SPAT=\([01]\).*/\1/p' "$MODPATH/config.conf" | tail -n 1)
# 安装时用的是 KernelSU 的 busybox，它的 stat 不一定读得出安全标签，先用系统自己的
label_of() { /system/bin/stat -c %C "$1" 2>/dev/null || /system/bin/toybox stat -c %C "$1" 2>/dev/null || stat -c %C "$1" 2>/dev/null; }
spat_label=
spat_why=
if [ ! -f "$SPAT_T" ]; then spat_why='系统里没有这个库'
elif now=$(sha "$SPAT_T"); [ "$now" != "$SPAT_STOCK" ] && [ "$now" != "$SPAT_OURS" ]; then spat_why="库的版本不同（$(echo "$now" | cut -c1-12)）"
else
    # 标签照同目录里别的原厂库取：这个库本身可能被测试时的挂载盖住，读到的不一定是原标签
    for f in "${SPAT_T%/*}"/*.so; do
        [ "$f" != "$SPAT_T" ] && [ -f "$f" ] || continue
        spat_label=$(label_of "$f")
        [ -z "$spat_label" ] || break
    done
    [ -n "$spat_label" ] || spat_label=$(label_of "$SPAT_T")
    case "$spat_label" in u:object_r:*:s0) ;; *) spat_why="读不到安全标签（${spat_label:-空}）"; spat_label= ;; esac
fi
if [ -n "$spat_label" ]; then
    sed -i "s|@SPATLABEL@|$spat_label|" "$MODPATH/files.tsv" "$MODPATH/labels.tsv" || abort '写入文件清单失败'
    B="$MODPATH/stereospat"
    mkdir -p "$B" && cp "$MODPATH/$SPAT_S" "$B/lib.so" && sha "$B/lib.so" > "$B/sha" &&
        grep "^$SPAT_S$tab" "$MODPATH/files.tsv" > "$B/files.row" && grep "^$SPAT_S$tab" "$MODPATH/labels.tsv" > "$B/labels.row" || abort '准备空间音频库失败'
else
    mkdir -p "$MODPATH/stereospat" && echo "$spat_why" > "$MODPATH/stereospat/why"
fi
if [ -z "$spat_label" ] || [ "$want_spat" != 1 ]; then
    rm -f "$MODPATH/$SPAT_S"
    rmdir "$MODPATH/system/odm/lib64/soundfx" "$MODPATH/system/odm/lib64" 2>/dev/null
    sed -i "\|^$SPAT_S$tab|d" "$MODPATH/files.tsv" "$MODPATH/labels.tsv" || abort '写入文件清单失败'
fi
! grep -q '@SPATLABEL@' "$MODPATH/files.tsv" "$MODPATH/labels.tsv" || abort '文件清单不完整'

set_perm_recursive "$MODPATH" 0 0 0755 0644
while IFS="$tab" read -r source mode label; do
    set_perm "$MODPATH/$source" 0 0 "$mode" "$label"
done < "$MODPATH/labels.tsv"
for f in "$MODPATH"/*.sh "$MODPATH"/early/*.sh "$MODPATH/audioinfo" "$MODPATH/atmosprobe" "$MODPATH/bindmap/bin/nm"; do set_perm "$f" 0 0 0755; done

P=$(pick_preinit_dir)
[ ! -L "$P" ] || abort '早期目录是链接，已停止'
mkdir -p "$P" || abort '无法创建早期目录'
rm -f "$P/blocked" "$P/boot_try" "$P/rebooted" "$P/skip"
cp -R "$MODPATH/early/." "$P/" && cp "$MODPATH/files.tsv" "$P/files.tsv" || abort '复制早期文件失败'
{
    echo "WANT_MODEL='$(getprop ro.product.model)'"
    echo "WANT_SDK='$(getprop ro.build.version.sdk)'"
    echo "WANT_FINGERPRINT='$(getprop ro.build.fingerprint)'"
} > "$P/build.conf" || abort '无法记录系统版本'
chown -R 0:0 "$P"
chmod 0755 "$P" "$P"/*.sh
sync
while IFS="$tab" read -r source target stock ours label; do
    [ "$(sha "$P/$source")" = "$ours" ] || abort "早期文件写入不完整：$source"
done < "$P/vintf.tsv"
for f in early.sh gate.sh; do cmp -s "$MODPATH/early/$f" "$P/$f" || abort "早期文件写入不完整：$f"; done
cmp -s "$MODPATH/files.tsv" "$P/files.tsv" || abort '早期文件写入不完整：files.tsv'
echo "$P" > "$MODPATH/preinit-path"
sed -i "s|@PREINIT@|$P|g" "$MODPATH/initrc/dolby.rc" || abort '写入启动配置失败'
if grep -q '@PREINIT@' "$MODPATH/initrc/dolby.rc"; then abort '启动配置不完整'; fi

# 更新模块时保留原来的设置
for k in FREEZE_OPLUS FIX_AC3 FIX_SPAT AC4_MC AC4_IMS STEREO_SPAT MUSIC_ENHANCE AUDIO_INFO; do
    old=$(sed -n "s/^$k=\([01]\).*/\1/p" "/data/adb/modules/$ID/config.conf" 2>/dev/null | tail -n 1)
    [ -z "$old" ] || sed -i "s/^$k=.*/$k=$old/" "$MODPATH/config.conf"
done
old=$(sed -n 's/^SAVE_LOG=\([0-2]\).*/\1/p' "/data/adb/modules/$ID/config.conf" 2>/dev/null | tail -n 1)
[ -z "$old" ] || sed -i "s/^SAVE_LOG=.*/SAVE_LOG=$old/" "$MODPATH/config.conf"
old=$(sed -n 's/^AC4_TUNE=\([0-3]\).*/\1/p' "/data/adb/modules/$ID/config.conf" 2>/dev/null | tail -n 1)
[ -z "$old" ] || sed -i "s/^AC4_TUNE=.*/AC4_TUNE=$old/" "$MODPATH/config.conf"
old=$(sed -n 's/^DSEE=\([0-2]\).*/\1/p' "/data/adb/modules/$ID/config.conf" 2>/dev/null | tail -n 1)
[ -z "$old" ] || sed -i "s/^DSEE=.*/DSEE=$old/" "$MODPATH/config.conf"
old=$(sed -n 's/^ATMOS_GAME=\([0-3]\).*/\1/p' "/data/adb/modules/$ID/config.conf" 2>/dev/null | tail -n 1)
[ -z "$old" ] || sed -i "s/^ATMOS_GAME=.*/ATMOS_GAME=$old/" "$MODPATH/config.conf"
old=$(sed -n 's/^HRIR=\([0-3]\).*/\1/p' "/data/adb/modules/$ID/config.conf" 2>/dev/null | tail -n 1)
# 1.4.0-pma120.1 的 HRIR=0 是当时的临时默认，不是用户选的：升级时改回默认 2
[ "$old" = 0 ] && grep -q '^version=1.4.0-pma120.1$' "/data/adb/modules/$ID/module.prop" 2>/dev/null && old=2
[ -z "$old" ] || sed -i "s/^HRIR=.*/HRIR=$old/" "$MODPATH/config.conf"
old=$(sed -n 's/^SPAT_STYLE=\([0-3]\).*/\1/p' "/data/adb/modules/$ID/config.conf" 2>/dev/null | tail -n 1)
[ -z "$old" ] || sed -i "s/^SPAT_STYLE=.*/SPAT_STYLE=$old/" "$MODPATH/config.conf"

# 游戏名单：有就保留；第一次用名单时，先把已安装的、带杜比全景声插件的游戏加进去，不用自己添加
games="/data/adb/modules/$ID/games.list"
games_auto=0
if [ -f "$games" ]; then cp "$games" "$MODPATH/games.list" || abort '保留游戏列表失败'
else
    for g in $(dolby_games); do echo "$g" >> "$MODPATH/games.list" && games_auto=$((games_auto+1)); done
fi
# NoMount：默认不加载，由 post-fs-data.sh 决定怎么加载。
# 其他元模块不能留这个标记：官方的 meta-overlayfs 只在安装时把文件复制进自己的镜像，见到它就整个跳过，开机后一个文件都没有
if is_nomount; then touch "$MODPATH/skip_mount" || abort '无法禁止全局加载'
else gx_place || abort '准备加载文件失败'; fi
[ ! -d "/data/adb/modules/$ID/.runtime" ] || cp -a "/data/adb/modules/$ID/.runtime" "$MODPATH/"
rm -f "$MODPATH/.runtime/player.off"

ui_print "- 已适配 $model 当前系统，元模块：$(meta_name)"
if is_nomount && ! nm_scoped; then ui_print '- NoMount 低于 2.4.0：能用，但模块文件对所有应用可见；更新 NoMount 后只给系统进程看'; fi
is_nomount || {
    ui_print '- 不是 NoMount：功能一样，用挂载的方式换文件，元模块漏掉的由本模块自己补；挂载能被检测软件看到'
    ui_print '  以后换了元模块，要重新安装一次本模块'
}
ui_print '- 开机失败一次，下次会自动停用'
ui_print '- 系统更新后会自动停用，重新安装即可'
ui_print '- 重启进桌面后，可在 KernelSU 里打开本模块的页面，查看状态和日志、添加游戏'
ui_print '- 杜比 App 会在开机并确认稳定后安装'
if [ -n "$spat_label" ] && [ "$want_spat" = 1 ]; then
    ui_print '- 普通歌曲也进耳机空间音频（头部追踪）：开着，可在杜比 App → 高级里关'
elif [ -n "$spat_label" ]; then
    ui_print '- 普通歌曲也进耳机空间音频（头部追踪）：没开，可在杜比 App → 高级里打开'
else
    ui_print "- 双声道头部追踪跳过：$spat_why，其他功能照常"
fi
if [ "$(sha /system_ext/lib64/liboplusmediaplayerservice.so)" = "$PLAYER_STOCK" ]; then
    ui_print '- 系统播放器可放 AC3 / E-AC3，可在 config.conf 里关'
else
    ui_print '- 系统播放器和适配的版本不同，不修 AC3，其他功能照常'
fi
# 认得的版本见 stock.conf 的 NUPLAYER_STOCK（校验值:代码段位置:系统版本）
nu=$(sha /system/lib64/libmediaplayerservice.so)
case " $NUPLAYER_STOCK" in *" ${nu:-none}:"*) nu_ok=1 ;; *) nu_ok= ;; esac
if [ -n "$nu_ok" ]; then
    ui_print '- 配合手机自带的空间音频，可在 config.conf 里关'
    ui_print '- AC4 在耳机空间音频开着时输出 7.1.4，转头有效，可在 config.conf 里关'
else
    ui_print '- 系统播放器和适配的版本不同，空间音频不给 12 声道，其他功能照常'
fi
ui_print '- 耳机空间音频头部模型：默认 KEMAR（X9 Ultra 原厂文件已核对，与一加 13 相同）'
# 已装本模块时读到的是改好的副本，也算正常；档位 3（官方路线）还要 AudioFlinger 是认得的版本
game=$(sed -n 's/^ATMOS_GAME=\([0-3]\).*/\1/p' "$MODPATH/config.conf" | tail -n 1)
if ! grep -qE "^(STOCK_SHA|OUT_SHA1|OUT_SHA2|OUT_SHA3)=$(sha /system/lib64/libwilhelm.so) " "$MODPATH/atmosgame.sh"; then
    ui_print '- 系统 OpenSL ES 库和适配的版本不同，游戏杜比全景声不改，其他功能照常'
elif [ "$game" = 3 ] && ! grep -qE "^AF_(STOCK|OUT)_[0-9]+=$(sha /system/lib64/libaudioflinger.so) " "$MODPATH/atmosgame.sh"; then
    ui_print '- 系统 AudioFlinger 库和适配的版本不同，游戏杜比全景声不改，其他功能照常'
else
    ui_print '- 游戏（如三角洲行动）可开杜比全景声，由杜比游戏音效渲染（和原生杜比机一样），可在 config.conf 里改'
    if nm_scoped && [ "$game" = 3 ]; then
        ui_print '  只对名单里的游戏放行：在杜比 App 的“游戏全景声”或模块页面里添加，重开游戏生效'
        [ "$games_auto" = 0 ] || ui_print "  已自动加入 $games_auto 个带杜比插件的游戏"
    fi
    if is_nomount; then ui_print '  （别在 NoMount 里排除游戏，否则游戏看不到本模块）'
    else ui_print '  （游戏里打不开全景声时，在 KernelSU 里把这个游戏的“卸载模块”关掉）'; fi
fi
# ---- ColorOS 音乐增强（Andrea-lyz 的独立模块 4.3.0，并入 enhance/）--------------------------
# 设置按这个顺序找：本模块上一版的 enhance/、独立模块 coloros_music_enhance、更早的 SaltMusicEnhance。
# 只复制，不动正在用的目录；独立模块在最后一步才打卸载标记，安装失败时它原样保留。
EN_NEW="$MODPATH/enhance"
EN_SOLO=/data/adb/modules/coloros_music_enhance
EN_SALT=/data/adb/modules/SaltMusicEnhance
EN_FROM=
for d in "/data/adb/modules/$ID/enhance" "$EN_SOLO" "$EN_SALT"; do
    [ -f "$d/packages.txt" ] && { EN_FROM=$d; break; }
done
if [ -n "$EN_FROM" ]; then
    cp "$EN_FROM/packages.txt" "$EN_NEW/packages.txt" || abort '保留 ColorOS 音乐增强的应用名单失败'
    [ ! -f "$EN_FROM/apps.conf" ] || cp "$EN_FROM/apps.conf" "$EN_NEW/apps.conf" || abort '保留播放器直通设置失败'
    mkdir -p "$EN_NEW/.policy_state" || abort '创建策略状态目录失败'
    # 原始策略副本，以及“在线策略的替身文件要在开机时清掉”的记号
    for f in "$EN_FROM"/.policy_state/*.source.xml "$EN_FROM/.policy_state/meta_cloud"; do
        [ -f "$f" ] || continue
        cp "$f" "$EN_NEW/.policy_state/" || abort '保留原始策略副本失败'
    done
    for f in .original_multimedia.xml .original_hash .original_meta_audio_policy.xml .original_meta_audio_hash; do
        [ ! -f "$EN_FROM/$f" ] || cp "$EN_FROM/$f" "$EN_NEW/$f" || abort '保留原始策略副本失败'
    done
    for k in POLICY_TEMPLATE DIRECT_88K DIRECT_VOLUME LAB_DIRECT_ALL RESAMPLER_HQ STEREO_SPATIAL STEREO_SPATIAL_OFF; do
        v=$(sed -n "s/^$k=\([A-Za-z0-9_. +-]*\).*/\1/p" "$EN_FROM/config.conf" 2>/dev/null | tail -n 1)
        grep -q "^$k=" "$EN_FROM/config.conf" 2>/dev/null || continue
        case "$k=$v" in
            POLICY_TEMPLATE=qqmusic|POLICY_TEMPLATE=heytap|POLICY_TEMPLATE=netease) ;;
            DIRECT_88K=[01]|LAB_DIRECT_ALL=[01]|RESAMPLER_HQ=[01]) ;;
            DIRECT_VOLUME=off|DIRECT_VOLUME=[-+0-9]|DIRECT_VOLUME=[-+0-9][0-9]|DIRECT_VOLUME=[-+][0-9][0-9]) ;;
            STEREO_SPATIAL=*|STEREO_SPATIAL_OFF=*) ;;
            *) continue ;;
        esac
        sed -i "s/^$k=.*/$k=$v/" "$EN_NEW/config.conf" || abort '保留 ColorOS 音乐增强的设置失败'
    done
    case "$EN_FROM" in
        "$EN_SOLO") ui_print '- ColorOS 音乐增强：已从独立模块搬来全部设置' ;;
        "$EN_SALT") ui_print '- ColorOS 音乐增强：已从旧版 Salt Music音频增强 搬来设置' ;;
    esac
else
    # 1.5.6 的 88.2kHz 直通开关在本模块自己的 config.conf 里
    v=$(sed -n 's/^DIRECT_88K=\([01]\).*/\1/p' "/data/adb/modules/$ID/config.conf" 2>/dev/null | tail -n 1)
    [ -z "$v" ] || sed -i "s/^DIRECT_88K=.*/DIRECT_88K=$v/" "$EN_NEW/config.conf"
fi
if [ "$(sed -n 's/^MUSIC_ENHANCE=\([01]\).*/\1/p' "$MODPATH/config.conf" | tail -n 1)" = 0 ]; then
    ui_print '- ColorOS 音乐增强：设置为关闭（config.conf 的 MUSIC_ENHANCE）'
else
    en=$(
        MODDIR="$EN_NEW"; LOG="$EN_NEW/enhance.log"
        . "$EN_NEW/common/policy.sh" && . "$EN_NEW/common/direct.sh" || { echo broken; exit; }
        policy_nomount_ready || { echo nomount; exit; }
        policy_packages "$EN_NEW/packages.txt" >/dev/null 2>&1 || { echo packages; exit; }
        if [ "$(direct_setting)" = 0 ]; then echo direct_off
        elif direct_supported "$EN_SOLO" || direct_supported "/data/adb/modules/$ID/enhance"; then echo ok
        else echo direct_unsupported; fi
    )
    case "$en" in
        broken) abort 'ColorOS 音乐增强的脚本不完整，安装包可能损坏' ;;
        nomount) ui_print '- ColorOS 音乐增强：现在换不了系统文件，这部分可能不生效，杜比照常' ;;
        packages) ui_print '- ColorOS 音乐增强：enhance/packages.txt 有写错的行，音效名单这部分开机时会报错' ;;
        direct_off) ui_print '- ColorOS 音乐增强：音效名单照常；88.2kHz 直通设置为关闭' ;;
        direct_unsupported) ui_print '- ColorOS 音乐增强：系统音频策略库和适配的版本不同，直通不改，音效名单照常' ;;
        *) ui_print '- ColorOS 音乐增强：88.2kHz 起直通、按播放器指定直通、系统音乐音效名单，在杜比 App 的“音乐”页设置' ;;
    esac
fi
ui_print '- 想在通知栏看当前音频信息：杜比 App → 高级 → 打开“通知显示音频信息”'
ui_print "- 出错时自动存档到 $LOGS，可在 config.conf 里关"
ui_print '- 默认不停用 OPLUS 音效中心，可在模块页面（WebUI）里停用'
if [ -n "$LATE_ONLY" ]; then
    ui_print '- 这个 KernelSU 不支持模块启动配置（多见于临时 root）：'
    ui_print '  每次拿到 root、开机完成后自动补应用（会重启一次音频，可能有一两秒无声），不用手动操作'
    ui_print '  游戏杜比全景声要在系统启动早期换库，这种模式下不生效'
else
    ui_print '- 临时 root 下也能用：开机时没加载启动配置的话，开机完成后会自动补应用，不用手动操作'
fi
# 最后一步：独立安装的 ColorOS 音乐增强交给本模块接手（设置上面已经搬过来），重启时由管理器卸载
for d in "$EN_SOLO" "$EN_SALT"; do
    [ -d "$d" ] && [ ! -e "$d/remove" ] || continue
    if touch "$d/remove"; then
        ui_print "- 已给独立模块 ${d##*/} 打上卸载标记，重启后由本模块接手（两份同时运行会互相冲突）"
    else
        ui_print "- 请在重启前手动卸载独立模块 ${d##*/}，两份同时运行会互相冲突"
    fi
done
