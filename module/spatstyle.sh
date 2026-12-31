#!/system/bin/sh
# 耳机空间音频的“空间音频声场”：0 原厂，1 清晰，2 宽阔，3 影院。
# 用法：spatstyle.sh [0|1|2|3|status]   不给参数就按 config.conf 的 SPAT_STYLE。成功时最后一行是 "SPAT_STYLE <档> ok"。
#
# 空间音频从 /odm/etc/spatializer/HP_{MUSIC,MOVIE}_{BLUETOOTH,ANALOG,DIGITAL,GALILEO}.bin 读参数，只在耳机连上、音效新建时读。
# 做法：拿手机上的原厂文件，按 spatstyle/*.tab 改几十个数（虚拟音箱的方位、早期反射、混响、各声道音量），
# 核对结果后让那八个路径读到改好的文件。头部模型是另外的文件（见 hrir.sh），两者互不影响。
# 重启就没了；开机时 service.sh 会按设置再设一次。不改系统文件。表由 tools/spatializer/style.py 生成。
M=${0%/*}
. "$M/common.sh"
D=/odm/etc/spatializer
OUT="$M/spatstyle"
# 适配的原厂文件（X9 Ultra 17.0.2.300，四种连接方式相同）和三档改好后的 SHA-256
SHA_music_0=7bbc67bf70e53bb86e9ab5a418586c0ad44d7b947407298ed889483c79bc0e6f
SHA_music_1=583bcedf9856288604a73ce2b141ed4294bd29062ec420f783181832c2fcccea
SHA_music_2=0f4cbb5f02dc0704a303c9fc85618b1538f5e0288fac70edc2635c7e3bf54aca
SHA_music_3=476668c34b58945bcf84d1d44ced8cbee42ac99e11706f46af51019d56def7cf
SHA_movie_0=8f999dc66970614f578ec44a2ee6c76a246e2bcdf5a29c10f61a47a1ffcb792d
SHA_movie_1=eca6ef35163715a317ed6d3b9ff66cc53590cf1c7457aca90734c75a8c4d7aaf
SHA_movie_2=8c8f932aea3aaee5d8484be22f2e4f706a0fb0273209e1413f8cd025b65f2dbe
SHA_movie_3=7ae50745f5692679ca1d3b4d4971efe66e51011c15d90a22fd8daa108328d633
NAME1=clear NAME2=wide NAME3=cinema
sha() { set -- $(sha256sum "$1" 2>/dev/null); echo "$1"; }
fail() { echo "SPAT_STYLE $v fail $*"; exit 1; }

v=$(sed -n 's/^SPAT_STYLE=\([0-3]\).*/\1/p' "$M/config.conf" 2>/dev/null | tail -n 1)
case "$v" in 0|1|2|3) ;; *) v=0 ;; esac
if [ "$1" = status ]; then   # 设置里的档、现在实际生效的档
    now=$(timeout 3 "$(nm_dir)/bin/nm" rule list 2>/dev/null | sed -n 's|.*HP_MUSIC_BLUETOOTH.bin -> .*/spatstyle/music\([1-3]\)\.bin.*|\1|p' | head -n 1)
    echo "spatstyle $v ${now:-0}"
    exit 0
fi
[ -z "$1" ] || v=$1
case "$v" in 0|1|2|3) ;; *) echo "SPAT_STYLE $v fail 档位不对"; exit 1 ;; esac

all= pairs=
for k in MUSIC MOVIE; do for c in BLUETOOTH ANALOG DIGITAL GALILEO; do
    f="$D/HP_${k}_$c.bin"
    all="$all $f"
done; done
# 先撤掉旧规则，下面才能读到真正的原厂文件
nm_remove $all || fail '撤回旧规则失败'
[ "$v" != 0 ] || { echo 'SPAT_STYLE 0 ok'; exit 0; }

eval name=\$NAME$v
for k in music movie; do
    eval stock=\$SHA_${k}_0 want=\$SHA_${k}_$v
    out="$OUT/$k$v.bin"
    [ "$k" = music ] && K=MUSIC || K=MOVIE
    n=0
    for c in BLUETOOTH ANALOG DIGITAL GALILEO; do   # 和适配的原厂文件不同的，那一种连接方式不换
        f="$D/HP_${K}_$c.bin"
        [ "$(sha "$f")" = "$stock" ] || continue
        n=$((n+1)); src=$f; pairs="$pairs $f $out"
    done
    [ "$n" -gt 0 ] || fail '原厂空间音频参数和适配的版本不同'
    if [ "$(sha "$out")" != "$want" ]; then
        rm -f "$out.tmp"
        cp "$src" "$out.tmp" || fail '复制原厂文件失败'
        while read -r o b; do
            "$BB" printf "$b" | "$BB" dd of="$out.tmp" bs=1 seek="$o" conv=notrunc 2>/dev/null
        done < "$OUT/${name}_$k.tab"
        [ "$(sha "$out.tmp")" = "$want" ] && mv -f "$out.tmp" "$out" || { rm -f "$out.tmp"; fail '改参数出错'; }
    fi
    chmod 644 "$out"
    chcon u:object_r:vendor_configs_file:s0 "$out" || fail '设标签失败'
done
nm_add_system $pairs || {
    nm_remove $all
    fail '没换上'
}
echo "SPAT_STYLE $v ok"
