#!/system/bin/sh
# WebUI 的后台：页面（webroot/）只通过这里读状态、改设置。
# 用法：webui.sh state [fast]        当前状态，一行一条，各栏用制表符隔开（只读）；fast 只报版本、元模块、启用没有
#       webui.sh games state         只看游戏这部分（杜比 App 的“游戏全景声”用）
#       webui.sh logs                各份日志（只读）
#       webui.sh games add 包名      加一个游戏；档位 3 已生效时马上放行，重开游戏即可，不用重启手机
#       webui.sh games remove 包名   移除一个游戏
#       webui.sh games sync          按名单重新放行（游戏重装后 UID 会变）
#       webui.sh oplus on|off        打开或停用 OPLUS 音效中心，马上生效，重启后保持
#       webui.sh dsee on|off|1|2     索尼 DSEE（带 DSEE 的包才有），马上生效，重启后保持；on 就是 1
#       webui.sh check               重跑一次游戏杜比自检
#       webui.sh unblock             解除保护，下次开机再试一次
# 出错时把原因写到标准错误，返回非 0。
M=${0%/*}
. "$M/common.sh"
R="$M/.runtime"
P=$(preinit_dir)
G="$M/games.list"
GX_FILE="$M/atmosgame/libgameextimpl.so"
tab=$(printf '\t')
die() { echo "$*" >&2; exit 1; }
sha() { set -- $(sha256sum "$1" 2>/dev/null); echo "$1"; }

# item 分组 级别（good 正常 / bad 有问题 / off 没开）名称 说明
item() { echo "item$tab$1$tab$2$tab$3$tab$4"; }

# 临时 root 下 init 不认识模块的服务，是模块直接拉起的：按进程看
direct() { case "$1" in *.sh) [ -n "$(proc_of "$1")" ] ;; *) [ -n "$(main_of "$1")" ] ;; esac; }
svc_state() { # 服务名：init 的状态；init 不认识时看进程
    local st b=
    st=$(getprop "init.svc.$1")
    [ -z "$st" ] || { echo "$st"; return; }
    case "$1" in
        mio-dolby-hidl) b=$DMS_BIN ;;
        mio-dolby-dms) b=/system_ext/bin/hw/vendor.dolby.dms.service ;;
        mio-dolby-codec) b=/system_ext/bin/hw/dolbycodecservice ;;
        mio-dolby-info) b="$M/audioinfo.sh" ;;
        mio-dolby-spkwatch) b="$M/spkwatch.sh" ;;
    esac
    if [ -n "$b" ] && direct "$b"; then echo running; fi
}

services() {
    local s v bad late
    for s in hwservicemanager mio-dolby-hidl mio-dolby-dms mio-dolby-codec vendor.audio-hal-aidl audioserver; do
        v=$(svc_state "$s")
        # 临时 root：起不来已经停下的（见 tmproot.sh 的 svc_start），或正在反复重启
        if is_late && { [ -e "$R/svc.$s" ] || { [ "$s" = mio-dolby-dms ] && [ "$v" != running ]; }; }; then
            if [ "$s" = mio-dolby-dms ]; then late="$late；mio-dolby-dms 登记不上（临时 root 的限制），只影响杜比格式的解码，不影响均衡器和音效"; continue; fi
            v='反复退出，已停止重试'
        fi
        if is_late && [ "$s" = mio-dolby-hidl ] && [ "$v" = running ] && [ -n "$(command -v lshal)" ] && ! hidl_ok; then v='在运行，但没有登记上，均衡器和音效不起作用'; fi
        [ "$v" = running ] || bad="$bad；$s：${v:-没有启动}"
    done
    if [ -z "$bad" ]; then
        if [ -z "$late" ]; then item run good 系统服务 '6 个都在运行'; else item run good 系统服务 "其余 5 个都在运行$late"; fi
    else item run bad 系统服务 "${bad#；}"; fi
}

# 系统读到的每个文件都要和模块里的一模一样。一次算完两边的校验值，比逐个比对快得多
files() {
    { sed "s|^|$M/|" "$M/files.tsv" | cut -f1; cut -f2 "$M/files.tsv"; } | xargs sha256sum 2>/dev/null |
    awk -v m="$M/" '
        FNR == NR { split($0, f, "\t"); n++; src[n] = m f[1]; dst[n] = f[2]; next }
        { sum[$2] = $1 }
        END {
            for (i = 1; i <= n; i++) {
                if (sum[src[i]] != "" && sum[src[i]] == sum[dst[i]]) good++
                else if (++bad <= 5) list = list (list ? "；" : "：") dst[i]
            }
            if (n && !bad) printf "item\trun\tgood\t模块文件\t%d 个都已加载\n", good
            else printf "item\trun\tbad\t模块文件\t已加载 %d 个，没加载 %d 个%s\n", good, bad, list
        }' "$M/files.tsv" -
}

vintf() {
    local source target stock ours label bad way
    while IFS="$tab" read -r source target stock ours label; do
        if [ "$(sha "$target")" != "$ours" ]; then bad="$bad；没有替换：$target"
        elif grep -qF " $target " /proc/1/mountinfo; then way='（挂载方式）'; fi
    done < "$M/early/vintf.tsv"
    if [ -z "$bad" ]; then item run good 系统清单 "2 份都已替换$way"; else item run bad 系统清单 "${bad#；}"; fi
}

# 系统播放器日志里最后一条，去掉开头的开机秒数
player() { grep "$@" "$R/player.log" 2>/dev/null | tail -n 1 | sed 's/^[0-9]*s //; s/^空间音频：//'; }
player_item() { # 名称 日志 正常时的说明
    case "$2" in
        OK*) item feature good "$1" "$3" ;;
        '') item feature bad "$1" '系统播放器还没处理，没有记录' ;;
        *) item feature bad "$1" "$2" ;;
    esac
}

# ---- 虚拟低音、声场扩展：杜比 App 里的设置，加上核心正在用的 ----
APP_PREFS="/data/user_de/0/$DOLBY_APP/shared_prefs"
pref() { # 文件 键：App 存的值，没存过就是空
    sed -n "s/.* name=\"$2\" value=\"\([^\"]*\)\".*/\1/p; s/.*<string name=\"$2\">\([^<]*\)<.*/\1/p" "$APP_PREFS/$1.xml" 2>/dev/null | tail -n 1
}
scene_name() { case "$1" in 0) echo 动态 ;; 1) echo 视频 ;; 2) echo 音乐 ;; 3) echo 游戏 ;; 4) echo 工作 ;; 5) echo 休闲 ;; 6) echo 心情 ;; esac; }
bass_name() { case "$1" in 1) echo 较强 ;; 2) echo 强 ;; 3) echo 最强 ;; *) echo 原厂 ;; esac; }
width_name() { case "$1" in x) echo 横屏环绕 ;; 1) echo 较宽 ;; 2) echo 宽 ;; 3) echo 最宽 ;; *) echo "$2" ;; esac; }
style_name() { case "$1" in 1) echo 清澈 ;; 2) echo 房间 ;; *) echo 标准 ;; esac; }

# 现问核心一次。正在放歌、声音经过杜比、而且设过这两项时，核心看到这个属性变了，会马上往系统日志写一行
#   play code=档位 out=输出 fs=采样率 ch=声道 vbm=杜比自带的虚拟低音 low=低音 add=加上的谐波 song=歌本身（见 patch/swdap_field.c）
# 最多等 2 秒；没有回应再看最近 15 秒的日志（播放时它平时 10 秒写一行）。更早的不算，可能已经换歌、换设置了
field_live() {
    local t line
    t=$(date '+%m-%d %H:%M:%S.000')
    { sleep 0.2; setprop debug.mio.dolby.field "$(date +%s)"; } > /dev/null 2>&1 &
    line=$("$BB" timeout 2 logcat -b main -v raw -T "$t" -m 1 -e '^play ' -s DolbyField:I 2>/dev/null | grep '^play ' | tail -n 1)
    if [ -z "$line" ]; then
        t=$(date -d "@$(($(date +%s) - 15))" '+%m-%d %H:%M:%S.000' 2>/dev/null) || return 0
        line=$("$BB" timeout 2 logcat -b main -v raw -d -T "$t" -s DolbyField:I 2>/dev/null | grep '^play ' | tail -n 1)
    fi
    echo "$line"
}

# 正在放的每一路声音走了哪条路，一行一路，没在放就没有输出。各栏见 sound.awk
sound_now() {
    {
        echo '@pkg'; cat /data/system/packages.list 2>/dev/null
        echo '@policy'; "$BB" timeout 5 dumpsys media.audio_policy 2>/dev/null
        echo '@flinger'; "$BB" timeout 5 dumpsys media.audio_flinger 2>/dev/null
    } | awk -f "$M/sound.awk"
}

sound_item() { # sound_now 的结果：挑出在放的歌（或游戏），说清经没经过杜比和空间音频
    local app use ch rate out type outrate dap spat holo flag level=good d s
    flag=$(getprop debug.mio.dolby.spat)
    app=$(printf '%s\n' "$1" | awk -F'\t' '
        $3 == 1 || $3 == 14 || $3 == 0 {
            score = ($3 == 1 ? 8 : $3 == 14 ? 4 : 2) + ($14 ? 0 : 16) + ($7 == 7 ? 2 : 0) + ($4 > 2 ? 2 : 0)
            if (score > best) { best = score; line = $2 "|" $3 "|" $4 "|" $5 "|" $6 "|" $7 "|" $8 "|" $9 "|" $11 "|" $12 }
        }
        END { print line }')
    if [ -z "$app" ]; then item feature off 正在放的声音 '没有。放着歌再打开这一页，能看到它有没有经过杜比和空间音频'; return; fi
    IFS='|' read -r app use ch rate out type outrate dap spat holo <<EOF
$app
EOF
    case "$type" in
        1|4|8) item feature good 正在放的声音 "$app：$ch 声道 $rate Hz，直通或硬件解码，不经过杜比和空间音频（$out，$outrate Hz）"; return ;;
    esac
    if [ "$(pref dolby_prefs dolby_enable)" = false ]; then d='杜比在 App 里关着'
    else
        case "$dap" in
            on) d='经过杜比' ;;
            held) d='杜比被系统停着'; level=bad ;;
            off) d='杜比没打开'; level=bad ;;
            *) d='没经过杜比'; level=bad ;;
        esac
    fi
    if [ "$type" = 7 ] && [ "$spat" = 1 ]; then s='经过空间音频'
    elif [ "${flag:-0}" = 0 ]; then s='空间音频没开'
    elif [ "$holo" = 1 ]; then s='被系统的全息音频接走，没进空间音频'; level=bad
    elif [ "$ch" -le 2 ] && [ "$(getprop ro.audio.stereo_spatialization_enabled)" != true ]; then s='没进空间音频（普通歌曲默认不进，可在杜比 App 的“高级”里打开）'
    else s='没进空间音频，手动切一首试试'; [ "$use" != 1 ] || level=bad; fi
    item feature "$level" 正在放的声音 "$app：$ch 声道 $rate Hz，$d，$s（$out，$outrate Hz）"
}

sound_log() { # 日志里的那一节
    local v f id
    v=$(sound_now)
    if [ -z "$v" ]; then echo '没有声音在放'
    else
        printf '%s\n' "$v" | awk -F'\t' '{
            printf "%s 用途 %s：%d 声道 %d Hz → %s 类型 %s %d Hz，杜比 %s，空间音频效果 %s，进空间音频 %s，全息音频 %s 场景 %s%s\n",
                $2, $3, $4, $5, $6, $7, $8, $9, $10, $11, $12, $13, $14 ? "，静音" : "" }'
    fi
    "$BB" timeout 5 dumpsys media.audio_policy 2>/dev/null | sed -n '/^ *Spatializer:/,/EffectHandle/p' |
        grep -E 'mLevel|Desired|Num Active|OutputStreamHandle|HeadSensorHandle|Stereo Spatialization' | sed 's/^ *//'
    # 系统选输出时的记录：歌是进了空间音频（canBeSpatializedInt）还是被全息音频接走（forceMeta），打开空间音频时切了哪几路（invalidate for）
    "$BB" timeout 5 logcat -d -v time -s APM_AudioPolicyManager:D AudioPolicyManagerExtImpl:D 2>/dev/null |
        grep -E 'canBeSpatializedInt=|invalidate for|spatializer_invalidate_check|mSpatialheadphoneState changed|imcompatible spatializer' | tail -n 15
    [ -d "$EN" ] || return 0
    echo "音效名单：$(grep -vE '^[[:space:]]*(#|$)' "$EN/packages.txt" 2>/dev/null | tr -d '\r' | tr '\n' ' ')"
    grep -E '^(STEREO_SPATIAL|STEREO_SPATIAL_OFF|DIRECT_88K)=' "$EN/config.conf" 2>/dev/null | tr '\n' ' '; echo
    for f in "$EN/.policy_state/"meta_audio_*.source.xml; do
        [ -f "$f" ] || continue
        id=${f##*/}; id=${id%.source.xml}
        echo "全息音频名单 $id：系统原有 $(grep -o '<MetaAudioItem>' "$f" | wc -l) 个应用，现在 $(grep -o '<MetaAudioItem>' "$EN/policy/$id.xml" 2>/dev/null | wc -l) 个"
    done
}

# 读出 App 里当前场景的设置：scene f on lv sw hw hs ct（虚拟低音的规则和 SoundField.bassOn 一致）
field_set() {
    scene=$(pref dolby_prefs dolby_profile)
    case "$scene" in [0-6]) ;; *) scene=0 ;; esac
    f="profile_$scene"
    lv=$(pref "$f" dolby_virtual_bass_level); case "$lv" in [1-3]) ;; *) lv=0 ;; esac
    sw=$(pref "$f" dolby_speaker_width); case "$sw" in [1-3]) ;; *) sw=0 ;; esac
    hw=$(pref "$f" dolby_headphone_width); case "$hw" in [1-3]) ;; *) hw=0 ;; esac
    hs=$(pref "$f" dolby_headphone_style); case "$hs" in [12]) ;; *) hs=0 ;; esac
    ct=$(pref "$f" dolby_speaker_crosstalk)
    [ "$ct" != true ] || sw=x      # 横屏环绕开着时不用宽度
    on=$(pref "$f" dolby_virtual_bass)
    if [ -z "$on" ]; then
        if [ "$lv" != 0 ]; then on=true
        else
            on=$(pref "$f" dolby_bass)
            if [ -z "$on" ]; then if [ "$scene" -lt 3 ]; then on=true; else on=false; fi; fi
        fi
    fi
}

field_items() { # 核心的回应
    local scene f lv sw hw hs ct on real st code= out= chn= low= add= song= k n bass width level why
    field_set
    n="“$(scene_name "$scene")”场景"
    if [ "$(pref dolby_prefs dolby_enable)" = false ]; then
        item feature off 虚拟低音 '杜比音效关着'
        item feature off 声场扩展 '杜比音效关着'
        item feature off 耳机空间风格 '杜比音效关着'
        return
    fi
    for k in $1; do
        case "$k" in code=*) code=${k#*=} ;; out=*) out=${k#*=} ;; ch=*) chn=${k#*=} ;; low=*) low=${k#*=} ;; add=*) add=${k#*=} ;; song=*) song=${k#*=} ;; esac
    done
    case "$code" in *[!0-9]*) code= ;; esac
    case "$chn" in ''|*[!0-9]*) chn=2 ;; esac
    real=$code      # 132～135 是横屏环绕，低音强度的算法和 100～103 一样
    if [ -n "$code" ] && [ "$code" -ge 132 ] && [ "$code" -le 135 ]; then code=$((code - 32)); fi
    st=0            # 120～131 是耳机：120 + 空间风格 × 4 + 宽度
    if [ -n "$code" ] && [ "$code" -ge 120 ] && [ "$code" -le 131 ]; then st=$(((code - 120) / 4)); code=$((code - st * 4)); real=$code; fi
    if [ -z "$code" ]; then why='现在没在放歌，或者声音没经过杜比（比如“直通”的高采样率歌曲）。放着歌再打开这一页，可以看到核心的实际情况'
    else why=; fi

    if [ "$on" != true ]; then item feature off 虚拟低音 "$n：外放没开"
    else
        level=good
        bass="$n：外放“$(bass_name "$lv")”"
        if [ -z "$code" ]; then bass="$bass。$why"
        elif [ "$out" = 1 ]; then bass="$bass。现在接着耳机，虚拟低音只在外放时起作用"
        elif [ "$code" -lt 100 ] || [ "$code" -gt 115 ]; then bass="$bass。核心现在没有收到外放的设置"; [ "$lv" = 0 ] || level=bad
        elif [ "$((code % 4))" != "$lv" ]; then level=bad; bass="$bass，但核心用的是“$(bass_name "$((code % 4))")”。在杜比 App 里重新选一次"
        elif [ "$lv" = 0 ]; then bass="$bass。只有杜比自带的那份，很轻，不容易听出来"
        elif [ "${low:--120}" -lt -60 ]; then bass="$bass，核心正在处理；刚才没什么低音"
        else bass="$bass，核心正在处理：刚才低音 $low dB，加上的谐波 $add dB，歌本身 $song dB"; fi
        item feature "$level" 虚拟低音 "$bass"
    fi

    k="$n：“$(style_name "$hs")”"
    if [ "$hs" = 0 ] && [ "$st" = 0 ]; then item feature off 耳机空间风格 "$k，和原厂一样"
    elif [ -n "$code" ] && [ "$out" = 1 ] && [ "$chn" -gt 2 ]; then item feature good 耳机空间风格 "$k。现在空间音频开着，声场由它渲染，这一项不起作用"
    elif [ "$(pref "$f" dolby_virtualizer)" = false ]; then item feature off 耳机空间风格 "$k。“虚拟环绕”关着，暂时用不上；想用就在杜比 App 的主页打开它"
    elif [ -z "$code" ]; then item feature good 耳机空间风格 "$k。$why"
    elif [ "$out" != 1 ]; then item feature good 耳机空间风格 "$k。现在是外放，接上耳机才起作用"
    elif [ "$st" = "$hs" ]; then item feature good 耳机空间风格 "$k，核心正在用"
    else item feature bad 耳机空间风格 "$k，但核心用的是“$(style_name "$st")”。在杜比 App 里重新选一次"; fi

    level=good
    [ "$sw$hw" != 00 ] || level=off
    width="$n：外放“$(width_name "$sw" 标准)”，耳机“$(width_name "$hw" 关闭)”"
    if [ "$sw$hw" = 00 ]; then :
    elif [ -z "$code" ]; then width="$width。$why"
    elif [ "$out" = 1 ]; then
        k=0; [ "$code" -lt 120 ] || k=$((code - 120))
        if [ "$chn" -gt 2 ]; then width="$width。现在空间音频开着，声场由它渲染，这一项不起作用"
        elif [ "$k" = "$hw" ]; then width="$width。现在接着耳机，核心正在用“$(width_name "$k" 关闭)”"
        else level=bad; width="$width，但核心给耳机用的是“$(width_name "$k" 关闭)”。在杜比 App 里重新选一次"; fi
    else
        k=0; [ "$code" -lt 100 ] || [ "$code" -gt 115 ] || k=$(((code - 100) / 4))
        [ "$real" = "$code" ] || k=x
        if [ "$sw" = x ] && [ "$k" = 0 ] && [ "$(pref "$f" dolby_spk_virtualizer)" = true ]; then
            item feature bad 声场扩展 "$width，但“虚拟环绕”也开着，横屏环绕让开了。在杜比 App 的主页关掉它"
            return
        fi
        if [ "$k" = "$sw" ]; then width="$width。现在是外放，核心正在用“$(width_name "$k" 标准)”"
        else level=bad; width="$width，但核心给外放用的是“$(width_name "$k" 标准)”。在杜比 App 里重新选一次"; fi
    fi
    item feature "$level" 声场扩展 "$width"
}

field_log() { # 日志里的那一节：各场景存的原始值，核心现在的回应，系统日志里还留着的几行
    local p v k live
    echo "当前场景 $(pref dolby_prefs dolby_profile)，杜比开关 $(pref dolby_prefs dolby_enable)"
    for p in 0 1 2 3 4 5 6; do
        v=
        for k in dolby_virtual_bass dolby_virtual_bass_level dolby_speaker_width dolby_headphone_width dolby_headphone_style dolby_speaker_crosstalk dolby_bass dolby_spk_virtualizer dolby_virtualizer; do
            live=$(pref "profile_$p" "$k"); [ -z "$live" ] || v="$v ${k#dolby_}=$live"
        done
        [ -z "$v" ] || echo "场景 $p $(scene_name "$p")：$v"
    done
    live=$(field_live)
    echo "核心现在：${live:-没有回应（没在放歌、声音没经过杜比，或者没设过这几项）}"
    "$BB" timeout 3 logcat -b main -d -v time -s DolbyField:I 2>/dev/null | grep DolbyField | tail -n 6
}

features() {
    local s i t h v
    if [ "$(conf FIX_AC3)" = 0 ]; then item feature off 'AC3 / E-AC3' '设置为不修'
    else player_item 'AC3 / E-AC3' "$(player -v 空间音频)" '系统播放器可以播放'; fi

    if [ "$(conf FIX_SPAT)" = 0 ]; then
        item feature off 空间音频 '设置为不配合'
    else
        case "$(getprop debug.mio.dolby.spat)" in
            0) s='现在没开' ;;
            1) s='耳机空间音频开着，没在处理' ;;
            2) s='耳机空间音频正在处理' ;;
            3) s='扬声器空间音频正在处理' ;;
            *) s= ;;
        esac
        if [ -z "$s" ]; then item feature bad 空间音频 '后台小程序没在运行，不知道开没开'
        else
            [ "$(spk_mode)" != speaker ] ||
                if [ "$(svc_state mio-dolby-spkwatch)" = running ]; then s="$s。外放的照你在杜比 App 里选的关着"
                else s="$s。你在杜比 App 里关了外放的，但外放保护没在运行，系统可能会自己打开：重启手机（临时 root 用软重启）"; fi
            player_item 空间音频 "$(player 空间音频)" "已配合，$s"
        fi
    fi

    sp=$(getprop ro.audio.stereo_spatialization_enabled)
    if [ "$(conf STEREO_SPAT)" = 0 ]; then
        if [ "$sp" = true ]; then item feature off 双声道头部追踪 '已关，重启后生效'
        elif [ -f "$M/stereospat/why" ]; then item feature off 双声道头部追踪 "没开。这台手机用不了：$(cat "$M/stereospat/why")"
        else item feature off 双声道头部追踪 '没开：普通歌曲不进空间音频。可在杜比 App 的“高级”里打开'; fi
    elif [ -f "$M/stereospat/why" ]; then item feature bad 双声道头部追踪 "开不了：$(cat "$M/stereospat/why")"
    elif ! grep -q '/libOplusSpatializerAidl\.so	' "$M/files.tsv"; then item feature off 双声道头部追踪 '已打开，重启后生效'
    elif [ "$(getprop ro.audio.stereo_spatialization_enabled)" != true ]; then item feature bad 双声道头部追踪 '本次开机没打开'
    elif [ "$(svc_state mio-dolby-spkwatch)" = running ]; then
        if enhance_on; then item feature good 双声道头部追踪 '已打开，只在耳机上；外放时自动让开，换到耳机时恢复'
        else item feature good 双声道头部追踪 '已打开，只在耳机上。音乐增强关着，QQ音乐这类系统全息音频名单里的应用，双声道歌曲会被它接走，不经过杜比'; fi
    else item feature bad 双声道头部追踪 "已打开，但外放保护没在运行，外放可能卡顿。$(tail -n 1 "$R/spkwatch.log" 2>/dev/null)"; fi

    if [ "$(conf AC4_MC)" = 0 ]; then item feature off AC4 '设置为一直双声道'
    elif [ "$(conf FIX_SPAT)" = 0 ]; then item feature off AC4 '一直双声道（FIX_SPAT=1 才会输出 7.1.4）'
    elif [ "$(getprop debug.mio.dolby.ac4mc)" = 12 ]; then
        if [ "$(getprop debug.mio.dolby.ac4ims)" = 1 ]; then i='也交给空间音频'; else i='原样双声道'; fi
        case "$(getprop debug.mio.dolby.ac4tune)" in
            1) t='调音 1（清澈均衡）' ;;
            2) t='调音 2（贴近杜比）' ;;
            3) t='调音 3（高响厚实）' ;;
            *) t='不调音' ;;
        esac
        item feature good AC4 "耳机空间音频开着时输出 7.1.4；没有对象的（IMS）$i，$t"
    else item feature bad AC4 '本次开机没打开多声道（模块没生效，或开机脚本还没跑）'; fi

    set -- $(/system/bin/sh "$M/hrir.sh" status 2>/dev/null)
    case "$3" in 1) h='SADIE II D1（KU100）' ;; 2) h='SADIE II D2（KEMAR）' ;; 3) h='FABIAN' ;; *) h='原厂' ;; esac
    if [ "$2" = "$3" ]; then item feature good 头部模型 "$h"
    else item feature bad 头部模型 "现在是$h，和设置（$2 档）不同。重启，或在杜比 App 里再选一次"; fi

    set -- $(/system/bin/sh "$M/spatstyle.sh" status 2>/dev/null)
    case "$3" in 1) h='清晰' ;; 2) h='宽阔' ;; 3) h='影院' ;; *) h='原厂' ;; esac
    if [ "$2" = "$3" ]; then item feature good 空间音频声场 "$h"
    else item feature bad 空间音频声场 "现在是$h，和设置（$2 档）不同。$(sed -n 's/^SPAT_STYLE [0-3] fail \(.*\)/开机时没换上：\1。/p' "$R/service.log" 2>/dev/null | tail -n 1)重启，或在杜比 App 里再选一次"; fi

    if [ "$(conf AUDIO_INFO)" = 0 ]; then item feature off 音频信息 '设置为不提供'
    elif [ "$(svc_state mio-dolby-info)" != running ]; then item feature bad 音频信息 "后台小程序没在运行。$(tail -n 1 "$R/audioinfo.log" 2>/dev/null)"
    elif [ -e "$R/info-full" ]; then item feature good 音频信息 '后台小程序在运行'
    else item feature off 音频信息 '等杜比确认稳定后开放（“音乐”页已可用）'; fi

    sound_item "$(cat "$FIELD.sound" 2>/dev/null)"
    field_items "$(cat "$FIELD" 2>/dev/null)"

    v=$(sed -n 's/^description=.*状态: //p' "$EN/module.prop" 2>/dev/null)
    if enhance_on; then item feature good 'ColorOS 音乐增强' "${v:-重启后显示状态}（在杜比 App 的“音乐”页设置）"
    else item feature off 'ColorOS 音乐增强' "${v:-已关闭}"; fi

    dsee_item
    eq_item
    app_item "$(app_frames)"

    echo "oplus$tab$(/system/bin/sh "$M/oplus-center.sh" status)"
}

# ---- 杜比 App 界面顺不顺：有没有编译成本机代码，系统统计的掉帧 ----
app_frames() { "$BB" timeout 5 dumpsys gfxinfo "$DOLBY_APP" 2>/dev/null; }   # App 没在运行就没有统计
app_item() { # app_frames 的结果
    local st f level=good
    st=$(app_dexopt)
    case "$st" in
        speed|everything) st='已编译成本机代码' ;;
        speed-profile) st='常用的部分已编译成本机代码' ;;
        '') st='没查到编译状态'; level=off ;;
        *) st="还没编译好（$st），界面可能不够顺；开机稳定两三分钟后会自动编译，再重启一次就能用上"; level=bad ;;
    esac
    if [ "$level" = good ] && [ "$(app_uses_compiled)" = no ]; then
        st="$st，但正在运行的 App 是编译之前启动的，还没用上，重启手机后生效"; level=bad
    fi
    f=$(printf '%s\n' "$1" | awk -F': *' '
        /^Total frames rendered/ && n == "" { n = $2 }
        /^Janky frames:/ && j == "" { j = $2 }
        END { if (n + 0 > 0) printf "打开以来画了 %d 帧，掉帧 %s", n, j }')
    item feature "$level" '杜比 App 界面' "$st。${f:-App 没在运行，没有掉帧统计}"
}
# 索尼 DSEE：转接库自己打的日志里，最近一次说的是什么
dsee_log() { "$BB" timeout 3 logcat -d -v time -s MioDsee 2>/dev/null | grep MioDsee | tail -n 12; }
dsee_item() {
    local lv last
    has_dsee || return 0
    lv=$(dsee_level)
    last=$(dsee_log | grep -E 'failed|set level' | grep -v 'state=1' | tail -n 1)
    if [ "$lv" = 0 ]; then echo "dsee${tab}off${tab}关着。补回有损音乐被切掉的高频，只管耳机；打开后声音晚约 75 毫秒，看视频、玩游戏会对不上画面"
    elif [ "$(getprop debug.mio.dsee)" != "$lv" ]; then echo "dsee${tab}bad${tab}已打开，但本次开机没生效，重启手机"
    elif printf '%s' "$last" | grep -qE 'failed|state=-1'; then echo "dsee${tab}bad${tab}开不起来，声音照常，只是没有补高频。原因：${last##*: }"
    else echo "dsee${tab}on${tab}已打开（$([ "$lv" = 2 ] && echo 高码率档 || echo 普通档)）。只处理耳机的 48 kHz 双声道声音，外放和空间音频不处理；看视频、玩游戏请关掉，声音会晚约 75 毫秒"; fi
}
# 均衡器、低音这些设置能不能写进杜比：要用系统的隐藏接口，只有系统应用能用；系统应用的身份来自模块加载的那份 APK
eq_item() {
    local flags v
    flags=$("$BB" timeout 5 dumpsys package "$DOLBY_APP" 2>/dev/null | sed -nE 's/^ *(pkgF|f)lags=\[(.*)\].*/\2/p' | head -n 1)
    case " $flags " in
        '  ') item feature off '杜比 App 控制杜比' '没查到 App，可能还没安装' ;;
        *' SYSTEM '*)
            if [ "$(pref dolby_prefs dolby_enable)" = true ] && [ "$(dap_state)" = off ]; then
                v=$(dms_data)
                case "$v" in
                    正常*)
                        if dms_log | grep -qE "$DMS_DEAD"; then v="原因：杜比服务读不出自己的数据库，写什么设置都会被拒绝。临时 root 软重启后，模块会自动重建；正常 root 请删掉 $DMS_DATA 再重启手机"
                        else v='在 App 主页把杜比关掉再打开试试'; fi ;;
                    *) v="原因：杜比服务$v，写什么设置都会被拒绝。重启手机（临时 root 用软重启），模块会补上" ;;
                esac
                item feature bad '杜比 App 控制杜比' "App 里开着杜比，但系统里的杜比音效没有启用，均衡器和音效都不起作用。$v"
            else item feature good '杜比 App 控制杜比' '正常，均衡器等设置能写进去'; fi ;;
        *) item feature bad '杜比 App 控制杜比' '系统没把 App 当成系统应用，均衡器等设置都写不进去：重启手机；还不行就重装模块' ;;
    esac
}
eq_log() { # 日志里的那一节：各场景存的均衡器，谁在控制杜比音效（Ctrl 是 yes 的那个）
    local p v
    echo "段数 $(pref dolby_prefs dolby_band_mode)"
    for p in 0 1 2 3 4 5 6; do
        v=$(pref "profile_$p" dolby_preset); [ -z "$v" ] || echo "场景 $p $(scene_name "$p")：$v"
    done
    "$BB" timeout 5 dumpsys media.audio_flinger 2>/dev/null | awk '
        /[Ee]ffect ID|Effect [0-9]+/ { if (show) print block; block = ""; show = 0 }
        length(block) < 1500 { block = block $0 "\n" }
        tolower($0) ~ /9d4921da|dolby|dap/ { show = 1 }
        END { if (show) print block }' | head -n 60
}
app_log() { # 日志里的那一节
    echo "编译状态：$(app_dexopt)"
    case "$(app_uses_compiled)" in
        yes) echo '正在运行的 App：用的是编译好的代码' ;;
        no) echo '正在运行的 App：是编译之前启动的，还没用上' ;;
        *) echo '正在运行的 App：没在运行，或看不出来' ;;
    esac
    cat "$R/app-compile.log" 2>/dev/null || echo '（没有单独编译过：安装时就编译好了，或还没装）'
    echo "发热等级（0 正常，数字越大系统压得越狠）：$("$BB" timeout 3 dumpsys thermalservice 2>/dev/null | sed -n 's/^Thermal Status: *//p' | head -n 1)"
    app_frames | awk '
        /^Total frames rendered/ { if (seen++) exit }
        /^(Total frames|Janky frames|[0-9]+th (gpu )?percentile|Number |Pipeline)/ { print; n++ }
        END { if (!n) print "（App 没在运行，没有掉帧统计。先打开 App 滑一会儿，再回来看）" }'
}

# 每个游戏一行：game 包名 状态
#   ok 已放行   excluded 在 NoMount 里被排除，看不到模块   missing 没安装   closed 还没放行
games() {
    local rules
    rules=$("$(nm_dir)/bin/nm" rule list 2>/dev/null)
    {
        awk '{ sub(/\r$/, "") } NF == 1 && $1 !~ /^#/ { print "G", $1 }' "$G" 2>/dev/null
        awk '{ print "P", $1, $2 }' /data/system/packages.list 2>/dev/null
        echo "$rules" | grep -q "^[^ ]* -> $GX_FILE\$" && echo A
        # 其他元模块：和模块的其他文件一起加载，所有应用都看得到
        is_nomount || { cmp -s "/${GX_SRC#system/}" "$GX_FILE" && echo A; }
        echo "$rules" | sed -n "s|^.* -> $GX_FILE \[UID: \([0-9][0-9]*\)\]\$|R \1|p"
        is_nomount && "$NM_DIR/bin/nm" uid list 2>/dev/null | grep -oE '[0-9]+' | sed 's/^/X /'
    } | awk '
        $1 == "G" && !seen[$2]++ { list[++n] = $2 }
        $1 == "P" { uid[$2] = $3 }
        $1 == "R" { rule[$2] = 1 }
        $1 == "A" { all = 1 }
        $1 == "X" { excluded[$2] = 1 }
        END {
            for (i = 1; i <= n; i++) {
                u = uid[list[i]]
                if (u == "") s = "missing"; else if (u in excluded) s = "excluded"; else if (all || u in rule) s = "ok"; else s = "closed"
                printf "game\t%s\t%s\n", list[i], s
            }
        }'
}

game_state() {
    local last scope
    set -- $(/system/bin/sh "$M/atmosgame.sh" status 2>/dev/null)
    last=
    [ "$2" = "$3" ] || last=$(grep ATMOS_GAME "$R/post-fs-data.log" 2>/dev/null | tail -n 1)
    if nm_scoped; then scope=list; else scope=all; fi   # list 只对名单放行，all 所有应用
    echo "gamemode$tab$2$tab$3$tab$last$tab$scope"
    echo "check$tab$(/system/bin/sh "$M/atmoscheck.sh" status 2>/dev/null)$tab$(sed -n 's/^时间 //p' "$R/atmoscheck.log" 2>/dev/null)"
    games
    # 带杜比全景声插件的游戏，添加时排在最前面
    dolby_games | sed "s/^/dolby$tab/"
}

state() { # fast：只要一眼能看到的，不做费时的逐项检查；页面先显示它，再等完整的
    local problem last
    echo "version$tab$(sed -n 's/^version=//p' "$M/module.prop")"
    if [ -n "$P" ] && [ -e "$P/blocked" ]; then echo "blocked$tab$(cat "$P/blocked")"; fi
    problem=$(mount_problem)
    if [ -n "$problem" ]; then item run bad 元模块 "$(meta_name)：$problem"
    elif nm_scoped; then item run good 元模块 "$(meta_name) 正常，模块文件只给系统进程看"
    elif is_nomount; then item run good 元模块 "$(meta_name) 正常。更新到 2.4.0 后，模块文件可以只给系统进程看"
    else
        last=$(grep '^FILL ' "$R/fill.log" 2>/dev/null | tail -n 1)
        case "$last" in 'FILL 元'*) last="；${last#FILL }" ;; *) last= ;; esac
        item run good 元模块 "$(meta_name) 正常$last"
    fi
    if is_active; then
        # service.sh 开机时重写这份日志；还没有结论就是还在观察
        last=$(grep -E '^(STABLE|UNSTABLE|LATE OK)' "$R/service.log" 2>/dev/null | tail -n 1)
        case "$last" in STABLE|LATE*) phase=stable; last= ;; UNSTABLE*) phase=unstable ;; *) phase=checking ;; esac
        echo "active$tab$phase$tab${last#*STABLE}"
        [ "$1" != fast ] || return 0
        # 等核心回应要 1 秒左右，和校验文件同时进行
        FIELD="$R/field.$$"
        field_live > "$FIELD" &
        sound_now > "$FIELD.sound" &
        services
        files
        vintf
        wait
        features
        rm -f "$FIELD" "$FIELD.sound"
    else
        # 没生效时系统是原样，逐项检查没有意义
        last=$(cat "$P/skip" 2>/dev/null)
        echo "active${tab}no$tab${last:-没有运行早期检查}"
    fi
    game_state
}

# 音效服务自己的情况：数据库、进程、它自己打的日志。设置写不进去时，原因都在这里
dms_info() {
    local pid
    echo "数据：$(dms_data)"
    ls -lZ "$DMS_DATA" 2>/dev/null | sed '/^total/d' | head -n 6
    pid=$(main_of "$DMS_BIN" | head -n 1)
    [ -n "$pid" ] || { echo '进程：没在运行'; return; }
    echo "进程：$pid，用户 $(awk '/^Uid:/ { print $2 }' "/proc/$pid/status" 2>/dev/null)，$(tr -d '\0' < "/proc/$pid/attr/current" 2>/dev/null)"
    dms_log | tail -n 20 | cut -c1-220
}
log() { echo; echo "—— $1"; if [ -s "$2" ]; then cat "$2"; else echo '（无记录）'; fi; }
logs() {
    log 早期检查 "$P/early.log"
    log 启动前检查 "$P/gate.log"
    log 文件加载 "$R/post-fs-data.log"
    [ ! -s "$R/fill.log" ] || log 补上元模块漏掉的文件 "$R/fill.log"
    log '音乐增强的开机准备（开机后的秒数，正常不到 1 秒）' "$R/post-mount.log"
    if enhance_on; then
        echo; echo '—— 音乐增强的日志'
        echo "NoMount 版本 $(sed -n 's/^version=//p' "$NM_DIR/module.prop" 2>/dev/null)，驱动 $("$BB" timeout 3 "$NM_DIR/bin/nm" version 2>&1 | head -n 1)，规则 $("$BB" timeout 3 "$NM_DIR/bin/nm" rule list 2>/dev/null | wc -l) 条，直通状态 $(sed 's/^[^|]*|//' "$EN/.policy_state/direct" 2>/dev/null)"
        tail -n 45 "$EN/enhance.log" 2>/dev/null | cut -c1-600 | grep . || echo '（无记录）'
    fi
    log 稳定检查 "$R/service.log"
    echo; echo '—— 杜比音效服务'; dms_info
    log 音乐增强重新应用 "$R/reapply.log"
    [ ! -s "$R/tmproot.log" ] || log '临时 root 补应用' "$R/tmproot.log"
    if is_late; then
        echo; echo '—— 临时 root 的杜比服务'
        for s in hidl dms codec; do echo "$s：$(tail -n 3 "$R/svc.mio-dolby-$s.log" 2>/dev/null | tr '\n' ' ')"; done
        if [ -n "$(command -v lshal)" ]; then timeout 8 lshal list -it 2>/dev/null | grep -i dolby || echo 'lshal：没有杜比的服务'; else echo '没有 lshal'; fi
        timeout 5 service list 2>/dev/null | grep -iE 'dolby|IComponentStore'
        "$BB" timeout 5 logcat -d -v time -t 4000 2>/dev/null | grep -iE 'DolbyEffectService|DolbySceneFix|DolbyGlass|dolby service|DlbDap|AHAL_Dolby|IDms|hwservicemanager.*dolby|VINTF.*dolby' | tail -n 30
    fi
    log 系统播放器 "$R/player.log"
    log 空间音频 "$R/spat.log"
    log 外放保护 "$R/spkwatch.log"
    log 游戏杜比自检 "$R/atmoscheck.log"
    log 音频信息 "$R/audioinfo.log"
    echo; echo '—— 正在放的声音'; sound_log
    echo; echo '—— 虚拟低音和声场扩展'; field_log
    log '杜比 App 安装' "$R/app-install.log"
    if has_dsee; then echo; echo "—— 索尼 DSEE（设置 $(dsee_level)，属性 $(getprop debug.mio.dsee)）"; dsee_log | grep . || echo '（无记录）'; fi
    echo; echo '—— 均衡器'; eq_log
    echo; echo '—— 杜比 App 界面'; app_log
    echo; echo '—— 出错存档'; echo "存放在 $LOGS"
    if [ "$(conf SAVE_LOG)" = 0 ]; then echo '设置为不存'; else tail -n 10 "$LOGS/errors.log" 2>/dev/null || echo '（无记录）'; fi
    echo; echo '—— 近期相关错误'
    "$BB" timeout 5 logcat -b all -d -t 1500 2>/dev/null |
        grep -iE 'mio-dolby|dolbycodecservice|vendor\.dolby|swdap|avc: .*denied.*(dms|dolby|mediacodec)' | tail -n 25 | grep . || echo '（无记录）'
}

# 已经刷了新版、还没重启：设置是刷入时抄过去的，改的时候新版那份也要跟着改
NEXT="/data/adb/modules_update/$ID"

set_conf() { # 设置 值：只改 config.conf 里这一行，没有就补上
    local f
    for f in "$M/config.conf" "$NEXT/config.conf"; do
        [ -f "$f" ] || continue
        if grep -q "^$1=" "$f"; then sed "s/^$1=.*/$1=$2/" "$f"; else cat "$f"; echo "$1=$2"; fi > "$f.tmp" &&
            chmod 0644 "$f.tmp" && mv -f "$f.tmp" "$f" || { rm -f "$f.tmp"; return 1; }
    done
    [ "$(conf "$1")" = "$2" ]
}
set_oplus() {
    local action value message mark=.runtime/audioeffectcenter-disabled-by-module
    case "$1" in
        on) action=enable value=0 ;;
        off) action=disable value=1 ;;
        *) die '用法：webui.sh oplus on|off' ;;
    esac
    message=$(/system/bin/sh "$M/oplus-center.sh" "$action") || die "$message"
    # “由本模块停用”的记号也一样，卸载时靠它恢复
    if [ -d "$NEXT/.runtime" ]; then
        if [ -e "$M/$mark" ]; then cp "$M/$mark" "$NEXT/$mark"; else rm -f "$NEXT/$mark"; fi
    fi
    set_conf FREEZE_OPLUS "$value" || die '已经切换，但没能写进 config.conf，重启后会变回去'
}

set_dsee() {
    local lv
    has_dsee || die '这个包不带 DSEE'
    case "$1" in on|1) lv=1 ;; 2) lv=2 ;; off|0) lv=0 ;; *) die '用法：webui.sh dsee on|off|1|2' ;; esac
    set_conf DSEE "$lv" || [ "$(dsee_level)" = "$lv" ] || die '没能写进 config.conf'
    dsee_apply >/dev/null || die '已保存，但没能马上生效，重启后生效'
}

save_games() { # 从标准输入读新名单
    cat > "$G.tmp" && chmod 0644 "$G.tmp" && mv -f "$G.tmp" "$G" || { rm -f "$G.tmp"; die '名单没有写进去'; }
    [ ! -f "$NEXT/games.list" ] || cp "$G" "$NEXT/games.list"
}
edit_games() {
    if [ "$1" != sync ]; then
        # 与 atmosgame.sh 认的包名一致
        echo "$2" | grep -qxE '[A-Za-z][A-Za-z0-9_]*(\.[A-Za-z][A-Za-z0-9_]*)+' || die '包名不对'
        [ -e "$G" ] || : > "$G"
    fi
    case "$1" in
        # 先去掉同名的再加，重复添加也只有一行；awk 会给没有换行的末行补上换行
        add) { awk -v p="$2" '{ l = $0; sub(/\r$/, "", l); gsub(/^[ \t]+|[ \t]+$/, "", l) } l != p' "$G"; echo "$2"; } | save_games ;;
        remove) awk -v p="$2" '{ l = $0; sub(/\r$/, "", l); gsub(/^[ \t]+|[ \t]+$/, "", l) } l != p' "$G" | save_games ;;
        sync) ;;
        *) die '用法：webui.sh games add|remove|sync [包名]' ;;
    esac || exit 1
    /system/bin/sh "$M/atmosgame.sh" games || die '名单已保存，但没能马上放行，重启后再看'
}

case "$1" in
    state) state "$2" ;;
    logs) logs ;;
    games) if [ "$2" = state ]; then game_state; else edit_games "$2" "$3"; fi ;;
    oplus) set_oplus "$2" ;;
    dsee) set_dsee "$2" ;;
    check) /system/bin/sh "$M/atmoscheck.sh" ;;
    unblock)
        [ -n "$P" ] || die '找不到早期目录，请重新安装模块'
        rm -f "$P/blocked" "$P/boot_try" "$P/rebooted" && sync || die '没有解除成功'
        ;;
    *) die '用法：webui.sh state|logs|games|oplus|dsee|check|unblock' ;;
esac
