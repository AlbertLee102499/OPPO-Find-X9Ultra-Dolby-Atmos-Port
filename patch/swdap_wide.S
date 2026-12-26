/*
 * 声场扩展和虚拟低音强度在杜比音效核心 libswdap.so 里的三个入口（说明见 patch_libs.py 的“补丁 4”，编码见 swdap_field.c）。
 * 前两段占用两个只打调试日志的函数。处理实例（Dap2Process）加长了一段放状态，另用 0x12c 处没人用的 4 字节放档位（构造时一起清零）。
 */
CODE  = 0x12c       // 档位，0 表示没设过
LP    = 0x2f8       // float 中间声道的低频；后面 4 字节是现在压低多少（逐渐靠近目标，不会咔哒响）

/* 一、Dap2Process::setParam 检查完参数之后跳进来：x19 = this，w20 = 标签，x22 = 值，w21 = 个数。
 *     后面的代码只用 x19～x22、x25，其他寄存器可以随便用 */
    .section .text.param, "ax"
    .globl hook_param
hook_param:
    mov     x0, x19
    mov     w1, w20
    mov     x2, x22
    bl      field_param
    cbz     x0, 1f
    mov     x22, x0
    mov     w8, #0x616c             // 被占掉的那条
    b       resume
1:  mov     w21, wzr                // 处理完了，返回 0
    b       done

/* 二、处理完一段声音之后（原来的 dumpMIMetadata）：x0 = this，x20 = 输出。只处理双声道 float */
    .section .text.wide, "ax"
    .globl hook_wide
hook_wide:
    bti     c
    ldr     w9, [x0, #CODE]
    cbz     w9, 9f
    ldr     w10, [x20, #8]          // 声道数
    ldr     w11, [x20, #0x18]       // 格式，7 = float
    ldr     w12, [x20, #0x10]       // 同一声道相邻两个采样隔几个
    ldr     w13, [x20, #0x28]       // 帧数
    cmp     w10, #2
    ccmp    w11, #7, #0, eq
    b.ne    9f
    cbz     w13, 9f
    sub     w10, w9, #100           // 目标：扬声器和耳机的宽度用同一张表
    lsr     w10, w10, #2
    subs    w9, w9, #120
    csel    w9, w10, w9, lt
    fmov    s2, wzr
    cbz     w9, 1f
    mov     w10, #0x999a            // 0.05 × (宽度 * 3 + 1)：0.2、0.35、0.5
    movk    w10, #0x3e19, lsl #16   // 0.15
    fmov    s2, w10
    cmp     w9, #3
    mov     w10, #3
    csel    w9, w9, w10, lo
    ucvtf   s3, w9
    fmul    s2, s2, s3
    mov     w10, #0xcccd
    movk    w10, #0x3d4c, lsl #16   // 0.05
    fmov    s3, w10
    fadd    s2, s2, s3
1:  add     x14, x0, #LP
    ldp     s0, s1, [x14]          // s0 低频，s1 现在压低多少
    fsub    s3, s2, s1
    fabs    s3, s3
    mov     w10, #0x37270000        // 约 1e-5
    fmov    s4, w10
    fcmp    s3, s4
    b.gt    2f
    fmov    s1, s2
    fcmp    s2, #0.0
    b.eq    8f                      // 关着，而且已经退回原样
2:  ldr     w10, [x0, #0x38]        // 采样率
    ucvtf   s5, w10
    mov     w10, #0x1462            // 1256.6 = 2π × 200 Hz
    movk    w10, #0x449d, lsl #16
    fmov    s6, w10
    fdiv    s5, s6, s5
    fmov    s7, #0.5
    fmov    s16, #0.125
    fmul    s16, s16, s5            // 约 6 毫秒走完大半
    ldr     x11, [x20, #0x20]
    ldp     x9, x11, [x11]
    lsl     x12, x12, #2
3:  ldr     s3, [x9]
    ldr     s4, [x11]
    fadd    s6, s3, s4
    fmul    s6, s6, s7
    fsub    s17, s6, s0
    fmadd   s0, s17, s5, s0
    fsub    s17, s2, s1
    fmadd   s1, s17, s16, s1
    fsub    s6, s6, s0
    fmul    s6, s6, s1
    fsub    s3, s3, s6
    fsub    s4, s4, s6
    str     s3, [x9]
    str     s4, [x11]
    add     x9, x9, x12
    add     x11, x11, x12
    subs    w13, w13, #1
    b.ne    3b
8:  stp     s0, s1, [x14]
9:  ret

/* 三、Dap2Process::process 里原来的 bl dap_cpdp_prepare 改到这里：x19 = this，x21 = 输入。先加低音谐波，再照原来的参数去 prepare */
    .section .text.pre, "ax"
    .globl hook_pre
hook_pre:
    stp     x29, x30, [sp, #-0x50]!
    mov     x29, sp
    stp     x0, x1, [sp, #0x10]
    stp     x2, x3, [sp, #0x20]
    stp     x4, x5, [sp, #0x30]
    stp     x6, x7, [sp, #0x40]
    mov     x0, x19
    add     x1, x21, #8
    bl      bass_pre
    ldp     x0, x1, [sp, #0x10]
    ldp     x2, x3, [sp, #0x20]
    ldp     x4, x5, [sp, #0x30]
    ldp     x6, x7, [sp, #0x40]
    ldp     x29, x30, [sp], #0x50
    b       prepare
