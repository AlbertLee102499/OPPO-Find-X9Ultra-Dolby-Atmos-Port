"""运行真实的杜比管理服务 /vendor/lib64/libdlbdsservice.so，从服务启动一直到“音效连上来、写一个参数”：
DolbyManagerService() → onFirstRef() → registerClient() → setDapParam()。

用的都是真东西：服务的代码、模块里的 dax-default.xml、本机的 SQLite（真的在磁盘上建数据库）。
文件路径统一加上一个根目录，所以可以单独改变一个条件，看结果怎么变：/data/vendor/dolby 在不在、数据库坏没坏……
C++ 运行库用 NDK 自带的 arm64 版 libc++（名字空间和系统的一样是 std::__1）。"""
import ctypes, ctypes.util, hashlib, os, re, struct
import xml.etree.ElementTree as ET
from arm64 import Emu, Fault
from unicorn import UC_HOOK_CODE
from unicorn.arm64_const import *

NDK = os.environ.get('NDK', '/opt/android-ndk-r29')
CXX = NDK + '/toolchains/llvm/prebuilt/linux-x86_64/musl/lib/aarch64-unknown-linux-musl/libc++.so'
i32 = lambda v: struct.unpack('<i', struct.pack('<I', v & 0xffffffff))[0]
X0, X8 = UC_ARM64_REG_X0, UC_ARM64_REG_X8
i64 = lambda v: struct.unpack('<q', struct.pack('<Q', v & 2 ** 64 - 1))[0]
DMS = '_ZN7android19DolbyManagerService'


def _sqlite():
    q = ctypes.CDLL(ctypes.util.find_library('sqlite3')); P, I, S = ctypes.c_void_p, ctypes.c_int, ctypes.c_char_p
    for n, r, a in (('open_v2', I, (S, P, I, S)), ('close_v2', I, (P,)), ('prepare_v2', I, (P, P, I, P, P)), ('step', I, (P,)), ('finalize', I, (P,)),
                    ('column_count', I, (P,)), ('column_int', I, (P, I)), ('column_name', S, (P, I)), ('column_text', S, (P, I)), ('column_type', I, (P, I))):
        f = getattr(q, 'sqlite3_' + n); f.restype = r; f.argtypes = a
    return q


class Dms:
    def __init__(self, read, root):
        """read(文件名)：取 /vendor/lib64 里的库；root：手机的根目录对应到电脑上的哪里"""
        e = self.e = Emu([(n, read(n)) for n in ('libdlbdsservice.so', 'libdapparamstorage.so')] + [('libc++.so', open(CXX, 'rb').read())], 'packed')
        self.root = root; self.posted = 0; self.opened = []; self._libc(); self._db(); self._xml(); self._android()
        for l in reversed(e.libs):                       # 静态初始化
            for fn in self._init_array(l): e.call(fn)

    def _init_array(self, l):
        b = l.b; off, = struct.unpack_from('<Q', b, 0x20); n, = struct.unpack_from('<H', b, 0x38); d = {}
        for i in range(n):
            t, _, o, _, _, fs, _, _ = struct.unpack_from('<IIQQQQQQ', b, off + i * 56)
            if t == 2:
                for k in range(o, o + fs, 16): tag, v = struct.unpack_from('<qQ', b, k); d.setdefault(tag, v)
        return [f for f in (self.e.u64(l.base + d[25] + 8 * k) for k in range(d.get(27, 0) // 8)) if f not in (0, 2 ** 64 - 1)]

    # ---- 系统函数 ----
    def _libc(self):
        e = self.e; S = e.stubs; A = e.arg
        err = e.put(bytes(8)); S['__errno_location'] = lambda s: err
        loc = e.put(bytes(64))
        for n in ('newlocale', 'uselocale', '__cxa_thread_atexit_impl', 'setlocale'): S[n] = lambda s: loc
        for n in ('freelocale', 'pthread_mutexattr_init', '__register_frame_info', '__deregister_frame_info', 'pthread_key_create', 'pthread_cond_broadcast',
                  'pthread_cond_signal', 'pthread_cond_wait', 'pthread_setspecific', 'pthread_getspecific', 'fflush', 'munmap', 'close', 'dlopen', 'dlclose', 'xmlCleanupParser', 'mbtowc', 'setbuf', 'fileno', 'isatty'):
            S[n] = lambda s: 0
        S['__ctype_get_mb_cur_max'] = S['syscall'] = lambda s: 1        # syscall 只有取线程号
        S['aligned_alloc'] = lambda s: s.malloc(A(1), max(16, A(0)))
        S['memchr'] = lambda s: (lambda k: 0 if k < 0 else A(0) + k)(s.rd(A(0), A(2)).find(bytes([A(1) & 255])) if A(2) else -1)
        S['bcmp'] = S['memcmp']; S['__memcpy_chk'] = S['memcpy']
        S['property_set'] = lambda s: s.props.__setitem__(s.cstr(A(0)), s.cstr(A(1))) or 0

        def strto(s):
            m = re.match(r'\s*([-+]?)(0[xX])?([0-9a-zA-Z]*)', s.cstr(A(0))); base = i32(A(2)) or (16 if m[2] else 10); d = ''
            for c in m[3]:
                if (int(c) if c.isdigit() else ord(c.lower()) - 87) >= base: break
                d += c
            if A(1): s.wr(A(1), struct.pack('<Q', A(0) + (m.start(3) + len(d) if d else 0)))
            v = int(d, base) if d else 0; return -v if m[1] == '-' else v
        for n in ('strtol', 'strtoll', 'strtoul', 'strtoull', 'strtoll_l', 'strtoull_l'): S[n] = strto

        def vsn(s, buf, n, f, ap):                        # arm64 的 va_list
            stack, gr = s.u64(ap), s.u64(ap + 8); off = i32(s.u32(ap + 24)); q = []
            for _ in range(8):
                if off < 0: q.append(s.u64(gr + off)); off += 8
                else: q.append(s.u64(stack)); stack += 8
            it = iter(q)
            def one(m):
                if m[0] == '%%': return '%'
                w = next(it) if '*' in m[0] else None; v = next(it); c = m[0][-1]; long = 'l' in m[0]
                if c in 'di': return str(i64(v) if long else i32(v))
                if c == 's': return s.cstr(v)
                return ('%x' if c in 'xp' else '%o' if c == 'o' else '%d') % (v if long or c == 'p' else v & 0xffffffff)
            t = re.sub(r'%[-+ #0]*[\d*]*(?:\.[\d*]+)?(?:ll|l|h|z)?[a-zA-Z%]', one, f).encode()
            if n: s.wr(buf, t[:n - 1] + b'\0')
            return len(t)
        S['vsnprintf'] = lambda s: vsn(s, A(0), A(1), s.cstr(A(2)), A(3))

        def stat(s, p, st):
            try: r = os.stat(p)
            except OSError: return -1
            s.wr(st, struct.pack('<QQIIIIQQqiiq', r.st_dev, r.st_ino, r.st_mode, r.st_nlink, 0, 0, 0, 0, r.st_size, 4096, 0, r.st_blocks) + struct.pack('<qq', int(r.st_mtime), 0) * 3)
            return 0
        self.fds = {}
        S['stat'] = lambda s: stat(s, self.path(s.cstr(A(0))), A(1))
        S['fstat'] = lambda s: stat(s, self.fds[i32(A(0))], A(1))
        def op(s):
            p = self.path(s.cstr(A(0)))
            if not os.path.isfile(p): return -1
            self.fds[len(self.fds) + 3] = p; return len(self.fds) + 2
        S['__open_2'] = S['open'] = op
        S['mmap'] = lambda s: s.put(open(self.fds[i32(A(4))], 'rb').read())
        S['MD5'] = lambda s: s.wr(A(2), hashlib.md5(s.rd(A(0), A(1))).digest()) or A(2)

    def path(self, p): return self.root + re.sub('/+', '/', p)

    # ---- SQLite：真的，只是把字符串和指针搬进搬出 ----
    def _db(self):
        e = self.e; S = e.stubs; A = e.arg; q = _sqlite(); K = {}
        def text(s, v): return 0 if v is None else s.put(v + b'\0')
        def opn(s):
            h = ctypes.c_void_p(); r = q.sqlite3_open_v2(self.path(s.cstr(A(0))).encode(), ctypes.byref(h), A(2) & 0xffffffff, None)
            s.wr(A(1), struct.pack('<Q', h.value or 0)); self.opened.append((s.cstr(A(0)), r)); return r
        def prep(s):
            h = ctypes.c_void_p(); n = i32(A(2)); sql = s.rd(A(1), n) if n >= 0 else s.cstr(A(1)).encode('latin1'); b = ctypes.create_string_buffer(sql)
            r = q.sqlite3_prepare_v2(A(0), ctypes.cast(b, ctypes.c_void_p), len(sql), ctypes.byref(h), None); s.wr(A(3), struct.pack('<Q', h.value or 0)); return r
        S['sqlite3_open_v2'] = opn; S['sqlite3_prepare_v2'] = prep
        S['sqlite3_close_v2'] = lambda s: q.sqlite3_close_v2(A(0)); S['sqlite3_step'] = lambda s: q.sqlite3_step(A(0)); S['sqlite3_finalize'] = lambda s: q.sqlite3_finalize(A(0))
        S['sqlite3_column_count'] = lambda s: q.sqlite3_column_count(A(0))
        for n in ('int', 'type'): S['sqlite3_column_' + n] = (lambda f: lambda s: f(A(0), i32(A(1))))(getattr(q, 'sqlite3_column_' + n))
        for n in ('name', 'text'): S['sqlite3_column_' + n] = (lambda f: lambda s: text(s, f(A(0), i32(A(1)))))(getattr(q, 'sqlite3_column_' + n))

    # ---- libxml2：用 Python 解析，按 xmlNode 的内存布局摆好 ----
    def _xml(self):
        e = self.e; S = e.stubs; A = e.arg; at = {}
        def node(typ, name, content=None): return e.put(struct.pack('<QQQQQQQQQQQQQQQ', 0, typ, e.put(name + b'\0'), 0, 0, 0, 0, 0, 0, 0, e.put(content + b'\0') if content is not None else 0, 0, 0, 0, 0))
        def link(p, kids):
            for a, b in zip(kids, kids[1:]): e.wr(a + 48, struct.pack('<Q', b)); e.wr(b + 56, struct.pack('<Q', a))
            for k in kids: e.wr(k + 40, struct.pack('<Q', p))
            if kids: e.wr(p + 24, struct.pack('<QQ', kids[0], kids[-1]))
        def build(x):
            n = node(1, x.tag.encode()); at[n] = x.attrib; kids = [node(3, b'text', x.text.encode())] if x.text else []
            attrs = []                                    # node->properties：xmlAttr 的链表，值在下面的文本节点里
            for k, v in x.attrib.items(): m = node(2, k.encode()); link(m, [node(3, b'text', v.encode())]); attrs.append(m)
            if attrs: link(n, attrs); e.wr(n + 24, bytes(16)); e.wr(n + 88, struct.pack('<Q', attrs[0]))
            for c in x:
                kids.append(build(c))
                if c.tail: kids.append(node(3, b'text', c.tail.encode()))
            link(n, kids); return n
        def read(s):
            try: r = ET.parse(self.path(s.cstr(A(0)))).getroot()
            except Exception: return 0
            return s.put(struct.pack('<Q', build(r)))
        S['xmlReadFile'] = read; S['xmlDocGetRootElement'] = lambda s: s.u64(A(0)); S['xmlFreeDoc'] = lambda s: None
        def prop(s): v = at.get(A(0), {}).get(s.cstr(A(1))); return 0 if v is None else s.put(v.encode() + b'\0')
        S['xmlGetProp'] = prop; S['xmlStrlen'] = S['strlen']
        slot = e.put(struct.pack('<Q', e.sym('_free') if any('_free' in l.by for l in e.libs) else self._addr('free'))); self._data('xmlFree', slot)

    def _addr(self, name):
        e = self.e
        if name not in e.stub_at:
            a = e.stub_at[name] = e.STUB + 0x1000 + len(e.stub_at) * 16; e.stub_name[a] = name
        return e.stub_at[name]

    def _data(self, name, addr):
        """外部的变量（不是函数）：把引用它的地方改成指向 addr"""
        e = self.e
        for l in e.libs:
            for off, info, add in l.rel:
                if info >> 32 and l.syms[info >> 32][0] == name and not l.syms[info >> 32][1]: e.wr(l.base + off, struct.pack('<Q', addr + add))

    # ---- libutils / libstagefright_foundation ----
    def _android(self):
        e = self.e; S = e.stubs; A = e.arg
        for l in e.libs:
            for name, shn, _, _ in l.syms:
                if not shn and name not in S and name.startswith(('_ZN7android', '_ZNK7android')): S[name] = lambda s: 0
        S['_ZNK7android7RefBase10createWeakEPKv'] = lambda s: s.put(bytes(32))
        def abuf(s): n = A(1); s.wr(A(0), bytes(0x40)); s.wr(A(0) + 0x18, struct.pack('<QQQQ', s.malloc(max(n, 1)), n, 0, n))
        S['_ZN7android7ABufferC1Em'] = abuf
        def post(s): self.posted += 1; return 0
        S['_ZN7android8AMessage4postEl'] = post

    # ---- 服务 ----
    def start(self):
        """和手机上启动服务时一样：建对象，再 onFirstRef（处理线程的对象在里面建，记下来，deliver 要用）"""
        e = self.e; self.handler = 0; at = e.sym(DMS + '12EventHandlerC1EPN5dolby9DsManagerEPS0_')
        e.uc.hook_add(UC_HOOK_CODE, lambda uc, *_: setattr(self, 'handler', uc.reg_read(X0)), begin=at, end=at)
        self.svc = e.put(bytes(0xd0)); e.call(e.sym(DMS + 'C1Ev'), self.svc); e.call(e.sym(DMS + '10onFirstRefEv'), self.svc)

    def register(self):
        """音频 HAL 里的杜比音效连上来（类型 6，见 libswdap 的 DapEffectContext::connectDolbyService）"""
        e = self.e; e.call(e.sym(DMS + '14registerClientERKNS_2spIN6vendor5dolby8hardware3dms4V2_013IDmsCallbacksEEEij'), self.svc, e.put(bytes(8)), 6, 0x1234)

    def set_param(self, data):
        """App 写一个参数；返回服务给的结果和真正交给处理线程的条数"""
        e = self.e; n = self.posted; r = i32(e.call(e.sym(DMS + '11setDapParamEPvj'), self.svc, e.put(data), len(data))); return r, self.posted - n

    def deliver(self, data):
        """处理线程收到上面那条之后做的事"""
        e = self.e; e.call(e.sym(DMS + '12EventHandler17parseAndSendParamEPvj'), self.handler, e.put(data), len(data))


class Link:
    """把真实的音效核心 libswdap.so 接到真实的服务上：两边都是真代码，只有中间那层跨进程调用由这里转交。
    IDms 虚表里的位置见 vendor.dolby.hardware.dms@2.0.so 的 BpHwDms。"""
    def __init__(self, libs, dms):
        from effect import Effect, SPEAKER, STEREO
        self.dms = dms; self.calls = []; f = self.f = Effect(libs); e = f.e; S = e.stubs; A = e.arg
        ret = lambda s, v, more=0: s.wr(s.uc.reg_read(X8), bytes(0x24) + struct.pack('<i', v) + bytes(more))   # Return<int32_t>：状态 0x24 字节，后面是值
        def slot(at, fn):
            n = 'IDms+%#x' % at; S[n] = fn; a = e.stub_at[n] = e.STUB + 0x1000 + len(e.stub_at) * 16; e.stub_name[a] = n; return struct.pack('<Q', a)
        def other(at): return lambda s: self.calls.append('%#x' % at) or ret(s, 0, 8 if at in (0xe8, 0xf8, 0x100) else 0)   # 这三个返回 64 位
        def reg(s): self.calls.append('registerClient(%d)' % (A(2) & 0xffffffff)); ret(s, 0); dms.register()
        def param(s):
            p, n = struct.unpack('<QI', s.rd(A(1), 12)); r = dms.set_param(s.rd(p, n))[0]; self.calls.append('setDapParam → %d' % r); ret(s, r)
        vt = bytes(24) + b''.join(slot(i, {0x68: reg, 0xa0: param}.get(i, other(i))) for i in range(0, 0x140, 8))
        self.obj = e.put(struct.pack('<Q', e.put(vt) + 24) + bytes(64))
        for n in e.stub_at:
            if '4IDms13tryGetService' in n: S[n] = lambda s: s.wr(s.uc.reg_read(X8), struct.pack('<Q', self.obj))
            elif 'return_status' in n and n not in S: S[n] = lambda s: 0
        f.config(STEREO); f.device(SPEAKER)

    def app(self, data):
        """App 的 AudioEffect.setParameter(5, data)：返回音效给的结果。不是 0 的话，AIDL 外壳一律回“参数不支持”，App 看到的就是 -4"""
        f = self.f; e = f.e; d = struct.pack('<iIIi', 0, 4, len(data), 5) + data
        d, n = e.put(d), len(d); z = e.put(struct.pack('<I', 4)); r = e.put(bytes(4)); got = i32(e.call(e.u64(e.u64(f.h) + 8), f.h, 5, n, d, z, r))
        return got or i32(e.u32(r))
