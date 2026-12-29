#!/system/bin/sh
[ "$KSU" = true ] || abort '只支持 KernelSU'
say() { ui_print "$*"; echo "$*" >> "$REPORT"; }
REPORT="$MODPATH/report.txt"
. "$MODPATH/clean.sh"
ui_print ' '
ui_print '=============================='
ui_print "$RESULT"
ui_print '下面显示“安装失败”是正常的：'
ui_print '这个包只负责清理，不会装成模块。'
ui_print '=============================='
abort ' '
