/*
 * 声场扩展和虚拟低音强度，放在杜比音效核心 libswdap.so 里两段只打调试日志的函数上（说明见 patch_libs.py 的“补丁 4”）。
 *
 * App 能写的参数里没有扬声器夹角和虚拟低音增益。借用 113 号参数（核心里叫 vssd，耳机环绕的“声源距离”）带过来：
 * 它按输出分别存，服务收 4～160；原来的值不超过 64，而且用我们这份调音文件时改了没有任何变化。
 *   不超过 99      原来的意思
 *   100 + 宽度*4 + 低音   扬声器：宽度 0～3 对应前方扬声器夹角 原值 / 14 / 10 / 7 度（夹角越小，越往外推）；
 *                          低音 0～2 对应虚拟低音总增益 原值 / +6 / +15 dB（原值 -10.7 dB，0 dB 的上限另外去掉了）；
 *                          同时和耳机一样压低中间声道，所以不开虚拟环绕也有效
 *   120 + 宽度     耳机：只把中间声道压低 0 / 20% / 35% / 50%，200 Hz 以下不动
 *
 * 处理实例（Dap2Process）加长 24 字节放状态，另用 0x12c 处没人用的 4 字节放档位（构造时一起清零）。
 */
CODE  = 0x12c       // 档位，0 表示没设过
LP    = 0x2f8       // float 中间声道的低频
DIP   = 0x2fc       // float 中间声道现在压低多少（逐渐靠近目标，不会咔哒响）
ANGLE = 0x300       // 调音文件里的夹角
GAIN  = 0x304       // 调音文件里的虚拟低音总增益
TMP   = 0x308       // 换掉的值
GAIN1 = 96          // “加强”“最强”的虚拟低音总增益，1/16 dB
GAIN2 = 240

/* 一、Dap2Process::setParam 检查完参数之后跳进来：x19 = this，w20 = 标签，x22 = 值，w21 = 个数 */
    .section .text.param, "ax"
    .globl hook_param
hook_param:
    ldr     w12, [x19, #CODE]
    ldr     w9, [x22]
    sub     w13, w12, #100
    mov     w8, #0x6664             // "dfsa"
    movk    w8, #0x6173, lsl #16
    cmp     w20, w8
    b.eq    angle
    mov     w8, #0x6276             // "vbog"
    movk    w8, #0x676f, lsl #16
    cmp     w20, w8
    b.eq    gain
    mov     w8, #0x7376             // "vssd"
    movk    w8, #0x6473, lsl #16
    cmp     w20, w8
    b.ne    back
    cmp     w9, #100
    b.ge    1f
    cbz     w12, back               // 没用过新档位，照原来的走
    mov     w9, #100
1:  cbnz    w12, 2f
    str     xzr, [x19, #LP]
2:  str     w9, [x19, #CODE]
    sub     w13, w9, #100
    ldr     w9, [x19, #ANGLE]
    bl      pick_angle
    ldr     x0, [x19, #0x30]
    mov     w1, w9
    bl      set_angle
    ldr     w13, [x19, #CODE]
    sub     w13, w13, #100
    ldr     w9, [x19, #GAIN]
    bl      pick_gain
    ldr     x0, [x19, #0x30]
    mov     w1, w9
    bl      set_gain
    mov     w21, wzr
    b       done                    // 返回 0
angle:
    str     w9, [x19, #ANGLE]
    bl      pick_angle
    b       3f
gain:
    str     w9, [x19, #GAIN]
    bl      pick_gain
3:  str     w9, [x19, #TMP]
    add     x22, x19, #TMP
back:
    mov     w8, #0x616c             // 被占掉的那条
    b       resume

/* w13 = 档位 - 100，w9 = 原值 -> w9。不是扬声器的档位就不变 */
pick_angle:
    cmp     w13, #15
    b.hi    4f
    lsr     w10, w13, #2
    cbz     w10, 4f
    mov     w11, #0x0e00            // 0, 14, 10, 7
    movk    w11, #0x070a, lsl #16
    lsl     w10, w10, #3
    lsr     w9, w11, w10
    and     w9, w9, #0xff
4:  ret
pick_gain:
    cmp     w13, #15
    b.hi    4b
    ands    w10, w13, #3
    b.eq    4b
    cmp     w10, #1
    mov     w9, #GAIN1
    mov     w11, #GAIN2
    csel    w9, w9, w11, eq
    ret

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
