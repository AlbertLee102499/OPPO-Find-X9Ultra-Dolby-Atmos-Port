#!/system/bin/sh
# 杜比 App 的“ColorOS 音乐”页经后台小程序 audioinfo 调这里，只转给 enhance/common/webui.sh 认得的命令，
# 它自己会逐个检查参数。另外几条是本模块的：master 0|1（总开关，重启生效）、games …（游戏全景声名单）、reboot。
# 输出：webui.sh 的标准输出和错误输出，最后一行 "exit=<返回码>"。
M=${0%/*}
. "$M/common.sh"
case "$1" in
    state|playing|app|remove|volume|direct|lab|resampler|policy|stereo|template|tidal|stock) ;;
    master)
        case "$2" in 0|1) ;; *) echo exit=2; exit 0 ;; esac
        if grep -q '^MUSIC_ENHANCE=' "$M/config.conf"; then
            sed -i "s/^MUSIC_ENHANCE=.*/MUSIC_ENHANCE=$2/" "$M/config.conf"
        else
            printf '\nMUSIC_ENHANCE=%s\n' "$2" >> "$M/config.conf"
        fi
        echo "exit=$?"; exit 0 ;;
    # 游戏杜比全景声的名单（见 webui.sh）：games state|add 包名|remove 包名|sync，games check 重跑自检
    games)
        case "$2" in
            state|add|remove|sync) out=$(/system/bin/sh "$M/webui.sh" games "$2" "$3" 2>&1) ;;
            check) out=$(/system/bin/sh "$M/webui.sh" check 2>&1) ;;
            *) echo exit=2; exit 0 ;;
        esac
        rc=$?
        [ -z "$out" ] || printf '%s\n' "$out"
        echo "exit=$rc"; exit 0 ;;
    reboot) echo exit=0; sleep 1; svc power reboot || reboot; exit 0 ;;
    *) echo exit=2; exit 0 ;;
esac
if [ "$1" = state ]; then
    printf 'master=%s\n' "$(enhance_setting)"
    on=0; enhance_on && on=1
    printf 'running=%s\n' "$on"
    if enhance_pending; then echo masterpending=1; else echo masterpending=0; fi
    # nomount=0：现在换不了系统文件。不是 NoMount 时用模块自带的挂载方式，也算能用
    if (MODDIR="$EN"; . "$EN/common/nomount.sh" && policy_nomount_ready) 2>/dev/null; then echo nomount=1; else echo nomount=0; fi
fi
out=$(/system/bin/sh "$EN/common/webui.sh" "$@" 2>&1)
rc=$?
[ -z "$out" ] || printf '%s\n' "$out"
echo "exit=$rc"
