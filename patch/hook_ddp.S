// 给 libcodec2_soft_ddpdec_dolby.so（AC3 / E-AC3 解码器）加一小段。
// 有些播放器（Apple Music、TIDAL 等）创建解码器时总说“最多能收 99 个声道”，解码器就给 12 声道，
// 不管这时有没有空间音频来接。没人接的 12 声道会被系统放到主输出上直接混成 2 声道，
// 杜比音效不在那条输出上，于是既没有解码器的环绕，也没有杜比音效。
// 这里在解码器记下这个数之前看 spat.sh 的标记：
//   0（没开）、3（扬声器在处理）：当作播放器没提要求（-1），解码器按当前设备自己做环绕，输出 2 声道；
//   1、2（耳机空间音频开着）、标记没设（FIX_SPAT=0 等）：原样，不改。
// 替换的是 blr x8（x0 解码器设置，w1 最多声道数，x8 setMaxOutChannelCount）。
// 设 2 声道以下或没设的不看标记。两处调用后都不再用 x0-x18。
    .text
    .globl hook_ddp_max
hook_ddp_max:
    cmp w1, #2
    b.le 2f
    stp x29, x30, [sp, #-0x90]!
    mov x29, sp
    stp x0, x8, [sp, #0x10]
    str w1, [sp, #0x20]
    strb wzr, [sp, #0x30]
    adr x0, name
    add x1, sp, #0x30
    bl sys_prop_get
    ldrb w9, [sp, #0x30]
    cmp w0, #1
    ldp x0, x8, [sp, #0x10]
    ldr w1, [sp, #0x20]
    ldp x29, x30, [sp], #0x90
    b.ne 2f
    cmp w9, #'0'
    b.eq 1f
    cmp w9, #'3'
    b.ne 2f
1:  mov w1, #-1
2:  stp x29, x30, [sp, #-0x10]!
    mov x29, sp
    blr x8
    ldp x29, x30, [sp], #0x10
    ret
name:
    .asciz "debug.mio.dolby.spat"
    .balign 4
