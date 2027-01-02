"""检查 DSEE 转接层（dsee/）。用法：python3 test_dsee.py

在电脑上把转接库、真的杜比核心、真的索尼 DSEE 库串起来跑，盯住每一次内存访问。
索尼的库和参数不在仓库里，要自己放进 dsee/sony/（见 dsee/README.md）；没有就只测关着的时候。
依赖：pip install unicorn numpy scipy
"""
import math, os, struct, sys, zipfile
HERE = os.path.dirname(os.path.abspath(__file__)); ROOT = os.path.dirname(HERE); DS = os.path.join(ROOT, 'dsee')
sys.dont_write_bytecode = True
sys.path[:0] = [os.path.join(HERE, 'swdap'), os.path.join(ROOT, 'patch'), DS]
import numpy as np
from scipy.signal import firwin, lfilter, welch
import patch_libs as pl, patch_dsee
from effect import *
from arm64 import UC_ARM64_REG_S0, UC_ARM64_REG_D0

z = zipfile.ZipFile(pl.SRC); rd = lambda *p: open(os.path.join(*p), 'rb').read()
CORE = [('libswdap.so', pl.patch_swdap(z.read(pl.SWDAP), rd(ROOT, 'patch', 'out', 'swdap.bin'))),
        ('libdapparamstorage.so', z.read('system/vendor/lib64/soundfx/libdapparamstorage.so'))]
SHIM = ('libsdsee.so', rd(DS, 'out', 'libsdsee.so')); SONY = os.path.join(DS, 'sony'); LIB = 'libsonydseeaudioresampler.so'
have = os.path.exists(os.path.join(SONY, LIB))
ALL = [SHIM] + CORE + ([(LIB, patch_dsee.patch(rd(SONY, LIB)))] if have else [])
ok = bad = 0
def check(name, cond, note=''):
    global ok, bad
    ok += bool(cond); bad += not cond; print('  %s %s%s' % ('通过' if cond else '失败', name, '：' + str(note) if note != '' else ''), flush=True)


class Shim(Effect):
    """经过转接库用杜比核心。setprop() 代替改属性，控制线程醒来干完一轮活就停"""
    def __init__(self, libs=ALL, level=None, files=True):
        self.level = level; self.thread = None; self.slept = 0; self.files = files; self.fd = {}; self.opened = []
        super().__init__(libs, 'fence')

    def create(self):
        e = self.e; S = e.stubs; A = e.arg
        D = lambda i: struct.unpack('<d', struct.pack('<Q', e.uc.reg_read(UC_ARM64_REG_D0 + i)))[0]
        setd = lambda v: e.uc.reg_write(UC_ARM64_REG_D0, struct.unpack('<Q', struct.pack('<d', v))[0])
        names = [l.name for l in e.libs]
        S['dlopen'] = lambda s: (self.opened.append(s.cstr(A(0))), next((i + 1 for i, n in enumerate(names) if s.cstr(A(0)).endswith('/' + n)), 0))[1]
        S['dlerror'] = lambda s: s.put(b'not found\0')
        S['dlsym'] = lambda s: (lambda l, n: l.base + l.by[n] if n in l.by else 0)(e.libs[A(0) - 1], s.cstr(A(1)))
        def thread(s): self.thread = (A(2), A(3)); s.wr(A(0), bytes(8)); return 0
        S['pthread_create'] = thread; S['pthread_detach'] = lambda s: 0
        S['__system_property_find'] = lambda s: 0x1234 if self.level is not None else 0
        def nap(s): s.uc.emu_stop(); return 0
        S['usleep'] = nap; S['__system_property_wait'] = nap
        def read(s):       # 直接跳去回调
            v = s.put(str(self.level).encode() + b'\0'); cb, ck = A(1), A(2)
            for i, x in enumerate((ck, v, v, 7)): s.uc.reg_write(X[i], x)
            s.uc.reg_write(UC_ARM64_REG_X8_, cb)
        from arm64 import UC_ARM64_REG_X8 as UC_ARM64_REG_X8_
        # 桩里不能再调库里的函数：把桩改成 “br x8”
        a = e.stub_at['__system_property_read_callback']; e.wr(a, struct.pack('<I', 0xd61f0100)); S['__system_property_read_callback'] = read
        def fopen(s):
            p = s.cstr(A(0)); self.opened.append(p); f = os.path.join(SONY, p.rsplit('/', 1)[1])
            if not self.files or not os.path.dirname(os.path.normpath(p)) == '/odm/etc/dolby' or not os.path.exists(f): return 0
            self.fd[len(self.fd) + 1] = rd(f); return len(self.fd)
        def fread(s): d = self.fd[A(3)][:A(1) * A(2)]; s.wr(A(0), d); return len(d) // A(1)
        S['fopen'], S['fread'] = fopen, fread
        def vsnprintf(s):   # 只用来拼参数文件的路径：一个 %s
            _, top, _, off, _ = struct.unpack('<QQQii', s.rd(A(3), 32)); v = (s.cstr(A(2)) % s.cstr(s.u64(top + off))).encode() + b'\0'
            assert len(v) <= A(1); s.wr(A(0), v); return len(v) - 1
        S['vsnprintf'] = vsnprintf
        S['__memcpy_chk'] = S['memcpy']
        S['memalign'] = lambda s: s.malloc(A(1), max(16, A(0)))
        def pma(s): s.wr(A(0), struct.pack('<Q', s.malloc(A(2), max(16, A(1))))); return 0
        S['posix_memalign'] = pma
        for n, f in (('sin', math.sin), ('cos', math.cos), ('log10', lambda v: math.log10(v) if v > 0 else -math.inf)): S[n] = lambda s, f=f: setd(f(D(0)))
        S['pow'] = lambda s: setd(D(0) ** D(1))
        def sincos(s): v = D(0); s.wr(A(0), struct.pack('<d', math.sin(v))); s.wr(A(1), struct.pack('<d', math.cos(v)))
        S['sincos'] = sincos
        def exp2f(s):
            v = struct.unpack('<f', struct.pack('<I', e.uc.reg_read(UC_ARM64_REG_S0) & 0xffffffff))[0]
            e.uc.reg_write(UC_ARM64_REG_S0, struct.unpack('<I', struct.pack('<f', 2.0 ** v))[0])
        S['exp2f'] = exp2f
        super().create()
        self.tick()

    @property
    def ctx(self): return self.e.u64(self.e.u64(self.h + 8) + 8)
    def tick(self): self.e.call(*self.thread)
    def setprop(self, v): self.level = v; self.tick()

    def run(self, x, frames=960):
        """(n, 2) float32 进出；顺便数处理声音时分配内存的都是谁"""
        e = self.e; n = len(x) // frames; out = []; sz = frames * 8; self.allocs = set()
        b = e.malloc(sz, 4); i = e.put(struct.pack('<QQ', frames, b)); proc = e.u64(e.u64(self.h))
        keep = {k: e.stubs[k] for k in ('malloc', 'calloc')}
        for k, f in keep.items():
            def g(s, f=f): self.allocs.add(s.where(s.uc.reg_read(X[30])).split('（')[-1][:-1]); return f(s)
            e.stubs[k] = g
        for k in range(n):
            if k == n // 2: live = len(e.blk)       # 前半段有第一次才分配的
            e.wr(b, x[k * frames:(k + 1) * frames].astype('<f4').tobytes()); assert s32(e.call(proc, self.h, i, i)) == 0
            out.append(np.frombuffer(e.rd(b, sz), '<f4').reshape(-1, 2))
        self.grown = len(e.blk) - live; e.stubs.update(keep); [e.free(p) for p in (b, i)]
        return np.concatenate(out)


def go(cls, dev, mask=STEREO, rate=48000, **kw):
    f = cls(CORE, 'fence') if cls is Effect else cls(**kw)
    f.config(mask, rate); f.device(dev); f.callback(); f.on(); return f

print('1. 关着、没装好或不该处理时，和不经过转接库逐位相同')
base = {}
for dev, mask, rate in ((SPEAKER, STEREO, 48000), (BT_A2DP, STEREO, 48000), (BT_A2DP, S714, 48000), (BT_A2DP, STEREO, 44100)): base[dev, mask, rate] = go(Effect, dev, mask, rate).play(6)
for lv in (None, 0): check('属性%s' % ('没设' if lv is None else '是 0'), all(go(Shim, *k, level=lv).play(6) == v for k, v in base.items()))
check('核心以外的库都没去打开', not any('dsee' in p for p in go(Shim, BT_A2DP, level=0).opened))
f = go(Shim, BT_A2DP, level=1, libs=[SHIM] + CORE); check('DSEE 库不在：照常出声，日志写明', f.play(6) == base[BT_A2DP, STEREO, 48000] and any('load failed' in l for l in f.e.log))
if have:
    f = go(Shim, BT_A2DP, level=1, files=False); check('参数文件不在：照常出声，日志写明', f.play(6) == base[BT_A2DP, STEREO, 48000] and any('init failed' in l for l in f.e.log))
    for k, v in base.items():
        if k != (BT_A2DP, STEREO, 48000): check('开着，但%s' % {SPEAKER: '用扬声器', S714: '是 7.1.4', 44100: '是 44.1 kHz'}[k[0] if k[0] == SPEAKER else k[1] if k[1] == S714 else k[2]], go(Shim, *k, level=1).play(6) == v)

if have:
    print('2. 开着、戴耳机')
    fs = 48000; n = fs * 2; r = np.random.default_rng(2); t = np.arange(n) / fs
    w = np.fft.rfft(r.standard_normal(n)); q = np.fft.rfftfreq(n, 1 / fs); x = np.fft.irfft(w / np.maximum(q, 40) ** .5, n); x *= .06 / x.std() * (.4 + .6 * np.exp(-((t * 2) % 1) * 5))
    cut = lfilter(firwin(801, 15500, fs=fs), 1, x); st = lambda v: np.stack([v, v * .7], 1).astype('f4')
    def band(y, a, b): f, p = welch(y[24000:, 0], fs, nperseg=4096); return 10 * np.log10(p[(f >= a) & (f < b)].sum() + 1e-20)
    plain = go(Shim, BT_A2DP, level=0).run(st(cut)); ideal = go(Shim, BT_A2DP, level=0).run(st(x))
    for lv in (1, 2):
        f = go(Shim, BT_A2DP, level=lv); y = f.run(st(cut)); g = band(y, 16000, 20000)
        check('档位 %d：16～20 kHz 补出来了' % lv, g > band(plain, 16000, 20000) + 20, '没开 %.0f dB，开了 %.0f dB，原始音频 %.0f dB' % (band(plain, 16000, 20000), g, band(ideal, 16000, 20000)))
        d = [band(y, a, b) - band(plain, a, b) for a, b in ((60, 500), (500, 4000), (4000, 14000))]
        check('档位 %d：14 kHz 以下不变' % lv, max(map(abs, d)) < 1, ' '.join('%+.2f dB' % v for v in d))
        # 索尼的 drx_convd 每块自己申请、用完释放两个 16 KB，改不掉；除此以外不许有
        check('档位 %d：处理声音时，除了索尼自己的临时缓冲不分配内存，也不越攒越多' % lv, f.allocs <= {'drx_convd+0x48', 'drx_convd+0x58'} and f.grown <= 0, '%s，净增 %d 块' % (sorted(f.allocs), f.grown))
    for fr in (256, 480, 1024, 1920): f = go(Shim, BT_A2DP, level=1); y = f.run(st(cut)[:38400], fr); check('每次 %d 帧' % fr, np.isfinite(y).all() and abs(y).max() < 1)

    print('3. 播放中开关和换档')
    f = go(Shim, BT_A2DP, level=0); tone = st(.2 * np.sin(2 * np.pi * 300 * np.arange(fs // 2) / fs)); part = [f.run(tone)[-4800:]]
    for lv in (1, 2, 0): f.setprop(lv); part.append(f.run(tone))
    step = lambda y: abs(np.diff(y, axis=0)).max(); s0 = step(part[0])
    check('不咔哒响', all(step(p) < s0 * 1.25 for p in part[1:]), ' '.join('%.3f' % (step(p) / s0) for p in part[1:]))
    f.tick(); f.setprop(1); f.run(tone); f.setprop(0); f.run(tone); big = lambda: sorted(v[0] for v in f.e.blk.values() if v[0] > 1000); grown = big()
    for _ in range(3): f.setprop(1); f.run(tone); f.setprop(0); f.run(tone)
    dry = go(Shim, BT_A2DP, level=0); dry = [dry.run(tone) for _ in range(4)]; d = [abs(a - b)[-4800:].max() for a, b in zip(part[1:], dry[1:])]
    check('开和换档时真的接上了，关掉后又回到原声', d[0] > .05 and d[1] > .05 and d[2] < .01, ' '.join('%.3f' % v for v in d))
    check('反复开关不漏内存', big() == grown, '%d -> %d 块' % (len(grown), len(big())))
    for lv in (1, 2, 1, 2): f.setprop(lv)           # 没在放声音时连着换
    f.run(tone); f.device(SPEAKER); f.run(tone[:4800]); f.device(BT_A2DP); f.run(tone); f.release()
    check('换设备、释放都没有内存错误，实例全收回', not any(n > 50000 for n, _, _ in f.e.blk.values()), [n for n, _, _ in f.e.blk.values() if n > 50000])
else:
    print('  跳过 开着时的测试：dsee/sony/ 里没有索尼的库')
print('\n合计：通过 %d，失败 %d' % (ok, bad)); sys.exit(bool(bad))
