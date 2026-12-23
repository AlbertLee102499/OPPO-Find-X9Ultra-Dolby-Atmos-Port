/*
 * 放在杜比音效核心 libswdap.so 代码段末尾空白处的两小段代码（说明见 patch_libs.py 的“补丁 3”）。
 *
 * 一、给“处理一段声音”加锁（DlbEffect::effectProcess）。
 *
 * 处理实例是杜比管理服务的参数回调（HwBinder 线程，DapEffectContext::updateDapParams）建的：vbon 从 1 变成 2 时，
 * EffectDap::setParam 就释放旧实例、重新建一遍。改参数、改配置的几个函数都拿着对象里的锁（EffectContext + 8），
 * 只有处理声音这条路没拿。正好建到一半时来处理：要么用到还没分配 / 已经释放的内存；要么输出声道还没设好，
 * 处理返回错误，外层（EffectDap::process）据此不再处理，杜比就一直没效果，直到关掉再打开。
 * 这里让它也先拿同一把锁，处理完再放。
 *
 * 代价：回调改一遍参数约 2 万条指令，建实例约 150 万条（1 毫秒上下，只有第一次）；杜比解码器开始 / 停止时，
 * 回调会拿着锁向管理服务要一次参数（setContentProcEnabled -> getStoredParams，一次跨进程调用），处理线程最多等这么久。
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
