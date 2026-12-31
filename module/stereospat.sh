#!/system/bin/sh
# “普通歌曲也进空间音频”（STEREO_SPAT）的开关。
# 用法：stereospat.sh 0|1     检查能不能开；能就输出 "STEREO_SPAT <值> ok"（由调用的一方写进 config.conf），重启后生效
#       stereospat.sh status  输出 "stereospat <设置> <现在>"，现在：0 没进，1 进，2 这台手机用不了
#       stereospat.sh sync    开机时调用（元模块加载文件之前）：照 config.conf 把改过的系统库放进文件清单，或拿掉
# 改过的库安装时备在 stereospat/ 里，两份清单里各一行也备好了（标签照手机原厂库填的）；用不了时那里只有 why（原因）。
M=${0%/*}
. "$M/common.sh"
B="$M/stereospat"
S=system/odm/lib64/soundfx/libOplusSpatializerAidl.so
PROP=ro.audio.stereo_spatialization_enabled
sha() { set -- $(sha256sum "$1" 2>/dev/null); echo "$1"; }
ready() { [ -s "$B/files.row" ] && [ -s "$B/labels.row" ] && [ -s "$B/sha" ] && [ "$(sha "$B/lib.so")" = "$(cat "$B/sha")" ]; }
drop() { rm -f "${M:?}/${S:?}"; }
v=$(conf STEREO_SPAT); [ -n "$v" ] || v=0

put_list() { # 清单 新增的行（不给就是拿掉）
    grep -vF "$S" "$1" > "$1.new"
    [ -z "$2" ] || cat "$2" >> "$1.new"
    chmod 644 "$1.new" && mv -f "$1.new" "$1"
}
case "$1" in
    status)
        if [ "$(getprop $PROP)" = true ]; then now=1; elif ready; then now=0; else now=2; fi
        echo "stereospat $v $now" ;;
    0) echo 'STEREO_SPAT 0 ok' ;;
    1) if ready; then echo 'STEREO_SPAT 1 ok'; else echo "STEREO_SPAT 1 fail $(cat "$B/why" 2>/dev/null)"; fi ;;
    sync)
        P=$(preinit_dir)
        has=0; ! grep -qF "$S" "$M/files.tsv" || has=1
        if [ "$v" = 1 ] && [ "$has" = 0 ]; then
            ready || { echo "STEREO_SPAT 开不了：$(cat "$B/why" 2>/dev/null)"; exit 0; }
            t=$(cut -f2 "$B/files.row"); . "$M/stock.conf"
            case "$(sha "$t")" in
                "$SPAT_STOCK"|"$SPAT_OURS") ;;
                *) echo 'STEREO_SPAT 开不了：系统库和安装时不同'; exit 0 ;;
            esac
            mkdir -p "$M/${S%/*}" && cp "$B/lib.so" "$M/$S" && chown 0:0 "$M/$S" && chmod 644 "$M/$S" &&
                chcon "$(cut -f4 "$B/files.row")" "$M/$S" &&
                [ "$(sha "$M/$S")" = "$(cat "$B/sha")" ] || { drop; echo 'STEREO_SPAT 放不进去'; exit 0; }
            put_list "$M/files.tsv" "$B/files.row"; put_list "$M/labels.tsv" "$B/labels.row"
        elif [ "$v" = 0 ] && [ "$has" = 1 ] && ready; then   # 没有备份就不拿掉，只关系统开关
            ! is_nomount || nm_remove "$(cut -f2 "$B/files.row")"
            put_list "$M/files.tsv"; put_list "$M/labels.tsv"; drop
        fi
        # gate.sh 照早期目录里的那份核对，两份要一样
        [ ! -f "$P/files.tsv" ] || cmp -s "$M/files.tsv" "$P/files.tsv" || { cp "$M/files.tsv" "$P/files.new" && mv -f "$P/files.new" "$P/files.tsv"; }
        # 软重启不会清掉这个属性
        if [ "$v" = 0 ] && [ "$(getprop $PROP)" = true ]; then
            rp=/data/adb/ksu/bin/resetprop
            if [ -x "$rp" ]; then "$rp" -n $PROP false; else /data/adb/ksud resetprop -n $PROP false; fi
        fi
        [ "$v" = 0 ] || echo "STEREO_SPAT_SYNC $v" ;;
    *) echo 'STEREO_SPAT ? fail'; exit 1 ;;
esac
