#!/system/bin/sh
# ColorOS 音乐增强（并入本模块的 enhance/）在临时 root 下的直通。
# 正常开机时直通在 post-mount 阶段挂好（audioserver 启动前）；临时 root 时 audioserver 早就在跑，
# enhance/common/direct.sh 会跳过（记成 late）。tmproot.sh 重启 audioserver 之前调这里：
# 先把两个音频策略库的 NoMount 规则挂上，紧接着重启的 audioserver 一启动就读到改好的副本。
# 其余保护照旧：改前改后都核对校验值、两个库要么都换要么都不换、audioserver 反复重启就撤掉规则。
MODDIR="${0%/*}/enhance"
LOG="$MODDIR/enhance.log"
umask 022
. "$MODDIR/common/policy.sh" || exit 1
. "$MODDIR/common/direct.sh" || exit 1
mkdir -p "$MODDIR/.policy_state" || exit 1
boot_id=$(cat /proc/sys/kernel/random/boot_id 2>/dev/null)
[ -n "$boot_id" ] || exit 1
policy_nomount_ready || { echo 'ColorOS 音乐增强：直通要用 NoMount 元模块，这次跳过'; exit 0; }
real_audio_pid() { pidof audioserver 2>/dev/null | awk '{print $1}'; }
# 马上就要重启 audioserver：这一刻不算“已经在跑”
direct_audio_pid() { :; }
direct_apply "$boot_id"
echo "ColorOS 音乐增强：直通 $(sed -n "s/^$boot_id|//p" "$MODDIR/.policy_state/direct" 2>/dev/null)"
# audioserver 重启以后照常做稳定性确认（反复重启就撤掉规则），再刷新状态
(
    direct_audio_pid() { real_audio_pid; }
    sleep 5
    direct_confirm "$boot_id"
    /system/bin/sh "$MODDIR/service.sh" --check-only
) >/dev/null 2>&1 &
exit 0
