/*
 * 放在杜比音效核心 libswdap.so 代码段末尾空白处的两小段代码（说明见 patch_libs.py 的“补丁 3”）。
 *
 * 一、给“处理一段声音”加锁（DlbEffect::effectProcess）。
 *
 * 杜比管理服务的参数回调（HwBinder 线程，DapEffectContext::updateDapParams）会改同一个音效对象：
 * 音效刚建好后的第一次回调里 vbon 从 1 变成 2，EffectDap::setParam 就把整个处理实例释放、重新建一遍。
 * 改参数、改配置的几个函数都拿着对象里的锁（EffectContext + 8），只有处理声音这条路没拿，
 * 正好在处理时来回调，就会接着用已经释放的内存。这里让它也先拿同一把锁，处理完再放。
 *
 * 从 effectProcess 里“检查完三个指针”之后跳进来（地址见 swdap.ld）：
 * 栈帧已建好（x29/x30、x21、x20/x19 都存过），x21 = 音效句柄，x20 = 输入，x19 = 输出。
 * 这把锁不会重入：处理路径里没有任何地方再拿它。
 */
    .text
    .globl hook_process
    .type hook_process, %function
hook_process:
    ldr     x21, [x21, #8]          // EffectContext*（原来的 ldr x0, [x21, #8]）
    add     x0, x21, #8
    bl      lock
    ldr     x8, [x21]
    mov     x0, x21
    mov     x1, x20
    mov     x2, x19
    ldr     x8, [x8, #0x40]         // 虚表里的 process(in, out)，和原来一样
    blr     x8
    mov     w19, w0
    add     x0, x21, #8
    bl      unlock
    mov     w0, w19
    ldr     x21, [sp, #0x10]        // 以下和原函数的收尾一样
    ldp     x20, x19, [sp, #0x20]
    ldp     x29, x30, [sp], #0x30
    autiasp
    ret

/*
 * 二、处理实例还没建好时，Dap2Process::configure 不去设置它。
 *
 * AIDL 外壳不发 EFFECT_CMD_INIT，实例要等杜比管理服务第一次参数回调才建好；而外壳创建音效时就会发配置。
 * 双声道配置和默认值相同，不会碰实例；多声道（7.1.4 播放中新建音效）就会空指针。
 * 实例建好时（Dap2Process::init）会按当前声道重新设一遍，这里跳过不丢东西。
 * configure 里原来的两句 bl 改成调这里：x0 = Dap2Process 对象，实例指针在 +0x30。
 */
    .globl guard_mave
    .type guard_mave, %function
guard_mave:
    ldr     x16, [x0, #0x30]
    cbz     x16, 1f
    b       set_mave
    .globl guard_mode
    .type guard_mode, %function
guard_mode:
    ldr     x16, [x0, #0x30]
    cbz     x16, 1f
    b       update_output_mode
1:  ret
