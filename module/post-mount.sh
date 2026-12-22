#!/system/bin/sh
# 元模块加载完文件之后、audioserver 启动之前：ColorOS 音乐增强在这里交付音效策略和直通。
# 和杜比部分互不依赖：杜比这次不启用（系统更新、开机异常保护等），它也照常运行。
M=${0%/*}
. "$M/common.sh"
enhance_on && /system/bin/sh "$EN/post-mount.sh" >/dev/null 2>&1
exit 0
