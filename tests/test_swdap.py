"""检查杜比音效核心 libswdap.so 的补丁（patch/patch_libs.py 的“补丁 3”）。用法：python3 test_swdap.py [随机测试秒数]

不需要手机：用模拟器直接运行这个 arm64 库，照手机上的顺序操作，盯住每一次内存访问。
原库必须能复现问题，补好的库必须没有问题，而且正常情况下输出和原库逐位相同。
依赖：pip install unicorn
"""
import array, glob, hashlib, os, random, struct, sys, time, zipfile
HERE = os.path.dirname(os.path.abspath(__file__)); ROOT = os.path.dirname(HERE)
sys.dont_write_bytecode = True
sys.path[:0] = [os.path.join(HERE, 'swdap'), os.path.join(ROOT, 'patch')]
import patch_libs as pl
from arm64 import Emu, Fault, X, UC_ARM64_REG_SP
from effect import *

z = zipfile.ZipFile(pl.SRC); src = z.read(pl.SWDAP); store = z.read('system/vendor/lib64/soundfx/libdapparamstorage.so')
new = pl.patch_swdap(src, open(os.path.join(ROOT, 'patch', 'out', 'swdap.bin'), 'rb').read())
OLD, NEW = [[('libswdap.so', b), ('libdapparamstorage.so', store)] for b in (src, new)]
ok = bad = 0
def check(name, cond, note=''):
    global ok, bad
    ok += bool(cond); bad += not cond; print('  %s %s%s' % ('通过' if cond else '失败', name, '：' + str(note) if note else ''), flush=True)
def fault(fn):
    """返回出错的说明，没出错返回 None"""
    try: fn(); return None
    except Fault as x: return str(x)

print('1. 静态检查')
check('原库就是审过的那份', pl.sha(src) == pl.SWDAP_SHA)
diff = [i for i in range(len(src)) if src[i] != new[i]]
ranges = [(at, at + len(bytes.fromhex(n))) for at, _, n in pl.SWDAP_FIX] + [(pl.SWDAP_CALL_AT, pl.SWDAP_CALL_AT + 4), (pl.SWDAP_CODE_AT, 0x262000), (pl.WIDE_AT, pl.WIDE_END), (pl.PARAM_AT, pl.PARAM_END), (pl.FIELD_AT, pl.FIELD_END)] + [(at, at + 4) for at, _, _ in pl.WIDE_FIX]
seg = [i for i in diff if i < 0x1000]     # 程序头里代码段的长度
check('只改了该改的地方', len(src) == len(new) and all(i in seg or any(a <= i < b for a, b in ranges) for i in diff), '%d 字节' % len(diff))
def users(lo, hi):
    """库里有没有地方会用到 lo～hi 这个函数：从外面跳进来的、把它的地址算出来的、存着它地址的"""
    e = Emu([('libswdap.so', src)], 'packed'); base = e.libs[0].base; out = []; page = {}
    rx = [p for p in pl.phdrs(src) if p['type'] == 1 and p['flags'] & 1][0]; code = struct.unpack('<%dI' % (rx['fsz'] // 4), e.rd(base + rx['va'], rx['fsz'] // 4 * 4))
    sx = lambda v, n: v - (1 << n) if v >> (n - 1) else v
    for k, w in enumerate(code):
        a = rx['va'] + 4 * k; t = None
        if w >> 26 & 31 == 5: t = a + 4 * sx(w & 0x3ffffff, 26)                                  # b、bl
        elif w >> 24 == 0x54 or w >> 25 & 63 == 0x1a: t = a + 4 * sx(w >> 5 & 0x7ffff, 19)       # b.cond、cbz、cbnz
        elif w >> 25 & 63 == 0x1b: t = a + 4 * sx(w >> 5 & 0x3fff, 14)                           # tbz、tbnz
        elif w >> 24 & 31 == 16:                                                                 # adr、adrp
            v = sx((w >> 5 & 0x7ffff) << 2 | w >> 29 & 3, 21)
            if w >> 31: page[w & 31] = (a & ~0xfff) + (v << 12)
            else: t = a + v
        elif w >> 22 == 0x244 and (w >> 5 & 31) in page: t = page[w >> 5 & 31] + (w >> 10 & 0xfff)   # add x, x, #低 12 位
        if t is not None and lo <= t < hi and not lo <= a < hi: out.append(hex(a))
    for p in pl.phdrs(src):
        if p['type'] == 1 and p['flags'] & 2:
            d = e.rd(base + p['va'], p['fsz'] // 8 * 8); out += ['数据 ' + hex(p['va'] + 8 * k) for k, v in enumerate(struct.unpack('<%dQ' % (len(d) // 8), d)) if lo <= v - base < hi]
    return out
u = users(pl.FIELD_AT, pl.FIELD_END); check('新代码占用的 dap_cpdp_clear 没有任何地方用到', not u, u[:4])
assert users(0x1bf2ec, 0x1bf2ec + 100), '查法不对：虚拟低音总增益的设置函数明明有人用'
built = sorted(glob.glob(os.path.join(ROOT, 'dist', '*.zip')), key=os.path.getmtime)
if built: check('最近构建的包里是补好的库', zipfile.ZipFile(built[-1]).read(pl.SWDAP) == new, os.path.basename(built[-1]))

print('2. 放 7.1.4 时音量均衡打开的那一刻（毛病 A）')
LOUD = [('vmb', [32]), ('dvle', [1])]     # 调音文件里 volmax-boost=32；音量均衡由 App 或换设备时的参数回调打开
def loud(libs, mask=S714):
    f = start(libs); f.config(mask); f.play(2); f.callback(LOUD); f.play(4)
r = fault(lambda: loud(OLD)); check('原库崩在 virt_chain_process（和 12-15 的日志同一条指令）', r and 'virt_chain_process+0x17a4' in r, r)
for m in (STEREO, S51, S71, S514, S714):
    r = fault(lambda: loud(NEW, m)); check('补好的库 %d 声道' % CH[m], not r, r)

print('3. 换声道数之后的淡入淡出（毛病 B）')
def to714(f): f.play(8); f.off(); f.config(S714); f.device(SPEAKER); f.on(); f.play(8)
def switch(f): f.play(8); f.off(); f.config(S714); f.on(); f.play(6); f.device(BT_A2DP); f.play(8)
def toggle(f): f.play(8); f.config(S714); f.play(4); f.off(); f.play(8); f.on(); f.play(8)
for nm, fn in (('立体声换到 7.1.4', to714), ('7.1.4 时切到蓝牙', switch), ('7.1.4 时关、开音效', toggle)):
    a, b = start(OLD, mode='slack'), start(NEW, mode='slack'); fn(a); fn(b)
    check('原库：%s，写越界' % nm, a.over_blocks and a.first_over == (7680, 38400), '%d 段，首次 %s 字节的缓冲多写 %s 字节' % ((a.over_blocks,) + (a.first_over or (0, 0))))
    check('补好的库：不越界', b.over_blocks == 0)
    r = fault(lambda: fn(start(OLD, mode='packed'))); check('原库：内存一块挨一块时（和手机一样）崩溃', r, r)
    r = fault(lambda: fn(start(NEW, mode='packed'))); check('补好的库：不崩', not r, r)

print('4. 处理实例还没建好（毛病 D）')
def early(libs, mask):
    f = Effect(libs); f.config(mask); f.device(SPEAKER); f.on(); return f
r = fault(lambda: early(OLD, S714)); check('原库：直接以 7.1.4 创建，空指针', r and 'mi2adaptive_virtualizer' in r, r)
r = fault(lambda: early(OLD, STEREO).play()); check('原库：参数回调之前就处理声音，空指针', r and 'dap_cpdp_prepare' in r, r)
for m in (STEREO, S51, S714):
    f = early(NEW, m); n = 960 * CH[m]; inp = array.array('f'); out = array.array('f')
    for k in range(12):
        x = array.array('f', [((k * n + j) * 7919 % 20011) / 20011 - .5 for j in range(n)]); r, d = f.play(data=x.tobytes())[0]; assert r == 0
        inp += x; out += array.array('f', d)
    check('补好的库：%d 声道原样放行（只差 256 帧的正常延迟）' % CH[m], out[8 * n:] == inp[8 * n - 256 * CH[m]:-256 * CH[m]])
params = LOUD + [('mave', [1]), ('beon', [1]), ('beb', [100])]
a = start(NEW); a.config(S714); [a.param(*p) for p in params]; a.commit(); a.off(); a.on()
b = Effect(NEW); b.config(S714); b.device(SPEAKER); [(b.param(*p), b.commit()) for p in params]; b.callback(); b.on()
check('补好的库：先来的参数没有丢，声音和正常顺序逐位相同', a.play(10) == b.play(10))

print('5. 处理声音时拿锁（毛病 C）')
def lock_order(libs, ret):
    e = Emu(libs); ev = []; ctx = e.malloc(0x100); vt = e.malloc(0x100); i, o = e.malloc(16), e.malloc(16)
    fake = e.put(b'\xc0\x03\x5f\xd6'); e.wr(ctx, struct.pack('<Q', vt)); e.wr(vt + 0x40, struct.pack('<Q', fake)); h = e.put(struct.pack('<QQ', 0, ctx))
    e.stubs['pthread_mutex_lock'] = lambda s: ev.append(('锁', s.arg(0) - ctx)) or 0
    e.stubs['pthread_mutex_unlock'] = lambda s: ev.append(('放', s.arg(0) - ctx)) or 0
    def proc(uc, a, s, u):
        ev.append(('处理', [e.arg(k) for k in range(3)] == [ctx, i, o])); [uc.reg_write(X[k], 0xdead0000 + k) for k in range(1, 18)]; uc.reg_write(X[0], ret)
    e.uc.hook_add(4, proc, begin=fake, end=fake)      # 4 = UC_HOOK_CODE
    for k in range(19, 29): e.uc.reg_write(X[k], 0x1111 * k)
    r = e.call(e.libs[0].base + PROCESS_ADDR, h, i, o)
    return ev, r == ret and all(e.uc.reg_read(X[k]) == 0x1111 * k for k in range(19, 29)) and e.uc.reg_read(UC_ARM64_REG_SP) == e.sp0
for ret in (0, 0xffffffda):
    check('原库不拿锁；补好的库：锁、处理、放（返回值 %d，寄存器和栈都还原）' % s32(ret), lock_order(OLD, ret) == ([('处理', True)], True)
          and lock_order(NEW, ret) == ([('锁', 8), ('处理', True), ('放', 8)], True))

print('6. 正常情况下输出和原库逐位相同')
def listen(f, *steps):
    out = []
    for s in steps: out += f.play(s) if isinstance(s, int) else s(f) or []
    return hashlib.sha256(repr([(r, hashlib.sha256(d).digest()) for r, d in out]).encode()).hexdigest()
lev = lambda on: lambda f: [f.param('dvle', [on]), f.commit()] and None
cfg = lambda m, rate=48000: lambda f: f.config(m, rate)
for nm, steps in (('立体声，开关音量均衡', (6, lev(1), 6, lev(0), 6)), ('立体声 → 7.1.4 → 立体声', (6, cfg(S714), 6, cfg(STEREO), 6)), ('5.1，音量均衡', (3, cfg(S51), lev(1), 8)),
                  ('7.1.4 切蓝牙、关开音效', (6, cfg(S714), 4, lambda f: f.device(BT_A2DP), 8, lambda f: f.off(), 8, lambda f: f.on(), 8)), ('44.1 / 96 kHz', (4, cfg(STEREO, 44100), 6, cfg(STEREO, 96000), 6)),
                  ('不同长度', tuple((lambda n: lambda f: f.play(frames=n))(n) for n in (192, 480, 960, 1920, 1024, 17)))):
    check(nm, listen(start(OLD, mode='slack'), *steps) == listen(start(NEW, mode='slack'), *steps))

secs = float(sys.argv[1]) if len(sys.argv) > 1 else 20
print('7. 随机操作 %g 秒' % secs)
rnd = random.Random(1); n = blocks = 0; t0 = time.time(); err = None
R = lambda a, b: lambda: [rnd.randint(a, b)]
PARAMS = {'dvle': R(0, 1), 'dvla': R(0, 10), 'vmb': R(0, 192), 'mave': R(0, 1), 'beon': R(0, 1), 'beb': R(0, 384), 'deon': R(0, 1), 'dea': R(0, 16), 'ngon': R(0, 1), 'vol': R(-2080, 480), 'preg': R(-2080, 480),
          'pstg': R(-2080, 480), 'ieon': R(0, 1), 'iea': R(0, 16), 'aoon': R(0, 1), 'plb': R(0, 192), 'dsb': R(0, 96), 'vbm': R(0, 3), 'aron': R(0, 1), 'arod': R(0, 192), 'dom': lambda: rnd.choice([[1, 1, 0], [0, 1, 0], [0, 0, 0]]),
          'vssd': lambda: [rnd.choice([4, 32, 64] + list(range(100, 116)) + list(range(120, 124)) + list(range(132, 136)))], 'dfsa': R(5, 30), 'vbog': R(-480, 0)}
some = lambda: [(k, PARAMS[k]()) for k in sorted(rnd.sample(list(PARAMS), rnd.randint(1, 8)))]
while time.time() - t0 < secs and not err:
    n += 1; f = Effect(NEW); hist = []
    def do(name, *a): hist.append((name,) + a); return getattr(f, name)(*a)
    try:
        do('config', rnd.choice(list(CH))); do('device', SPEAKER)
        if rnd.random() < .75: do('callback', some())
        do('on')
        for _ in range(60):
            r = rnd.random()
            if r < .14: do('config', rnd.choice([STEREO, S714, S714] + list(CH)), rnd.choice([48000, 48000, 44100]))
            elif r < .20: do('off')
            elif r < .28: do('on')
            elif r < .35: do('device', rnd.choice([2, 4, 8, 0x80, 0x4000, 0x4000000]))
            elif r < .43: do('callback', some())
            elif r < .45: do('reset'); f.e.props['debug.mio.dolby.field'] = rnd.randint(1, 9)
            elif r < .47: do('release'); do('create'); do('config', rnd.choice([STEREO, S714])); do('device', SPEAKER); do('on')
            else: k = rnd.randint(1, 4); do('play', k, rnd.choice([960, 960, 960, 192, 480, 240, 1920, 1024, 17])); blocks += k
    except Fault as x: err = '%s\n     最近的操作：%s' % (x, hist[-6:])
check('%d 组操作、%d 段声音，没有内存错误' % (n, blocks), not err, err)
print('通过 %d，失败 %d' % (ok, bad)); sys.exit(bool(bad))
