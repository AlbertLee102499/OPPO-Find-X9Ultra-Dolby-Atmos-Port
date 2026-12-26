# 在电脑上给两个库打补丁，不碰手机。用法：python patch_libs.py
# 1) libswdapaidl.so：换设备时把设备转告杜比音效核心（见 hook.c）
# 2) libdmshal_dolby.so：解码器问“现在用什么设备”时，答案改从杜比音效用的管理服务（HIDL）取；
#    手机自带的空间音频在处理双声道声音时，让解码器不再加环绕（见 hook_dms.c）
#    test5 试过让解码器整个改连 HIDL 服务：它给不出 AC4 启动要的 16 字节，AC4 会静音，不要再那样做
# 3) libswdap.so：杜比音效核心自带的内存错误，会让音频服务崩溃（见下面“补丁 3”；build.py 调用）
import hashlib, os, struct, sys, zipfile

HERE = os.path.dirname(os.path.abspath(__file__))
SRC = os.path.join(HERE, '..', '一加13官方c17103杜比全景+解码器_KSU_1.zip')
OUT = os.path.join(HERE, 'out')
AIDL = 'system/vendor/lib64/soundfx/libswdapaidl.so'
DMSHAL = 'system/system_ext/lib64/dolbyaidl/libdmshal_dolby.so'
AIDL_SHA = 'd2c8a42ba788ab8dbda50ca2ae2dbe34c86a9f2822090c460be4ec9a2bd6760b'
DMSHAL_SHA = '9eabbcd4283147ebf4b7658ac2df9a1cce54de88fda730d6936e1fcf22ff28bd'
HOOK_SHA = '09efd371806be4379e4c779ae31123db04553df53bcad3542cadb1263310d883'
HOOK_DMS_SHA = '36f70796709557ee881254a177a4dc21df8e16004733d397cad665ce740433f9'
sha = lambda b: hashlib.sha256(b).hexdigest()

# ---------- ELF 小工具 ----------
def phdrs(b):
    phoff, = struct.unpack_from('<Q', b, 0x20)
    phentsize, phnum = struct.unpack_from('<HH', b, 0x36)
    out = []
    for i in range(phnum):
        o = phoff + i * phentsize
        p_type, p_flags, p_off, p_va, p_pa, p_fsz, p_msz, p_al = struct.unpack_from('<IIQQQQQQ', b, o)
        out.append(dict(at=o, type=p_type, flags=p_flags, off=p_off, va=p_va, fsz=p_fsz, msz=p_msz, al=p_al))
    return out

def set_seg_size(b, ph, size):
    struct.pack_into('<QQ', b, ph['at'] + 0x20, size, size)

def dynamic(b):
    d = [p for p in phdrs(b) if p['type'] == 2][0]
    ent = []
    for o in range(d['off'], d['off'] + d['fsz'], 16):
        tag, val = struct.unpack_from('<qQ', b, o)
        ent.append((o, tag, val))
        if tag == 0: break
    return ent

def sections(b):
    shoff, = struct.unpack_from('<Q', b, 0x28)
    shentsize, shnum, shstrndx = struct.unpack_from('<HHH', b, 0x3a)
    sh = []
    for i in range(shnum):
        o = shoff + i * shentsize
        name, typ, flags, addr, off, size = struct.unpack_from('<IIQQQQ', b, o)
        sh.append(dict(at=o, name=name, type=typ, addr=addr, off=off, size=size))
    strtab = sh[shstrndx]
    for s in sh:
        e = b.index(b'\0', strtab['off'] + s['name'])
        s['n'] = b[strtab['off'] + s['name']:e].decode()
    return sh

def va2off(b, va):
    for p in phdrs(b):
        if p['type'] == 1 and p['va'] <= va < p['va'] + p['fsz']:
            return va - p['va'] + p['off']
    raise ValueError(hex(va))

# ---------- Android 压缩重定位表（APS2） ----------
def sleb_dec(b, pos):
    r = sh = 0
    while True:
        c = b[pos]; pos += 1
        r |= (c & 0x7f) << sh; sh += 7
        if not c & 0x80:
            if c & 0x40: r -= 1 << sh
            return r, pos

def sleb_enc(v):
    out = bytearray()
    while True:
        c = v & 0x7f; v >>= 7
        if (v == 0 and not c & 0x40) or (v == -1 and c & 0x40):
            out.append(c); return bytes(out)
        out.append(c | 0x80)

BY_INFO, BY_DELTA, BY_ADDEND, HAS_ADDEND = 1, 2, 4, 8

def aps2_dec(b):
    assert b[:4] == b'APS2'
    pos = 4
    n, pos = sleb_dec(b, pos)
    off, pos = sleb_dec(b, pos)
    info = addend = 0
    out = []
    while len(out) < n:
        gsize, pos = sleb_dec(b, pos)
        flags, pos = sleb_dec(b, pos)
        if flags & BY_DELTA: gdelta, pos = sleb_dec(b, pos)
        if flags & BY_INFO: info, pos = sleb_dec(b, pos)
        if flags & HAS_ADDEND:
            if flags & BY_ADDEND:
                d, pos = sleb_dec(b, pos); addend += d
        else:
            assert not flags & BY_ADDEND
            addend = 0
        for _ in range(gsize):
            if flags & BY_DELTA: off += gdelta
            else:
                d, pos = sleb_dec(b, pos); off += d
            if not flags & BY_INFO: info, pos = sleb_dec(b, pos)
            if flags & HAS_ADDEND and not flags & BY_ADDEND:
                d, pos = sleb_dec(b, pos); addend += d
            out.append((off, info & 0xffffffffffffffff, addend))
    return out, pos

def aps2_enc(rel):
    out = bytearray(b'APS2') + sleb_enc(len(rel)) + sleb_enc(0)
    prev_off = prev_add = 0
    i = 0
    while i < len(rel):
        off, info, add = rel[i]
        if add != 0:   # 单独一组：带加数
            out += sleb_enc(1) + sleb_enc(BY_INFO | BY_DELTA | BY_ADDEND | HAS_ADDEND)
            out += sleb_enc(off - prev_off) + sleb_enc(info) + sleb_enc(add - prev_add)
            prev_off, prev_add = off, add
            i += 1
            continue
        # 连续、加数为 0、位置间隔相同的一组
        delta = off - prev_off
        j = i + 1
        while j < len(rel) and rel[j][2] == 0 and rel[j][0] - rel[j - 1][0] == delta:
            j += 1
        if j - i == 1:
            delta = None
        same_info = all(r[1] == info for r in rel[i:j])
        flags = (BY_DELTA if delta is not None else 0) | (BY_INFO if same_info else 0)
        out += sleb_enc(j - i) + sleb_enc(flags)
        if delta is not None: out += sleb_enc(delta)
        if same_info: out += sleb_enc(info)
        for k in range(i, j):
            if delta is None: out += sleb_enc(rel[k][0] - prev_off)
            if not same_info: out += sleb_enc(rel[k][1])
            prev_off = rel[k][0]
        prev_add = 0
        i = j
    return bytes(out)

# ---------- 补丁 1：杜比音效外壳 ----------
R_AARCH64_RELATIVE = 0x403
SLOT = 0x48030            # DolbyDapContext 虚表里 setOutputDevice 那一格
OLD_TARGET = 0x1f3a0      # 原来指向 EffectContext::setOutputDevice
HOOK_AT = 0x45240         # 代码段末尾空白处（与 hook.ld 一致）
VTABLE_POINT = 0x48018

def swap_slot(b, slot, old_target, new_target):
    """把虚表里的一格（原来指向 old_target）改成指向 new_target"""
    dyn = {t: (o, v) for o, t, v in dynamic(b)}
    rela_va, rela_sz = dyn[0x60000011][1], dyn[0x60000012][1]
    rela_off = va2off(b, rela_va)
    rel, used = aps2_dec(bytes(b[rela_off:rela_off + rela_sz]))
    assert used <= rela_sz, (used, rela_sz)
    hit = [k for k, r in enumerate(rel) if r[0] == slot]
    assert len(hit) == 1, hit
    k = hit[0]
    off, info, add = rel[k]
    assert info & 0xffffffff == 0x101 and add == 0, (hex(info), add)   # R_AARCH64_ABS64 sym+0
    symtab = dyn[6][1]; sym = info >> 32
    st_value, = struct.unpack_from('<Q', b, va2off(b, symtab) + sym * 24 + 8)
    assert st_value == old_target, hex(st_value)
    rel[k] = (off, R_AARCH64_RELATIVE, new_target)
    new = aps2_enc(rel)
    chk, _ = aps2_dec(new)
    assert chk == rel
    if len(new) <= rela_sz:
        b[rela_off:rela_off + rela_sz] = new + bytes(rela_sz - len(new))
        new_va, where = rela_va, '原位置'
    else:   # 放到第一个只读段末尾的空白里
        segs = phdrs(b)
        ro = [p for p in segs if p['type'] == 1][0]
        assert ro['off'] == 0 and ro['va'] == 0
        new_va = (ro['fsz'] + 7) & ~7
        nxt = min(p['va'] for p in segs if p['type'] == 1 and p['va'] > ro['va'])
        assert new_va + len(new) <= nxt and not any(b[new_va:new_va + len(new)])
        b[new_va:new_va + len(new)] = new
        set_seg_size(b, ro, new_va + len(new))
        struct.pack_into('<Q', b, dyn[0x60000011][0] + 8, new_va)
        where = '只读段空白 0x%x' % new_va
    struct.pack_into('<Q', b, dyn[0x60000012][0] + 8, len(new))
    for s in sections(b):
        if s['n'] == '.rela.dyn':
            struct.pack_into('<QQQ', b, s['at'] + 0x10, new_va, new_va, len(new))
    return dict(relocs=len(rel), old_size=rela_sz, new_size=len(new), where=where)

def put_code(b, at, code):
    """把代码放进可执行段末尾的空白"""
    segs = phdrs(b)
    rx = [p for p in segs if p['type'] == 1 and p['flags'] & 1][0]
    end = rx['va'] + rx['fsz']
    assert rx['off'] == rx['va'] and end <= at
    nxt = min(p['va'] for p in segs if p['type'] == 1 and p['va'] > rx['va'])
    assert at + len(code) <= nxt
    assert not any(b[end:at + len(code)]), '空白处不是全 0'
    b[at:at + len(code)] = code
    set_seg_size(b, rx, at + len(code) - rx['va'])

def patch_aidl(src, hook):
    b = bytearray(src)
    # 虚表那一格确实属于 DolbyDapContext：前一格是它的析构函数
    assert struct.unpack_from('<Q', b, va2off(b, VTABLE_POINT) - 8)[0] == 0   # typeinfo 槽（由重定位填）
    info = swap_slot(b, SLOT, OLD_TARGET, HOOK_AT)
    put_code(b, HOOK_AT, hook)
    return bytes(b), info

# ---------- 补丁 2：解码器问设备时，答案从 HIDL 管理服务取 ----------
DMS_SLOT = 0x10060        # DmsHalAidl 虚表里 getIntParams 那一格
DMS_OLD = 0x9250          # 原来指向 DmsHalAidl::getIntParams
DMS_HOOK_AT = 0xf280      # 代码段末尾空白处（与 hook_dms.ld 一致）
DMS_BSS, DMS_BSS_OLD, DMS_BSS_NEW = 0x14000, 0xb0, 0xc0   # 变量区末尾加 16 字节：g_hidl、g_skip

def patch_dmshal(src, hook):
    b = bytearray(src)
    info = swap_slot(b, DMS_SLOT, DMS_OLD, DMS_HOOK_AT)
    put_code(b, DMS_HOOK_AT, hook)
    seg = [p for p in phdrs(b) if p['type'] == 1 and p['va'] == DMS_BSS]
    assert len(seg) == 1 and seg[0]['fsz'] == 0 and seg[0]['msz'] == DMS_BSS_OLD
    struct.pack_into('<Q', b, seg[0]['at'] + 0x28, DMS_BSS_NEW)
    bss = [s for s in sections(b) if s['n'] == '.bss']
    assert len(bss) == 1 and bss[0]['addr'] == DMS_BSS and bss[0]['size'] == DMS_BSS_OLD
    struct.pack_into('<Q', b, bss[0]['at'] + 0x20, DMS_BSS_NEW)
    return bytes(b), info

# ---------- 补丁 3：杜比音效核心 libswdap.so 的内存错误 ----------
# 来历：PMA120 上 2026-12-07 ~ 12-22 的 11 份音频 HAL 崩溃日志（崩的地方每次不同，但杜比和空间音频的处理线程都在跑）。
# 库是原厂的，这些都是它自己的毛病；在电脑上用模拟器跑原库，按手机上的操作顺序能原样复现（tests/test_swdap.py）。
#
# A. 虚拟低音（2 型，调音文件里的 virtual_bass_process="2"）的延迟线衰减多做了一个声道：
#    循环写成“通道 <= 声道数”。12 声道时，多出来的 0x3200 字节正好盖住后面 virt_chain 的指针表，
#    指针被乘上 -2 dB（volmax-boost=32），紧接着就崩在 dap_cpdp_virt_chain_process（12-15 22:46:52、12-16 08:03:38）。
#    1 型的同名函数写的是“通道 < 声道数”，照它改。
# B. DlbBufferProvider::configure(容量, 格式, 声道) 在容量传 0（意思是“不变”）时，按 0 算要多大内存，
#    于是不重新分配，可每帧字节数已经变了。AIDL 外壳从不填 frameCount，所以手机上每次换声道数都是这种情况：
#    2 声道时分的 7680 字节，换成 12 声道后每次写 46080 字节，超写的 38400 字节是声音数据（安静时全是 0）。
#    只在淡入淡出（刚开音效、换设备、开关音效）时用这块缓冲，所以时好时坏，被写坏的可能是任何东西。
#    12-09 08:47:58 那次直接崩在 DlbCrossfadeProcess::crossfade：12 声道，缓冲的指针已经被写成 0。
#    改成先定下实际容量，再拿它算大小。
# C. 处理实例由参数回调线程建（和重建），处理声音的线程没拿锁：正好建到一半时来处理，会用到坏指针，
#    或者返回错误、让杜比从此没效果，直到关掉再打开（见 swdap.S）。日志里没见过，防万一。
# D. 外壳不发 EFFECT_CMD_INIT，处理实例要等杜比服务第一次参数回调（vbon 1 -> 2）才建好。在那之前：
#    用多声道配置（7.1.4 播放中新建音效）、提交参数、处理声音都会空指针，音频 HAL 跟着崩。
#    改成：实例没建好时，配置只记下来（建实例时会按当前声道设）、参数先不下发（建好后会全部重发一遍）、声音原样放行。
#    日志里没见过，防万一；杜比管理服务起不来时也不会再拖垮音频 HAL，只是没有杜比效果。
#
# 还有一处没改：高于 48 kHz 且有天空声道、又打开 process optimizer 时，dap_cpdp_internal_chain_process 会用到指针表后面一格。
# 手机的 7.1.4 通路是 48 kHz，调音文件也没开 process optimizer，碰不到。
SWDAP = 'system/vendor/lib64/soundfx/libswdap.so'
SWDAP_SHA = 'aad4c14008804e762e57378933d53419d382ea71089dc1636afaaeb934d06d90'
SWDAP_CODE_SHA = '5b2619b429ddc5f3230ebf4aa6c6483ad27b819cd65da4f6d3ea5a6e722526c0'
SWDAP_CODE_AT = 0x261f80     # 代码段末尾空白处（与 swdap.ld 一致）
SWDAP_CALL_AT = 0x136994     # DlbEffect::effectProcess：ldr x0, [x21, #8]，后面就是跳去 process
SWDAP_FIX = [  # 位置、原指令、新指令
    # A  DAP_CPDP_PVT_virtual_bass_delayline_buf_attenuate
    (0x259620, '481c0154', '421c0154'),   # b.hi 结束  -> b.hs 结束（没有要处理的声道就不做）
    (0x25b9a4, '89e6fe54', '83e6fe54'),   # b.ls 循环  -> b.lo 循环
    # B  DlbBufferProvider::configure：w9 = 旧容量，w8 = 每帧字节，w20 = 传入的容量，w22 = 已分配的字节数
    (0x14653c, '8a7e4093', '9f020071'),   # sxtw x10, w20            -> cmp w20, #0
    (0x146540, '9f020071', '8ac2891a'),   # cmp w20, #0              -> csel w10, w20, w9, gt（实际容量）
    (0x146544, '087d4093', '6a2a00b9'),   # sxtw x8, w8              -> str w10, [x19, #0x28]
    (0x146548, '157d0a9b', '157d2a9b'),   # mul x21, x8, x10         -> smull x21, w8, w10（每帧字节 × 实际容量）
    (0x14654c, '88c2891a', '1f2003d5'),   # csel w8, w20, w9, gt     -> nop
    (0x146554, '682a00b9', '1f2003d5'),   # str w8, [x19, #0x28]     -> nop
    # D  Dap2Process::configure：调用 setMave / updateOutputMode 的两句，改成先看实例建好没有（swdap.S 第二段）
    (0x142388, '46760494', '107f0494'),   # bl setMave@plt            -> bl guard_mave
    (0x142450, '10760494', 'e17e0494'),   # bl updateOutputMode@plt   -> bl guard_mode
    # D  Dap2Process::setParam：占用一段只在 persist.vendor.dolby.loglevel >= 4 时才跑的日志代码
    (0x143070, '1f100071 ab020054 680240f9 e00313aa', '681a40f9 a80200b5 f5031f2a 8e060014'),
    #   ldr x8, [x19, #0x30]（实例）；cbnz x8, 0x1430c8（和原来不打日志时一样往下走）；mov w21, wzr；b 0x144ab4（返回 0）
    # D  Dap2Process::process：同样占用一段调试日志代码
    (0x142c64, '68024239 88020034 60f7ffd0 41008052 00e82991 d2710494 1f100071 8b010054 680240f9 e00313aa'
               ' 082d40f9 00013fd6 62f7ffb0 63f7ffb0 e10300aa 42483b91 63200a91 40008052 c9710494',
               '601a40f9 800000b4 68024239 48020034 0f000014 801240f9 a11240f9 820e4569 000040f9 210040f9'
               ' 427c039b 1f0001eb 40000054 e6710494 e0031f2a ddffff17 1f2003d5 1f2003d5 1f2003d5'),
    #   ldr x0, [x19, #0x30]（实例）；cbz x0, 1f；ldrb w8, [x19, #0x80]；cbz w8, 0x142cb8；b 0x142cb0（和原来一样往下走）
    #   1: 输出指针 x0 = **[x20, #0x20]，输入指针 x1 = **[x21, #0x20]，长度 = 帧数 × 每帧字节；不是同一块就 memcpy；返回 0
]

# ---------- 补丁 4：声场扩展和虚拟低音（swdap_wide.S、swdap_field.c） ----------
# 占用两段只打调试日志的函数：dumpMIMetadata（vendor.dolby.mi.metadata.log 打开时才打）和“把参数写成文字”
# （persist.vendor.dolby.loglevel 调高时才用；setParam 里那处补丁 3 已经占掉，getParam 里那处这里跳过），
# 以及 dap_cpdp_clear：库里没有任何地方调用它，也没有指针指向它（tests/test_swdap.py 会核对）。
# 没用过新档位时：参数和声音都和原来逐位相同（tests/test_wide.py）。
WIDE_CODE_SHA = '3c3033aab9c5acb2b065f2b24a3b45a1209cd06c851b5fd9916ec3ff93f92f49'
WIDE_AT, PARAM_AT, FIELD_AT = 0x142970, 0x144e9c, 0x1bb8c4
WIDE_END, PARAM_END, FIELD_END = 0x142a90, 0x144fd0, 0x1bc5c0
WIDE_FIX = [
    (0x135b08, '005f8052', '006e8052'),   # mov w0, #0x2f8 -> #0x370：Dap2Process 加长 120 字节
    (0x141540, '7f2a01b9', '7f9600f9'),   # str wzr, [x19, #0x128] -> str xzr：顺带把 0x12c 清零
    (0x1430d4, '882d8c52', '72070014'),   # setParam：mov w8, #0x616c -> b hook_param
    (0x1453b4, 'c80240f9', '14000014'),   # getParam：打日志那段 -> b 0x145404
    (0x142cd8, '72740494', 'fbe20194'),   # process：bl dap_cpdp_prepare@plt -> bl hook_pre
]

def patch_wide(b, code):
    assert sha(code) == WIDE_CODE_SHA, '补丁代码和审过的版本不同'
    n, m = struct.unpack_from('<II', code); wide, param, field = code[8:8 + n], code[8 + n:8 + n + m], code[8 + n + m:]
    for at, old, new in WIDE_FIX:
        o, old, new = va2off(b, at), bytes.fromhex(old), bytes.fromhex(new)
        assert b[o:o + 4] == old and len(new) == 4, hex(at)
        b[o:o + 4] = new
    for at, end, head, c in ((WIDE_AT, WIDE_END, '3f2303d5', wide), (PARAM_AT, PARAM_END, '3f2303d5', param), (FIELD_AT, FIELD_END, 'ff8301d1', field)):
        o = va2off(b, at); assert b[o:o + 4] == bytes.fromhex(head) and len(c) <= end - at, hex(at)   # 确实是那几个函数的开头
        b[o:o + len(c)] = c

# 杜比服务里 113 号参数有个分支：“耳机虚拟化模式”（hvm）不是 1 时，不写给指定的输出，而是改写成 hvrc 的第一个数。
# 我们的调音文件没设 hvm，所以 1.7.0-pma120.2 的声场宽度和低音强度全写到 hvrc 去了，核心收不到。把读、写两处分支去掉，总是按输出写 vssd。
SERVICE_FIX = {
    'system/system_ext/lib64/dolbyaidl/libdlbdsservice_dolby.so': ((0x72e30, '81010054'), (0x72ee0, '81020054')),
    'system/vendor/lib64/libdlbdsservice.so': ((0x61648, '81010054'), (0x616f8, '61030054')),
}

def patch_service(name, src):
    b = bytearray(src)
    for branch, old in SERVICE_FIX[name]:   # 文件偏移，指向 ldr x8,[x0]; ldr w8,[x8]; cmp w8,#1; b.ne
        assert b[branch:branch + 16] == bytes.fromhex('080040f9080140b91f050071' + old), hex(branch)
        b[branch + 12:branch + 16] = bytes.fromhex('1f2003d5')   # nop
    return bytes(b)

def patch_swdap(src, code, wide=None):
    assert sha(code) == SWDAP_CODE_SHA, '补丁代码和审过的版本不同'
    b = bytearray(src)
    for at, old, new in SWDAP_FIX:
        o, old, new = va2off(b, at), bytes.fromhex(old), bytes.fromhex(new)
        assert b[o:o + len(old)] == old and len(new) == len(old), hex(at)
        b[o:o + len(old)] = new
    put_code(b, SWDAP_CODE_AT, code)
    o = va2off(b, SWDAP_CALL_AT)
    assert b[o:o + 4] == bytes.fromhex('a00640f9'), hex(SWDAP_CALL_AT)
    struct.pack_into('<I', b, o, 0x14000000 | (SWDAP_CODE_AT - SWDAP_CALL_AT) >> 2)   # b hook_process
    patch_wide(b, wide or open(os.path.join(OUT, 'swdap_wide.bin'), 'rb').read())
    assert len(b) == len(src)
    return bytes(b)

def main():
    z = zipfile.ZipFile(SRC)
    a, d = z.read(AIDL), z.read(DMSHAL)
    print('原 libswdapaidl.so', sha(a)); print('原 libdmshal_dolby.so', sha(d))
    if AIDL_SHA: assert sha(a) == AIDL_SHA
    if DMSHAL_SHA: assert sha(d) == DMSHAL_SHA
    hook = open(os.path.join(OUT, 'hook.bin'), 'rb').read()
    assert sha(hook) == HOOK_SHA, '代码和审过的版本不同：' + sha(hook)
    pa, info = patch_aidl(a, hook)
    dms = open(os.path.join(OUT, 'hook_dms.bin'), 'rb').read()
    assert sha(dms) == HOOK_DMS_SHA, '代码和审过的版本不同：' + sha(dms)
    pd, info2 = patch_dmshal(d, dms)
    os.makedirs(OUT, exist_ok=True)
    open(os.path.join(OUT, 'libswdapaidl.so'), 'wb').write(pa)
    open(os.path.join(OUT, 'libdmshal_dolby.so'), 'wb').write(pd)
    print('补丁后 libswdapaidl.so', sha(pa), len(pa), info)
    print('补丁后 libdmshal_dolby.so', sha(pd), len(pd), info2)

if __name__ == '__main__':
    main()
