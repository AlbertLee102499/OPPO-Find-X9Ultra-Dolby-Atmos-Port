"""在电脑上直接运行 Android arm64 的 .so（Unicorn 模拟器），并盯住每一次内存访问。

- 每块 malloc 都单独占整页，尾巴紧贴一段没映射的地址：多写 / 多读一个字节立刻报错；
- free 之后整块取消映射：再碰就报错；
- 新内存填 0xA5：用了没初始化的指针会立刻暴露；
- 另有两种分配方式：slack（后面留一大段空白，用来量“多写了多少、写了什么”）、
  packed（一块挨一块，像手机上那样，用来看越界之后会出什么事）。
"""
import struct
from unicorn import (Uc, UcError, UC_ARCH_ARM64, UC_MODE_ARM, UC_HOOK_CODE, UC_HOOK_MEM_UNMAPPED,
                     UC_HOOK_MEM_PROT, UC_MEM_WRITE_UNMAPPED, UC_MEM_READ_UNMAPPED, UC_MEM_FETCH_UNMAPPED)
from unicorn.arm64_const import *

PAGE = 0x1000
X = [UC_ARM64_REG_X0 + i for i in range(29)] + [UC_ARM64_REG_X29, UC_ARM64_REG_X30]
M64 = 2 ** 64 - 1


class Fault(Exception):
    """库里出了内存错误（或调到了没写桩的函数）"""


def sleb(b, p):
    r = s = 0
    while True:
        c = b[p]; p += 1; r |= (c & 0x7f) << s; s += 7
        if not c & 0x80:
            return (r - (1 << s) if c & 0x40 else r), p


def aps2(b):
    """Android 压缩重定位表"""
    assert b[:4] == b'APS2'
    p = 4
    n, p = sleb(b, p); off, p = sleb(b, p)
    info = add = 0; out = []
    while len(out) < n:
        g, p = sleb(b, p); fl, p = sleb(b, p)
        if fl & 2: gd, p = sleb(b, p)
        if fl & 1: info, p = sleb(b, p)
        if fl & 8:
            if fl & 4:
                d, p = sleb(b, p); add += d
        else:
            add = 0
        for _ in range(g):
            if fl & 2: off += gd
            else:
                d, p = sleb(b, p); off += d
            if not fl & 1: info, p = sleb(b, p)
            if fl & 8 and not fl & 4:
                d, p = sleb(b, p); add += d
            out.append((off, info & M64, add))
    return out


class Lib:
    """按装载段摆好的一个 .so，外加符号表和重定位"""
    def __init__(self, name, data, base):
        b = self.b = data; self.base = base; self.name = name
        phoff, = struct.unpack_from('<Q', b, 0x20); n, = struct.unpack_from('<H', b, 0x38)
        ph = [struct.unpack_from('<IIQQQQQQ', b, phoff + i * 56) for i in range(n)]
        self.size = (max(p[3] + p[6] for p in ph if p[0] == 1) + 0xffff) & ~0xffff
        img = self.img = bytearray(self.size); d = {}
        for t, f, off, va, _, fs, ms, al in ph:
            if t == 1: img[va:va + fs] = b[off:off + fs]
        for t, f, off, va, _, fs, ms, al in ph:
            if t == 2:
                for k in range(off, off + fs, 16):
                    tag, val = struct.unpack_from('<qQ', b, k)
                    if tag == 0: break
                    d.setdefault(tag, val)
        # 符号个数从 GNU 哈希表推出来
        g = d[0x6ffffef5]; nb, so, bl, _ = struct.unpack_from('<IIII', img, g)
        bk = g + 16 + bl * 8; chain = bk + nb * 4; i = max(struct.unpack_from('<%dI' % nb, img, bk))
        nsym = so
        if i >= so:
            while not struct.unpack_from('<I', img, chain + (i - so) * 4)[0] & 1: i += 1
            nsym = i + 1
        self.syms = []; self.by = {}
        for i in range(nsym):
            nm, _, _, shn, val, sz = struct.unpack_from('<IBBHQQ', img, d[6] + i * 24)
            s = d[5] + nm; name = bytes(img[s:img.index(b'\0', s)]).decode()
            self.syms.append((name, shn, val, sz))
            if shn: self.by[name] = val
        self.rel = []
        if 0x60000011 in d: self.rel += aps2(bytes(img[d[0x60000011]:d[0x60000011] + d[0x60000012]]))
        for at, sz in ((7, 8), (23, 2)):
            if at in d: self.rel += [struct.unpack_from('<QQq', img, k) for k in range(d[at], d[at] + d[sz], 24)]
        self.relr = []
        rr = d.get(36) or d.get(0x6fffe000); rs = d.get(35) or d.get(0x6fffe001)
        if rr:
            w = 0
            for k in range(rr, rr + rs, 8):
                e, = struct.unpack_from('<Q', img, k)
                if not e & 1: self.relr.append(e); w = e + 8
                else:
                    self.relr += [w + 8 * j for j in range(63) if e >> (j + 1) & 1]; w += 63 * 8


class Emu:
    HEAP, STACK, TLS, STUB, PACK = 0x4000000000, 0x5000000000, 0x5100000000, 0x7000000, 0x6000000000
    SLACK = 0x40000

    def __init__(self, libs, mode='fence'):
        """libs：[(名字, 内容)]；mode：fence / slack / packed"""
        import libc
        uc = self.uc = Uc(UC_ARCH_ARM64, UC_MODE_ARM); self.mode = mode
        uc.ctl_set_cpu_model(UC_CPU_ARM64_MAX)
        uc.reg_write(UC_ARM64_REG_CPACR_EL1, 3 << 20)          # 允许浮点指令
        uc.mem_map(self.STUB, 0x100000); uc.mem_write(self.STUB, b'\xc0\x03\x5f\xd6' * 0x40000)   # 全是 ret
        uc.mem_write(self.STUB + 0x20, struct.pack('<II', 0xf9400400, 0xd65f03c0))                 # ldr x0, [x0, #8]; ret（见 0x407）
        uc.mem_map(self.STACK, 0x800000); self.sp0 = self.STACK + 0x7f0000
        uc.mem_map(self.TLS, 0x4000); uc.reg_write(UC_ARM64_REG_TPIDR_EL0, self.TLS + 0x1000)
        uc.mem_write(self.TLS + 0x1028, struct.pack('<Q', 0x1122334455667700))                    # 栈保护值
        self.next = self.HEAP; self.pack_at = self.PACK; self.pack_free = {}
        self.blk = {}; self.freed = {}; self.err = None; self.props = {}; self.log = []
        self.stubs = {}; self.stub_at = {}; self.stub_name = {}
        self.libs = []; base = 0x10000000
        for name, data in libs:
            l = Lib(name, data, base); base += l.size + 0x1000000; self.libs.append(l)
        for l in self.libs:
            for off in l.relr:
                v, = struct.unpack_from('<Q', l.img, off); struct.pack_into('<Q', l.img, off, v + l.base)
            for off, info, add in l.rel:
                ty = info & 0xffffffff
                if ty == 0: continue
                if ty == 0x407:         # 线程局部变量：一对 {取偏移的函数, 偏移}，都放在线程指针后面 0x800 起的一块
                    struct.pack_into('<QQ', l.img, off, self.STUB + 0x20, 0x800 + add); continue
                assert ty in (0x101, 0x401, 0x402, 0x403), hex(ty)
                v = l.base + add if ty == 0x403 else self._resolve(l, info >> 32) + add
                struct.pack_into('<Q', l.img, off, v & M64)
            uc.mem_map(l.base, l.size); uc.mem_write(l.base, bytes(l.img))
        uc.hook_add(UC_HOOK_CODE, self._on_stub, begin=self.STUB, end=self.STUB + 0xfffff)
        uc.hook_add(UC_HOOK_MEM_UNMAPPED | UC_HOOK_MEM_PROT, self._on_bad)
        libc.install(self)

    def _resolve(self, l, i):
        name, shn, val, _ = l.syms[i]
        if shn: return l.base + val
        for o in self.libs:
            if name in o.by: return o.base + o.by[name]
        if name not in self.stub_at:
            a = self.stub_at[name] = self.STUB + 0x1000 + len(self.stub_at) * 16; self.stub_name[a] = name
        return self.stub_at[name]

    def sym(self, name):
        return next(o.base + o.by[name] for o in self.libs if name in o.by)

    def where(self, a):
        for l in self.libs:
            if l.base <= a < l.base + l.size:
                o = a - l.base; s = max((s for s in l.syms if s[1] and s[2] <= o), key=lambda s: s[2], default=('?', 0, 0, 0))
                return '%s+0x%x（%s+0x%x）' % (l.name, o, s[0], o - s[2])
        return hex(a)

    def _on_bad(self, uc, acc, addr, size, val, _):
        what = {UC_MEM_WRITE_UNMAPPED: '写', UC_MEM_READ_UNMAPPED: '读', UC_MEM_FETCH_UNMAPPED: '执行'}.get(acc, '访问')
        pc = uc.reg_read(UC_ARM64_REG_PC); note = ''
        for a, (n, b, e) in self.blk.items():
            if b - 0x4000 <= addr < e + 0x4000: note = '，%d 字节的内存块之外 %d 字节处' % (n, addr - a)
        for a, (n, b, e) in self.freed.items():
            if b <= addr < e + PAGE: note = '，已经释放的 %d 字节内存块' % n
        self.err = '%s 0x%x 出错%s，在 %s' % (what, addr, note, self.where(pc)); self.bad = (what, addr, pc)
        return False

    def _on_stub(self, uc, addr, size, _):
        if addr not in self.stub_name: return
        name = self.stub_name[addr]; f = self.stubs.get(name)
        if not f:
            self.fail('没写桩的外部函数 ' + name); return
        r = f(self)
        if r is not None: uc.reg_write(X[0], r & M64)

    def fail(self, msg):
        self.err = msg + '，调用处 ' + self.where(self.uc.reg_read(X[30])); self.bad = (msg, 0, self.uc.reg_read(X[30])); self.uc.emu_stop()

    # ---- 内存 ----
    def malloc(self, n, align=16):
        size = max(n, 1)
        if self.mode == 'packed':
            sz = (size + 15) & ~15; l = self.pack_free.get(sz)
            if not self.pack_free and self.pack_at == self.PACK:
                self.uc.mem_map(self.PACK, 0x4000000); self.uc.mem_write(self.PACK, b'\xa5' * 0x100000)
            if l: a = l.pop()
            else: a = self.pack_at; self.pack_at += sz
            self.blk[a] = (n, a, a + sz); return a
        slack = self.SLACK if self.mode == 'slack' else 0
        sz = (size + align - 1) & ~(align - 1); span = (sz + slack + PAGE - 1) & ~(PAGE - 1)
        b = self.next; self.next += span + 4 * PAGE
        self.uc.mem_map(b, span); self.uc.mem_write(b, b'\xa5' * span)
        a = b if slack else b + span - sz
        self.blk[a] = (n, b, b + span); return a

    def free(self, a):
        if not a: return
        if a not in self.blk:
            self.fail('释放了不是 malloc 来的指针 0x%x' % a); return
        n, b, e = self.blk.pop(a)
        if self.mode == 'packed': self.pack_free.setdefault(e - b, []).append(a); return
        self.uc.mem_unmap(b, e - b); self.freed[a] = (n, b, e)

    def overflows(self):
        """slack 方式：每块后面的空白被写了多少字节；看完抹平，下次从头算"""
        r = []
        for a, (n, b, e) in self.blk.items():
            st = a + ((max(n, 1) + 15) & ~15); k = len(self.rd(st, e - st).rstrip(b'\xa5'))
            if k: r.append((n, k)); self.wr(st, b'\xa5' * k)
        return r

    def rd(self, a, n): return bytes(self.uc.mem_read(a, n))
    def wr(self, a, b): self.uc.mem_write(a, bytes(b))
    def u64(self, a): return struct.unpack('<Q', self.rd(a, 8))[0]
    def u32(self, a): return struct.unpack('<I', self.rd(a, 4))[0]

    def put(self, data, align=16):
        a = self.malloc(len(data), align); self.wr(a, data); return a

    def cstr(self, a):
        o = b''
        while True:
            c = self.rd(a, 16); i = c.find(b'\0')
            if i >= 0: return (o + c[:i]).decode('latin1')
            o += c; a += 16

    # ---- 调用 ----
    def arg(self, i): return self.uc.reg_read(X[i])

    def call(self, f, *args):
        uc = self.uc
        for i, v in enumerate(args): uc.reg_write(X[i], v & M64)
        end = self.STUB + 8
        uc.reg_write(UC_ARM64_REG_SP, self.sp0); uc.reg_write(X[30], end); uc.reg_write(X[29], 0); self.err = None
        try: uc.emu_start(f, end)
        except UcError as x:
            if not self.err:
                self.err = '%s，在 %s' % (x, self.where(uc.reg_read(UC_ARM64_REG_PC))); self.bad = (str(x), 0, uc.reg_read(UC_ARM64_REG_PC))
        if self.err: raise Fault(self.err)
        return uc.reg_read(X[0])
