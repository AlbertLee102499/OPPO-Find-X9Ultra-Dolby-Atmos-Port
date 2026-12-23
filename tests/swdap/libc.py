"""libswdap.so 用到的外部函数（libc / libutils / libhidlbase 等）的桩：够它跑起来就行，不求完整。"""
import math, re, struct
from unicorn.arm64_const import *

i32 = lambda v: struct.unpack('<i', struct.pack('<I', v & 0xffffffff))[0]


def install(e):
    S = e.stubs; A = e.arg; X30 = UC_ARM64_REG_X30

    def reg(*names):
        def d(f):
            for n in names: S[n] = f
            return f
        return d

    # ---- 内存 ----
    S['malloc'] = S['_Znwm'] = S['_Znam'] = lambda s: s.malloc(A(0))
    S['free'] = S['_ZdlPv'] = S['_ZdaPv'] = lambda s: s.free(A(0))

    @reg('calloc')
    def _(s):
        n = A(0) * A(1); p = s.malloc(n); s.wr(p, bytes(n)); return p

    @reg('memcpy', 'memmove')
    def _(s):
        d, a, n = A(0), A(1), A(2)
        try:
            if n: s.wr(d, s.rd(a, n))
        except Exception:
            s.fail('memcpy(0x%x, 0x%x, %d) 越界' % (d, a, n))
        return d

    @reg('memset')
    def _(s):
        d, c, n = A(0), A(1) & 255, A(2)
        try:
            if n: s.wr(d, bytes([c]) * n)
        except Exception:
            s.fail('memset(0x%x, %d) 越界' % (d, n))
        return d

    cmp = lambda a, b: (a > b) - (a < b)
    S['memcmp'] = lambda s: cmp(s.rd(A(0), A(2)) if A(2) else b'', s.rd(A(1), A(2)) if A(2) else b'')

    # ---- 字符串 ----
    S['strlen'] = lambda s: len(s.cstr(A(0)))
    S['strcmp'] = lambda s: cmp(s.cstr(A(0)), s.cstr(A(1)))
    S['strncmp'] = lambda s: cmp(s.cstr(A(0))[:A(2)], s.cstr(A(1))[:A(2)])

    @reg('strstr')
    def _(s):
        i = s.cstr(A(0)).find(s.cstr(A(1))); return 0 if i < 0 else A(0) + i

    @reg('strlcpy', 'strncpy')
    def _(s):
        n = A(2); v = s.cstr(A(1)).encode('latin1')
        if n: s.wr(A(0), v[:n - 1] + b'\0')
        return len(v)

    @reg('strlcat')
    def _(s):
        a, b, n = s.cstr(A(0)), s.cstr(A(1)), A(2); s.wr(A(0), (a + b)[:n - 1].encode('latin1') + b'\0'); return len(a + b)

    @reg('strtok')
    def _(s):
        d = s.cstr(A(1)); p = A(0) or getattr(s, 'tokp', 0)
        ch = lambda q: s.rd(q, 1).decode('latin1')
        if not p: return 0
        while ch(p) != '\0' and ch(p) in d: p += 1
        if ch(p) == '\0': s.tokp = 0; return 0
        q = p
        while ch(q) != '\0' and ch(q) not in d: q += 1
        s.tokp = 0 if ch(q) == '\0' else q + 1
        if s.tokp: s.wr(q, b'\0')
        return p

    @reg('strtoul')
    def _(s):
        t = s.cstr(A(0)); base = i32(A(2)); m = re.match(r'\s*(0[xX])?([0-9a-zA-Z]*)', t)
        b = base or (16 if m[1] else 10); d = ''
        for c in m[2]:
            if (int(c) if c.isdigit() else ord(c.lower()) - 87) >= b: break
            d += c
        if A(1): s.wr(A(1), struct.pack('<Q', A(0) + m.start(2) + len(d)))
        return int(d, b) if d else 0

    @reg('atoi')
    def _(s):
        m = re.match(r'\s*([-+]?\d+)', s.cstr(A(0))); return int(m[1]) if m else 0

    # ---- 属性、日志 ----
    S['property_get_int32'] = lambda s: s.props.get(s.cstr(A(0)), i32(A(1)))
    S['property_get_bool'] = lambda s: A(1) & 1

    @reg('property_get')
    def _(s):
        v = s.props.get(s.cstr(A(0))); v = str(v) if v is not None else s.cstr(A(2)) if A(2) else ''
        s.wr(A(1), v.encode() + b'\0'); return len(v)

    @reg('__system_property_get')
    def _(s):
        v = str(s.props.get(s.cstr(A(0)), '')); s.wr(A(1), v.encode() + b'\0'); return len(v)

    def fmt(s, f, regs):
        it = iter(regs); n = [0]

        def rep(m):
            c = m[0][-1]
            if c == '%': return '%'
            if c in 'fgeEG':
                n[0] += 1; return '%g' % struct.unpack('<d', struct.pack('<Q', s.uc.reg_read(UC_ARM64_REG_D0 + n[0] - 1)))[0]
            v = next(it, None)
            if v is None: return '?'
            if c == 's':
                try: return s.cstr(v)
                except Exception: return '<bad>'
            if c in 'di': return str(i32(v))
            if c == 'u': return str(v & 0xffffffff)
            return '%x' % v if c in 'xXp' else chr(v & 255) if c == 'c' else '?'
        return re.sub(r'%[-+ #0]*\d*(?:\.\d+)?(?:hh|h|ll|l|z|j|t)?[a-zA-Z%]', rep, f)

    @reg('__android_log_print')
    def _(s):
        s.log.append(fmt(s, s.cstr(A(2)), [A(k) for k in range(3, 8)])); return 1

    @reg('__android_log_assert', 'abort', '__stack_chk_fail', '__cxa_pure_virtual')
    def _(s): s.fail('库自己中止了')

    # ---- 什么都不用做的 ----
    for n in ('pthread_mutex_init pthread_mutex_lock pthread_mutex_unlock pthread_mutex_trylock pthread_mutex_destroy '
              'pthread_mutexattr_init pthread_mutexattr_settype pthread_mutexattr_destroy __cxa_finalize __cxa_atexit fopen fclose '
              'fwrite getauxval _ZN7android14sp_report_raceEv _ZN7android23sp_report_stack_pointerEv').split():
        S[n] = lambda s: 0
    for n in ('_ZN7android7RefBaseC2Ev', '_ZN7android7RefBaseD2Ev', '_ZN7android7RefBase10onFirstRefEv',
              '_ZNK7android7RefBase9incStrongEPKv', '_ZNK7android7RefBase9decStrongEPKv',
              '_ZN7android8hardware7details13return_statusD2Ev', '_ZNSt3__119__shared_weak_count14__release_weakEv'):
        S[n] = lambda s: None
    for n in e.stub_at:
        if 'PregainSynchronizer' in n: S[n] = lambda s: 0

    # ---- 数学 ----
    farg = lambda s, i: struct.unpack('<f', struct.pack('<I', s.uc.reg_read(UC_ARM64_REG_S0 + i) & 0xffffffff))[0]
    setf = lambda s, i, v: s.uc.reg_write(UC_ARM64_REG_S0 + i, struct.unpack('<I', struct.pack('<f', v))[0])

    def m1(name, f):
        def g(s):
            try: v = f(farg(s, 0))
            except (ValueError, OverflowError): v = math.nan
            setf(s, 0, v)
        S[name] = g
    m1('cosf', math.cos); m1('sinf', math.sin); m1('sqrtf', math.sqrt); m1('expf', math.exp)
    m1('logf', lambda x: math.log(x) if x > 0 else -math.inf); m1('log10f', lambda x: math.log10(x) if x > 0 else -math.inf)

    @reg('powf')
    def _(s):
        try: v = farg(s, 0) ** farg(s, 1)
        except Exception: v = math.nan
        setf(s, 0, math.nan if isinstance(v, complex) else v)

    @reg('sincosf')
    def _(s):
        v = farg(s, 0); s.wr(A(0), struct.pack('<f', math.sin(v))); s.wr(A(1), struct.pack('<f', math.cos(v)))

    @reg('frexpf')
    def _(s):
        m, x = math.frexp(farg(s, 0)); s.wr(A(0), struct.pack('<i', x)); setf(s, 0, m)

    # ---- android::String8 { const char *mString } ----
    def s8(s, p, t): s.wr(p, struct.pack('<Q', s.put(t.encode('latin1') + b'\0')))
    get8 = lambda s, p: s.cstr(s.u64(p))
    S['_ZN7android7String8C1Ev'] = lambda s: s8(s, A(0), '')
    S['_ZN7android7String8C1EPKc'] = S['_ZN7android7String8C2EPKc'] = lambda s: s8(s, A(0), s.cstr(A(1)))
    S['_ZN7android7String8C1ERKS0_'] = S['_ZN7android7String85setToERKS0_'] = lambda s: s8(s, A(0), get8(s, A(1)))
    S['_ZN7android7String8D1Ev'] = lambda s: None
    S['_ZN7android7String86appendEPKc'] = lambda s: s8(s, A(0), get8(s, A(0)) + s.cstr(A(1))) or 0
    S['_ZN7android7String86appendERKS0_'] = lambda s: s8(s, A(0), get8(s, A(0)) + get8(s, A(1))) or 0
    S['_ZN7android7String812appendFormatEPKcz'] = lambda s: s8(s, A(0), get8(s, A(0)) + fmt(s, s.cstr(A(1)), [A(k) for k in range(2, 8)])) or 0
    S['_ZN7android7String86formatEPKcz'] = lambda s: s8(s, s.uc.reg_read(UC_ARM64_REG_X8), fmt(s, s.cstr(A(0)), [A(k) for k in range(1, 8)]))
    S['_ZNK7android7String86lengthEv'] = lambda s: len(get8(s, A(0)))

    # ---- android::VectorImpl { 虚表; void *数据; size_t 个数; u32 标志; size_t 每项字节 }，SortedVector 的项以 int32 键开头 ----
    @reg('_ZN7android10VectorImplC2Emj', '_ZN7android16SortedVectorImplC2Emj')
    def _(s): s.wr(A(0) + 8, struct.pack('<QQQQ', 0, 0, A(2) & 0xffffffff, A(1)))
    for n in ('_ZN7android10VectorImplD2Ev', '_ZN7android16SortedVectorImplD2Ev', '_ZN7android10VectorImpl13finish_vectorEv'): S[n] = lambda s: None
    S['_ZN7android10VectorImpl5clearEv'] = lambda s: s.wr(A(0) + 16, bytes(8))

    def vec(s, v): return struct.unpack('<QQ', s.rd(v + 8, 16)) + (s.u64(v + 32),)

    def setvec(s, v, data, isz):
        a = s.malloc(len(data) + 64) + 32
        s.wr(a - 32, struct.pack('<QQQQ', 1, len(data), 0, 0)); s.wr(a, data); s.wr(v + 8, struct.pack('<QQ', a, len(data) // isz))
    key = lambda b: struct.unpack('<i', b[:4])[0]

    @reg('_ZN7android16SortedVectorImpl3addEPKv')
    def _(s):
        st, cnt, isz = vec(s, A(0)); it = s.rd(A(1), isz); d = s.rd(st, cnt * isz) if cnt else b''
        items = {key(d[i * isz:]): d[i * isz:(i + 1) * isz] for i in range(cnt)}; items[key(it)] = it; ks = sorted(items)
        setvec(s, A(0), b''.join(items[k] for k in ks), isz); return ks.index(key(it))

    @reg('_ZNK7android16SortedVectorImpl7indexOfEPKv')
    def _(s):
        st, cnt, isz = vec(s, A(0)); k = key(s.rd(A(1), 4))
        return next((i for i in range(cnt) if key(s.rd(st + i * isz, 4)) == k), -2)

    @reg('_ZN7android10VectorImpl11appendArrayEPKvm')
    def _(s):
        st, cnt, isz = vec(s, A(0)); setvec(s, A(0), (s.rd(st, cnt * isz) if cnt else b'') + s.rd(A(1), A(2) * isz), isz); return cnt
    S['_ZN7android10VectorImpl13editArrayImplEv'] = lambda s: vec(s, A(0))[0]

    @reg('_ZNK7android10VectorImpl12itemLocationEm', '_ZN7android10VectorImpl16editItemLocationEm')
    def _(s):
        st, cnt, isz = vec(s, A(0)); return st + A(1) * isz
