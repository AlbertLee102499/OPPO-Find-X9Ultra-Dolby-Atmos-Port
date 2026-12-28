# 从系统的音频状态里认出正在放的每一路声音走了哪条路。webui.sh 的诊断用。
# 依次读三样：packages.list（包名 UID …）、dumpsys media.audio_policy、dumpsys media.audio_flinger，前面各放一行 @pkg、@policy、@flinger。
# 每路声音一行，各栏用制表符隔开：
#   sound 应用 用途 声道数 采样率 输出名 输出类型 输出采样率 杜比 空间音频效果 进空间音频 全息音频 场景 静音
# 输出类型：0 混音 1 直通 4 硬件解码 7 空间音频。杜比、空间音频效果：on 开着 held 被系统停着 off 关着 no 不在这个输出上。
# 进空间音频、全息音频：1 是 0 不是 ? 系统没写。
/^@/ { mode = $0; next }
mode == "@pkg" { if (!($2 in pkg)) pkg[$2] = $1; next }
mode == "@policy" {
    if (/I\/O handle: [0-9]+; IOProfile name:/) {
        id = $0; sub(/.*I\/O handle: /, "", id); sub(/;.*/, "", id)
        n = $0; sub(/.*IOProfile name:/, "", n); sub(/;.*/, "", n)
        name[id + 0] = n
    }
    next
}
# 关掉的输出也还列着，前面多一个“- ”
/^[^ \t].*thread 0x[0-9a-f]+, name / || /^- .*thread 0x/ {
    flush()
    live = $0 ~ /^Output thread /
    if (live) {
        out = $0; sub(/.*name AudioOut_/, "", out); sub(/,.*/, "", out); out = hex(out)
        type = $0; sub(/.*, type /, "", type); type += 0
    }
    next
}
!live { next }
state { split($0, w, " "); on = w[5] == "y" ? (w[6] == "y" ? "held" : "on") : "off"; state = 0; next }
/^ *Sample rate: / { rate = $3; next }
/Session State Registered Internal Enabled Suspended/ { state = 1; next }
/^[ \t]*- name: DAP[ \t]*$/ { dap = on; next }
/^[ \t]*- name: .*Spatializer Effect/ { spat = on; next }
/^ *Local log/ { log_ = 1; next }
!log_ && / yes +[0-9]+\/ *[0-9]+ / {
    line = $0; sub(/\//, "/ ", line); k = split(line, f, " ")
    for (y = 1; y <= 4 && f[y] != "yes"; y++);
    if (y > 4) next
    # y 后面：进程/ UID 会话 端口 状态 标志 格式 声道 采样率 流类型 用途 内容 总音量
    t = "?"; m = "?"; s = "?"
    if (f[k - 5] ~ /^([a-z]|new|unavail)$/ && f[k - 4] ~ /^[01]$/) { t = f[k - 4]; m = f[k - 3]; s = f[k - 2] }
    u = f[y + 2] % 100000
    got[++count] = (u in pkg ? pkg[u] : "UID " f[y + 2]) "\t" f[y + 11] "\t" bits(f[y + 8]) "\t" f[y + 9] + 0
    tail[count] = t "\t" m "\t" s "\t" (f[y + 13] == "-inf" ? 1 : 0)
}
END { flush() }

function flush(    i, n) {
    n = name[out + 0]; if (n == "") n = "?"
    if (live) for (i = 1; i <= count; i++) printf "sound\t%s\t%s\t%d\t%d\t%s\t%s\t%s\n", got[i], n, type, rate, dap, spat, tail[i]
    count = 0; dap = "no"; spat = "no"; on = "on"; log_ = 0; state = 0; rate = 0
}
function digit(c) { return index("0123456789abcdef", tolower(c)) - 1 }
function hex(h,    i, v) { v = 0; for (i = 1; i <= length(h); i++) v = v * 16 + digit(substr(h, i, 1)); return v }
# 声道掩码里有几个 1；最高位是位置标记（按序号编的声道）时不算它
function bits(h,    i, d, v) {
    v = 0
    for (i = length(h) == 8 ? 2 : 1; i <= length(h); i++) for (d = digit(substr(h, i, 1)); d > 0; d = int(d / 2)) v += d % 2
    return v
}
