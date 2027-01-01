#!/system/bin/sh
# shellcheck shell=sh
# NoMount owns VFS delivery. Dolby port: with any other metamodule, the bundled stand-in for nm
# (same commands, bind mounts of single files) takes its place. Only our own mounts count as rules then;
# whether something else is mounted on a target is not asked, that is how those metamodules work.
# A mounted file in /data cannot be replaced by the system: a new policy from the cloud waits until this module is off.
POLICY_BIND=
if [ -z "$POLICY_NOMOUNT_MODULE" ]; then
    POLICY_NOMOUNT_MODULE=/data/adb/modules/nomount
    if [ -x "${MODDIR%/*}/bindmap/bin/nm" ] &&
        { [ -n "$DOLBY_BIND" ] || [ "$(readlink -f /data/adb/metamodule 2>/dev/null)" != "$POLICY_NOMOUNT_MODULE" ]; }; then
        POLICY_NOMOUNT_MODULE="${MODDIR%/*}/bindmap"
        POLICY_NOMOUNT_DATA="$POLICY_NOMOUNT_MODULE"
        POLICY_BIND=1
    fi
fi
POLICY_NOMOUNT_DATA=${POLICY_NOMOUNT_DATA:-/data/adb/nomount}

policy_nomount_ready() {
    [ -x "$POLICY_NOMOUNT_MODULE/bin/nm" ] || return 1
    [ ! -e "$POLICY_NOMOUNT_MODULE/disable" ] && [ ! -e "$POLICY_NOMOUNT_MODULE/remove" ] || return 1
    [ ! -e "$POLICY_NOMOUNT_DATA/disable" ] || return 1
    "$POLICY_NOMOUNT_MODULE/bin/nm" version >/dev/null 2>&1
}

# 0 = a rule affects this path, 1 = no rule, 2 = API unavailable.
# Include ancestor rules, whiteouts and UID rules when protecting source copies.
policy_nomount_active() (
    [ -x "$POLICY_NOMOUNT_MODULE/bin/nm" ] || return 1
    "$POLICY_NOMOUNT_MODULE/bin/nm" version >/dev/null 2>&1 || return 2
    rules=$("$POLICY_NOMOUNT_MODULE/bin/nm" rule list 2>/dev/null) || return 2
    POLICY_TARGET="$1" awk '
        BEGIN { target=ENVIRON["POLICY_TARGET"] }
        $1 ~ /^\// { path=$1; if (path==target || path=="/" || index(target,path "/")==1) found=1 }
        END { exit !found }' <<EOF
$rules
EOF
)

policy_nomount_matches() (
    policy_nomount_ready || return 1
    # Straight into grep. The system shell has no printf of its own, and the list as an argument of the external one
    # fails from 128 KB on ("Argument list too long"): a theme or font module brings that many rules.
    # Exact default-UID file mapping, or the one for all system processes (see policy_rule_put); other UID-only,
    # whiteout and parent rules are insufficient.
    "$POLICY_NOMOUNT_MODULE/bin/nm" rule list 2>/dev/null | grep -F -x -e "$1 -> $2" -e "$1 -> $2 [UID: $POLICY_SYS_UID]" >/dev/null
)

# Dolby port: every process that reads these files (audioserver, system_server, media, Atlas) has a UID below 10000.
POLICY_SYS_UID=0-9999
policy_rule_del() {
    "$POLICY_NOMOUNT_MODULE/bin/nm" rule del "$1" >> "$LOG" 2>&1
    [ -n "$POLICY_BIND" ] || "$POLICY_NOMOUNT_MODULE/bin/nm" rule del --uid-range "$POLICY_SYS_UID" "$1" >/dev/null 2>&1
    return 0
}

# target file: deliver it and check that it can be read back. On some phones the rule for everybody does not take effect
# while those the Dolby module adds for system processes do: then use that kind. What happened goes to the log.
policy_rule_put() (
    nm="$POLICY_NOMOUNT_MODULE/bin/nm"
    want=$(policy_hash "$2") || { policy_log "rule: cannot read $2"; return 1; }
    for scope in all "$POLICY_SYS_UID"; do
        if [ "$scope" = all ]; then said=$("$nm" rule add "$1" "$2" 2>&1); code=$?
        else said=$("$nm" rule add --uid-range "$scope" "$1" "$2" 2>&1); code=$?; fi
        seen=$(policy_hash "$1")
        if policy_nomount_matches "$1" "$2" && [ "$seen" = "$want" ]; then
            [ "$scope" = all ] || policy_log "rule: $1 works for system processes only"
            return 0
        fi
        policy_log "rule: $1 scope=$scope code=$code said=[$said] want=$(echo "$want" | cut -c1-12) seen=$(echo "$seen" | cut -c1-12) rules=$("$nm" rule list 2>/dev/null | wc -lc | tr -s ' \n' ' ') listed=[$("$nm" rule list 2>&1 | grep -F "$1" | tr '\n' ';')]"
        policy_rule_del "$1"
        [ -z "$POLICY_BIND" ] || return 1
    done
    return 1
)

# Standard system tree for metamount.sh; /data is intentionally not mirrored.
policy_delivery_path() {
    case "$1" in
        /system_ext/etc/Multimedia_Daemon_List.xml|/system_ext/etc/Meta_Audio_Policy.xml)
            printf '%s/system%s\n' "$MODDIR" "$1" ;;
        /system/system_ext/etc/Multimedia_Daemon_List.xml|/system/system_ext/etc/Meta_Audio_Policy.xml)
            printf '%s%s\n' "$MODDIR" "$1" ;;
        /data/oplus/multimedia/Multimedia_Daemon_Online_List.xml|/data/oplus/multimedia/Meta_Audio_Policy_Online.xml)
            printf '%s\n' "$2" ;;
        *) return 1 ;;
    esac
}

# Dolby port: NoMount keeps its rules in the kernel, so they outlive a soft reboot (temporary root) while everything
# else starts over. Takes back the rules that point into this directory, also those whose file was replaced since
# (NoMount lists them with "(deleted)", as after a module update), and those of the standalone module it replaced.
# "direct" keeps the audio libraries in place.
policy_withdraw() (
    policy_nomount_ready || return 1
    nm="$POLICY_NOMOUNT_MODULE/bin/nm"
    rules=$("$nm" rule list 2>/dev/null) || return 1
    rc=0
    while read -r path arrow real rest; do
        [ "$arrow" = '->' ] || continue
        case "$real" in
            "$MODDIR"/direct/*) [ "$1" != direct ] || case "$rest" in '(deleted)'*) ;; *) continue ;; esac ;;
            "$MODDIR"/*) ;;
            */modules/coloros_music_enhance/*|*/modules/SaltMusicEnhance/*) case "$rest" in '(deleted)'*) ;; *) continue ;; esac ;;
            *) continue ;;
        esac
        case "$rest" in
            *"[UID: $POLICY_SYS_UID]") "$nm" rule del --uid-range "$POLICY_SYS_UID" "$path" >> "$LOG" 2>&1 || rc=1 ;;
            *) "$nm" rule del "$path" >> "$LOG" 2>&1 || rc=1 ;;
        esac
    done <<EOF
$rules
EOF
    return "$rc"
)

# Forget that this boot was prepared already, so that it is done again with the current settings.
policy_session_reset() {
    policy_withdraw "$1" || policy_log "ERROR: rules of the previous session could not be taken back"
    state="$MODDIR/.policy_state"
    rm -f "$state/boot_id" "$state/complete" "$state/atlas_verified" "$state/manifest" "$state/errors"
    rmdir "${state:?}"/*.lock 2>/dev/null
    return 0
}

policy_delivery_clear_tree() {
    # Only our two generated files; no directory deletion or unrelated module data.
    rm -f "$MODDIR/system/system_ext/etc/Multimedia_Daemon_List.xml" \
        "$MODDIR/system/system_ext/etc/Meta_Audio_Policy.xml"
}

policy_nomount_apply() (
    policy_nomount_ready || { policy_log "ERROR: NoMount unavailable; no delivery attempted"; return 1; }
    [ -s "$MODDIR/.policy_state/manifest" ] || return 1
    while IFS='|' read -r id kind target output source_hash expected_hash version; do
        [ -n "$id" ] || continue
        case "$id" in *[!A-Za-z0-9_]*) return 1 ;; esac
        [ "$output" = "$MODDIR/policy/$id.xml" ] || return 1
        real=$(policy_delivery_path "$target" "$output") || return 1
        policy_is_mounted "$target"
        mounted=$?
        policy_nomount_active "$target"
        redirected=$?
        if [ "$mounted" -ne 1 ] || [ "$redirected" -ne 1 ]; then
            policy_log "$id ERROR: existing mount/rule or unavailable state; delivery refused"
            printf '%s|delivery_conflict\n' "$id" >> "$MODDIR/.policy_state/errors"
            continue
        fi
        if [ "$(policy_hash "$target")" != "$source_hash" ] || [ "$(policy_hash "$output")" != "$expected_hash" ]; then
            policy_log "$id ERROR: source/output changed after preparation"
            printf '%s|changed\n' "$id" >> "$MODDIR/.policy_state/errors"
            continue
        fi
        if [ "$real" != "$output" ]; then
            mkdir -p "$(dirname "$real")" || return 1
            tmp="$real.tmp.$$"
            cp "$output" "$tmp" && chmod 0644 "$tmp" && mv -f "$tmp" "$real" || {
                rm -f "$tmp"; return 1;
            }
        fi
        # Register now as well as publishing the system tree: this avoids relying
        # on scanner timing and supplies the online /data targets it never scans.
        # Metamount later repeats the identical system mapping idempotently.
        if policy_rule_put "$target" "$real" &&
            policy_nomount_matches "$target" "$real" &&
            [ "$(policy_hash "$target")" = "$expected_hash" ]; then
            policy_log "$id NoMount rule and content verified: version=$version target=$target"
        else
            policy_log "$id ERROR: NoMount rule/content verification failed"
            printf '%s|redirect_failed\n' "$id" >> "$MODDIR/.policy_state/errors"
        fi
    done < "$MODDIR/.policy_state/manifest"
)
