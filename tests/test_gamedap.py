"""检查游戏杜比音效有没有按当前设备渲染。用法：python3 test_gamedap.py

不需要手机：用模拟器运行真正的杜比游戏音效核心 libswgdp.so，并让补好的外壳 libswgdpaidl.so
（取自 dist/ 里最近构建的包，先跑 build.py）把设备转告给它，看出来的声音是扬声器的还是耳机的。
依赖：pip install unicorn
"""
import array, glob, os, random, struct, sys, zipfile
HERE = os.path.dirname(os.path.abspath(__file__)); ROOT = os.path.dirname(HERE)
sys.dont_write_bytecode = True
sys.path[:0] = [os.path.join(HERE, 'swdap'), os.path.join(ROOT, 'patch')]
import patch_libs as pl, effect
from effect import *

z = zipfile.ZipFile(pl.SRC); G = os.path.join(ROOT, 'stock', 'gamedap')
rd = lambda n: open(os.path.join(G, n), 'rb').read()
built = max(glob.glob(os.path.join(ROOT, 'dist', 'dolby_x9ultra-*.zip')), key=os.path.getmtime)
NEW = zipfile.ZipFile(built).read('system/vendor/lib64/soundfx/libswgdpaidl.so')
effect.UUID = struct.pack('<IHHH6B', 0x3783c334, 0xd3a0, 0x4d13, 0x874f, 0x00, 0x32, 0xe5, 0xfb, 0x80, 0xe2)
CORE = [('libswgdp.so', rd('libswgamedap.so')), ('libspatializerparamstorage.so', rd('libspatializerparamstorage.so')),
        ('libdapparamstorage.so', z.read('system/vendor/lib64/soundfx/libdapparamstorage.so'))]
VT, SLOT, DEVICE = pl.VTABLE_POINT, pl.SLOT, 0x45468   # DEVICE：build.py 的 GDP_DEVICE
ok = bad = 0
def check(name, cond, note=''):
    global ok, bad
    ok += bool(cond); bad += not cond; print('  %s %s%s' % ('通过' if cond else '失败', name, '：' + str(note) if note else ''), flush=True)

class Game(effect.Effect):
    """照 libgameextimpl.so 和 AudioFlinger 的顺序：创建、INIT、5.1.2 进双声道出、打开"""
    def __init__(self, shell):
        self.warn = []; super().__init__(CORE + [('libswgdpaidl.so', shell)])
        one = lambda m, a: struct.pack('<QQII24sBBHI', 0, 0, 48000, m, bytes(24), 5, a, 0x1f, 0)
        self.command(0); self.command(1, one(S512, 1) + one(STEREO, 0)); self.on()
    def create(self):
        s = self.e.stubs; s['__android_log_is_loggable_len'] = lambda q: 0
        s['__android_log_print'] = lambda q: self.warn.append(q.cstr(q.arg(2))) or 0
        super().create()
    def tell(self, kind, conn=''):
        """系统告诉外壳换设备：调外壳虚表里 setOutputDevice 那一格"""
        e = self.e; base = e.libs[-1].base; ctx = e.put(bytes(0x300))
        e.wr(ctx, struct.pack('<Q', base + VT)); e.wr(ctx + 0x1e0, struct.pack('<Q', self.h))
        # 外壳原来的“记下来”要用到 C++ 容器，这里不关心，换成直接返回
        e.wr(base + pl.OLD_TARGET, struct.pack('<I', 0xd65f03c0))
        d = e.put(struct.pack('<ii24s', kind, 0, bytes([len(conn) * 2]) + conn.encode())); v = e.put(struct.pack('<QQQ', d, d + 32, d + 32))
        e.call(e.u64(base + SLOT), ctx, v)
    def noise(self, blocks=16, only=None):
        e = self.e; r = random.Random(3); out = b''
        for _ in range(blocks):
            a = array.array('f', [.2 * r.uniform(-1, 1) if only is None or k % 8 == only else 0. for k in range(480 * 8)])
            b, o = e.put(a.tobytes()), e.malloc(480 * 8, 4)
            i, j = e.put(struct.pack('<QQ', 480, b)), e.put(struct.pack('<QQ', 480, o))
            assert e.call(e.u64(e.u64(self.h)), self.h, i, j) == 0
            out += e.rd(o, 480 * 8); [e.free(p) for p in (b, o, i, j)]
        return out

SPK, HEADSET, HP = (140,), (137, 'bt-a2dp'), (136, 'analog')
def play(shell, *dev, **kw):
    g = Game(shell); [g.tell(*d) for d in dev]; return g.noise(**kw), g
direct = {}
for d in (0, 0x2, 0x8, 0x80):
    g = Game(NEW); d and g.device(d); direct[d] = g.noise()
print('1. 杜比游戏音效核心')
check('没告诉设备时自己当成有线耳机（逐位相同）', direct[0] == direct[8])
check('扬声器和耳机是两种渲染', direct[2] != direct[8])
g = Game(NEW); g.device(2); c = array.array('f', g.noise(only=2)); check('扬声器：中置两边一样', c[0::2] == c[1::2] and any(c))
print('2. 外壳转告设备')
e = Game(NEW).e
check('包里的外壳：换设备那一格指向转告代码', e.u64(e.libs[-1].base + SLOT) - e.libs[-1].base == DEVICE, os.path.basename(built))
o, g = play(NEW, SPK); check('告诉外壳“扬声器”：核心按扬声器渲染', o == direct[2] and not any('not configured' in w for w in g.warn))
o, g = play(NEW, HEADSET); check('告诉外壳“蓝牙耳机”：核心按耳机渲染', o == direct[0x80])
o, g = play(NEW, HP); check('告诉外壳“有线耳机”：和以前的声音逐位相同', o == direct[0])
g = Game(NEW); g.tell(*HEADSET); g.noise(4); g.tell(*SPK); a = g.noise(24)[-480 * 8 * 8:]
h = Game(NEW); h.tell(*SPK); h.noise(4); b = h.noise(24)[-480 * 8 * 8:]
x, y = array.array('f', a), array.array('f', b); err = max(abs(p - q) for p, q in zip(x, y))
check('玩到一半拔掉耳机：跟着换成扬声器', err < 0.02, '和一直用扬声器的最大差 %.4f' % err)
print('合计：通过 %d，失败 %d' % (ok, bad)); sys.exit(bad > 0)
