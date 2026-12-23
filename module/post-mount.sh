#!/system/bin/sh
# 元模块加载完文件之后、audioserver 启动之前：ColorOS 音乐增强在这里交付音效策略和直通。
# 和杜比部分互不依赖：杜比这次不启用（系统更新、开机异常保护等），它也照常运行。
M=${0%/*}
. "$M/common.sh"
enhance_on || exit 0
R="$M/.runtime"
mkdir -p "$R"
up() { read -r u _ < /proc/uptime; echo "$u"; }
# 这个阶段会挡住开机，最多等 8 秒；没做完就让它在后台继续，开机先走，做好的结果留着下次开机直接用
begin=$(up)
rm -f "$R/enhance.done" "$R/enhance.late"
echo "BEGIN $begin" > "$R/post-mount.log"
(
    /system/bin/sh "$EN/post-mount.sh"
    echo "DONE $(up)" >> "$R/post-mount.log"
    : > "$R/enhance.done"
    # 开机没等它：做完再刷新一次状态
    [ ! -e "$R/enhance.late" ] || { rm -f "$R/enhance.late"; /system/bin/sh "$EN/service.sh" --check-only; }
) >/dev/null 2>&1 &
n=0
while [ ! -e "$R/enhance.done" ]; do
    if [ "$n" -ge 80 ]; then : > "$R/enhance.late"; echo "LATE $(up) 开机不再等，转到后台" >> "$R/post-mount.log"; break; fi
    sleep 0.1; n=$((n+1))
done
exit 0
