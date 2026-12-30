#!/system/bin/sh
# 元模块漏掉的文件由模块自己补上（NoMount 不用这个，它的规则是逐条核对过的）。
# 各家元模块的做法不一样：有的不管 /odm，有的只在安装时复制一次文件，有的有自己的名单。
# 在元模块加载完之后、杜比服务启动之前运行：逐个核对 files.tsv，都在就什么也不做；
#   - 系统里有、但不是我们的：单独挂上这一个；
#   - 系统里没有的（只读分区不能新增文件）：把漏掉的复制到内存里，用 overlayfs 叠到所在的目录上。
# 补完还不对的，由 gate.sh 照常处理（停用并重启一次），不会卡住开机。
M=${0%/*}
. "$M/common.sh"
enter_init_ns "$@"
tab=$(printf '\t')
nl='
'
S="$M/.fill"
list=$(cat "$M/files.tsv"; gx_row)
[ -n "$list" ] || exit 0
want=$(echo "$list" | cut -f2-)
now=$(echo "$list" | cut -f2 | xargs stat -c "%n$tab%s$tab%C" 2>/dev/null)
[ "$now" != "$want" ] || { echo 'FILL 0 元模块都加载了'; exit 0; }

good() { [ -f "$target" ] && [ "$(stat -c %s "$target")" = "$size" ] && [ "$(stat -c %C "$target")" = "$label" ]; }
# 目录下面还有别的挂载：叠上去会把它们盖住
below() { awk -v d="$1/" 'index($5, d) == 1 { f = 1 } END { exit !f }' /proc/1/mountinfo; }
wrong=; tops=; miss=0; stage=
while IFS="$tab" read -r source target size label; do
    good && continue
    miss=$((miss+1))
    if [ -e "$target" ]; then wrong="$wrong$source$tab$target$tab$label$nl"; continue; fi
    # 从所在目录往上找到系统里真有的那一级
    top=${target%/*}
    while [ -n "$top" ] && [ ! -d "$top" ]; do top=${top%/*}; done
    [ -n "$top" ] || { echo "FILL_FAIL 没有这个分区：$target"; continue; }
    if [ -z "$stage" ]; then
        mkdir -p "$S" && mount -t tmpfs -o mode=0755 KSU "$S" || { echo 'FILL_FAIL 建不了临时目录'; exit 1; }
        stage=1
    fi
    # 每个要叠的目录各放一份，互不包含
    n=$(echo "$tops" | grep -nxF "$top" | cut -d: -f1)
    if [ -z "$n" ]; then tops="$tops$top$nl"; n=$(echo "$tops" | grep -c .); mkdir "$S/$n"; fi
    to="$S/$n${target#"$top"}"
    mkdir -p "${to%/*}" && cp "$M/$source" "$to" && chown 0:0 "$to" && chcon "$label" "$to" || { echo "FILL_FAIL 复制不了：$target"; continue; }
    case "$target" in */bin/*) chmod 0755 "$to" ;; *) chmod 0644 "$to" ;; esac
done <<EOF
$list
EOF
# 先叠目录，后挂单个文件：反过来的话，挂好的会被目录盖住。上级目录先叠
echo "$tops" | awk 'NF { print length($0), NR, $0 }' | sort -n | while read -r _ n top; do
    if below "$top"; then echo "FILL_SKIP 目录下有别的挂载，不叠：$top"; continue; fi
    d="$S/$n"
    # 叠好以后，目录的标签和权限以我们这层为准，照原来的设
    find "$d" -type d -exec chcon "$(stat -c %C "$top")" {} + && find "$d" -type d -exec chmod 0755 {} + &&
        chown "$(stat -c %u:%g "$top")" "$d" && chmod "$(stat -c %a "$top")" "$d" &&
        mount -t overlay -o "lowerdir=$d:$top" KSU "$top" && echo "FILL_DIR $top" || echo "FILL_FAIL 叠不上：$top"
done
# 叠好的目录自己留着引用，这个入口可以收掉
[ -z "$stage" ] || umount -l "$S"
echo "$wrong" | while IFS="$tab" read -r source target label; do
    [ -n "$target" ] || continue
    if /system/bin/sh "$M/bindmap/bin/nm" rule add "$target" "$M/$source" && chcon "$label" "$M/$source"; then echo "FILL_FILE $target"; else echo "FILL_FAIL 挂不上：$target"; fi
done
left=0
while IFS="$tab" read -r source target size label; do
    good || { left=$((left+1)); echo "FILL_LEFT $target"; }
done <<EOF
$list
EOF
echo "FILL 元模块漏了 $miss 个，补上 $((miss-left)) 个"
