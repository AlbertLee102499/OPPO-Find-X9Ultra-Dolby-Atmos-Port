"""运行真实的杜比管理服务 /vendor/lib64/libdlbdsservice.so 里“收到 App 命令之后”的那一段：
android::DolbyManagerService::EventHandler::parseAndSendParam → dolby::DsManager → 写给哪个场景、哪种输出、哪个编号。
数据库、音效连接这些不跑，在 ParameterAdapter 门口拦下来看参数。"""
import struct
from arm64 import Emu, Fault, X, UC_HOOK_CODE, UC_ARM64_REG_PC

STR = '_ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE'
VEC = 'RNSt3__16vectorIiNS%d_9allocatorIiEEEE'


class Service:
    def __init__(self, lib):
        e = self.e = Emu([('libdlbdsservice.so', lib)], 'packed'); l = self.l = e.libs[0]; self.got = []
        cmp = lambda a, b: (a > b) - (a < b)
        S = e.stubs
        S['strlen'] = lambda s: len(s.cstr(s.arg(0)).encode('latin1'))
        S['memcmp'] = lambda s: cmp(s.rd(s.arg(0), s.arg(2)), s.rd(s.arg(1), s.arg(2))) if s.arg(2) else 0
        for n in ('__cxa_atexit', '__cxa_finalize', STR + 'D1Ev'): S[n] = lambda s: 0
        S[STR + 'C1ERKS5_'] = lambda s: self._put(s.arg(0), self._get(s.arg(1))) or s.arg(0)
        S[STR + 'aSERKS5_'] = S[STR + 'C1ERKS5_']
        # 静态初始化（端口名 → 输出类型的表在里面建好）
        d = self._dynamic(lib)
        for k in range(d[27] // 8):
            fn = e.u64(l.base + d[25] + 8 * k)
            if fn not in (0, 2 ** 64 - 1):
                try: e.call(fn)
                except Fault: pass        # 和端口无关的那几张表用到了没写桩的函数，不影响
        self._skip('_ZN5dolby9DapEffect10hasControlEv', 1); self._skip('_ZN5dolby9DsContext16getNumOfProfilesEv', 8)
        self._catch('_ZN5dolby16ParameterAdapter27setProfileEndpointParameterEiNS_8EndpointEi' + VEC % 2, 4, True)
        self._catch('_ZN5dolby16ParameterAdapter12setParameterEii' + VEC % 1, 3, False)
        zero = lambda n: e.put(bytes(n))
        m = self.manager = zero(0x100); e.wr(m + 0x10, struct.pack('<QQQ', zero(0x100), zero(0x100), zero(0x100)))
        self.handler = zero(0x100); e.wr(self.handler + 0x68, struct.pack('<Q', m))

    @staticmethod
    def _dynamic(b):
        off, = struct.unpack_from('<Q', b, 0x20); n, = struct.unpack_from('<H', b, 0x38); d = {}
        for i in range(n):
            t, _, o, _, _, fs, _, _ = struct.unpack_from('<IIQQQQQQ', b, off + i * 56)
            if t == 2:
                for k in range(o, o + fs, 16): tag, v = struct.unpack_from('<qQ', b, k); d.setdefault(tag, v)
        return d

    # libc++ 的 std::string：第一个字节最低位是 1 表示内容另外存
    def _get(self, a):
        b = self.e.rd(a, 24)
        if b[0] & 1: _, n, p = struct.unpack('<QQQ', b); return self.e.rd(p, n)
        return b[1:1 + (b[0] >> 1)]

    def _put(self, a, v):
        if len(v) < 23: self.e.wr(a, bytes([len(v) << 1]) + v + bytes(23 - len(v)))
        else: self.e.wr(a, struct.pack('<QQQ', ((len(v) | 15) + 1) | 1, len(v), self.e.put(v + b'\0')))

    def _hook(self, name, fn):
        a = self.l.base + self.l.by[name]
        def h(uc, *_): fn(); uc.reg_write(UC_ARM64_REG_PC, uc.reg_read(X[30]))
        self.e.uc.hook_add(UC_HOOK_CODE, h, begin=a, end=a)

    def _skip(self, name, ret): self._hook(name, lambda: self.e.uc.reg_write(X[0], ret))

    def _catch(self, name, vec, port):
        def f():
            e = self.e; i = lambda k: e.arg(k) & 0xffffffff; v = e.arg(vec); b, z = e.u64(v), e.u64(v + 8)
            vals = list(struct.unpack('<%di' % ((z - b) // 4), e.rd(b, z - b)))
            self.got.append((i(1), i(2) if port else '全部', i(3) if port else i(2), vals))
        self._hook(name, f)

    def send(self, data):
        """App 用 setParameter(5, data) 发来的一条命令；返回 [(场景, 输出：0 扬声器 1 耳机 2 其他 / 全部, 参数编号, 值)]"""
        self.got.clear(); e = self.e
        e.call(self.l.base + self.l.by['_ZN7android19DolbyManagerService12EventHandler17parseAndSendParamEPvj'], self.handler, e.put(data), len(data))
        return list(self.got)


class Adapter:
    """Service 拦下来之后的那一步，也用真实代码：ParameterAdapter 按编号决定存到哪个参数、哪种输出。
    1.7.0-pma120.2 就是漏了这一步：113 号参数在这里被改写成了别的参数。hvm 是调音文件里“耳机虚拟化模式”的值（我们的文件没有，按 0）。"""
    STORE = {32: 'vssd', 77: 'vbm', 1: 'hvrc', 12: 'beon'}   # 服务里的参数 → 核心的标签（TranslatorCollection）

    def __init__(self, lib, hvm=0):
        e = self.e = Emu([('libdlbdsservice.so', lib)], 'packed'); l = self.l = e.libs[0]; self.got = []
        for n in ('_Znwm',): e.stubs[n] = lambda s: s.malloc(s.arg(0))
        e.stubs['_ZdlPv'] = lambda s: 0
        def memcpy(s): s.wr(s.arg(0), s.rd(s.arg(1), s.arg(2))) if s.arg(2) else None; return s.arg(0)
        e.stubs['memcpy'] = e.stubs['memmove'] = memcpy
        v = e.put(struct.pack('<ii', hvm, 0)); self.mode = e.put(struct.pack('<QQQ', v, v + 4, v + 4))
        D = '_ZN5dolby9DsContext'
        def hook(name, fn):
            a = l.base + l.by[name]
            def h(uc, *_): uc.reg_write(X[0], fn()); uc.reg_write(UC_ARM64_REG_PC, uc.reg_read(X[30]))
            e.uc.hook_add(UC_HOOK_CODE, h, begin=a, end=a)
        def first(k): p = e.u64(e.arg(k)); return struct.unpack('<i', e.rd(p, 4))[0]
        i = lambda k: e.arg(k) & 0xffffffff
        hook(D + '16getNumOfProfilesEv', lambda: 8); hook(D + '18setSelectedProfileEi', lambda: 0); hook(D + '19getProfileParameterEiNS_9ParameterE', lambda: self.mode)
        hook(D + '19setProfileParameterEiNS_8EndpointENS_9ParameterE' + VEC % 3, lambda: self.got.append((i(1), i(2), self.STORE.get(i(3), i(3)), first(4))) or 0)
        hook(D + '19setProfileParameterEiNS_9ParameterE' + VEC % 2, lambda: self.got.append((i(1), '全部', self.STORE.get(i(2), i(2)), first(3))) or 0)
        self.a = e.put(bytes(0x40)); e.call(l.base + l.by['_ZN5dolby16ParameterAdapterC1EPNS_9DsContextE'], self.a, e.put(bytes(0x100)))

    def send(self, profile, who, pid, value):
        """返回 [(场景, 输出, 核心标签, 值)]"""
        self.got.clear(); e = self.e; v = e.put(struct.pack('<i', value)); vec = e.put(struct.pack('<QQQ', v, v + 4, v + 4))
        e.call(self.l.base + self.l.by['_ZN5dolby16ParameterAdapter27setProfileEndpointParameterEiNS_8EndpointEi' + VEC % 2], self.a, profile, who, pid, vec)
        return list(self.got)
