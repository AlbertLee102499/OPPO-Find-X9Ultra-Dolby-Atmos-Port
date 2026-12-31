#!/system/bin/sh
# 临时 root 下，ColorOS 音乐增强改了设置以后不用重启手机：撤掉旧的替换，按现在的设置重新准备、交付，再让系统重读名单。
# （真重启会丢掉临时 root；软重启时内核没换，NoMount 的规则也还在。）
# 用法：enhance_reapply.sh policy   只重做音效名单，声音不中断
#       enhance_reapply.sh all      连同直通和总开关，音频服务会重启一次（一两秒无声）
#       enhance_reapply.sh reload   只让系统重读已经交付的名单
M=${0%/*}
. "$M/common.sh"
R="$M/.runtime"; mkdir -p "$R"
is_late || exit 0
# 一次只做一个：记下进程号，前一个还在就等它（最多 70 秒）；它被杀掉的话进程号已经不在，直接接手
pidf="$R/reapply.pid"
n=0
while p=$(cat "$pidf" 2>/dev/null) && [ -n "$p" ] && [ "$p" != $$ ] && grep -q enhance_reapply "/proc/$p/cmdline" 2>/dev/null; do
    [ "$n" -lt 70 ] || exit 1
    sleep 1; n=$((n+1))
done
echo $$ > "$pidf"
exec >> "$R/reapply.log" 2>&1
echo "$(date '+%F %T') $1"
reload() { if ( MODDIR="$EN"; LOG="$EN/enhance.log"; . "$EN/common/policy.sh" && policy_stereo_apply ); then echo '系统已重读名单'; else echo '名单没能马上重读'; fi; }
case "$1" in
    reload) if enhance_on; then reload; fi; exit 0 ;;
    policy) enhance_on || exit 0; keep=direct ;;
    all) keep= ;;
    *) exit 2 ;;
esac
S="$EN/.policy_state"
if enhance_on; then
    # 只重做名单时不动直通：它的状态照旧，免得把“改过还没生效”冲掉。重做全部时，上次应用后还没来得及确认的计数不算
    if [ "$1" = policy ]; then cp "$S/direct" "$R/direct.keep" 2>/dev/null || rm -f "$R/direct.keep"
    elif [ "$(cat "$S/direct.try" 2>/dev/null)" = 1 ]; then rm -f "$S/direct.try"; fi
    POLICY_KEEP=$keep /system/bin/sh "$EN/post-fs-data.sh"
    /system/bin/sh "$EN/post-mount.sh"
    if [ "$1" = policy ] && [ -f "$R/direct.keep" ]; then mv -f "$R/direct.keep" "$S/direct"; fi
else
    ( MODDIR="$EN"; LOG="$EN/enhance.log"; . "$EN/common/policy.sh" && policy_session_reset )
    enhance_off_status
fi
if [ "$1" = all ]; then
    echo "$(boot_id) $(enhance_setting)" > "$R/enhance.boot"
    /system/bin/sh "$M/tmproot.sh" apply > "$R/tmproot.log" 2>&1
fi
if enhance_on; then reload; /system/bin/sh "$EN/service.sh" --check-only
else ( MODDIR="$EN"; LOG="$EN/enhance.log"; . "$EN/common/policy.sh" && policy_reload rom_update=true ); fi
echo "$(date '+%F %T') 完成"
