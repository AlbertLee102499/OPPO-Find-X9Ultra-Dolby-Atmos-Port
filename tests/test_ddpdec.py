"""检查 E-AC3 解码器该出几个声道。用法：python3 test_ddpdec.py

不需要手机：用模拟器运行真正的 libcodec2_soft_ddpdec_dolby.so 和 libdeccfg_dolby.so
（取自 dist/ 里最近构建的包，先跑 build.py；对照用原包里没改过的那份）。
跑的是解码器自己的三段代码：initDecoder 里记下“最多几个声道”、process 每帧开头检查这个数有没有变、
setPcmOutChannels 定下输出声道数。不解码音频。依赖：pip install unicorn
"""
import glob, os, struct, sys, zipfile
HERE = os.path.dirname(os.path.abspath(__file__)); ROOT = os.path.dirname(HERE)
sys.dont_write_bytecode = True
sys.path[:0] = [os.path.join(HERE, 'swdap'), os.path.join(ROOT, 'patch')]
import patch_libs as pl
from arm64 import *

D = 'system/system_ext/lib64/'; DDP, CFG = 'libcodec2_soft_ddpdec_dolby.so', 'libdeccfg_dolby.so'
built = max(glob.glob(os.path.join(ROOT, 'dist', 'dolby_x9ultra-*.zip')), key=os.path.getmtime)
OLD = zipfile.ZipFile(pl.SRC).read(D + 'dolbyaidl/' + DDP); NEW = zipfile.ZipFile(built).read(D + DDP); DEC = zipfile.ZipFile(built).read(D + CFG)
INIT, INIT_END, FRAME, FRAME_END = 0x2ac49c, 0x2ac4e4, 0x2acb40, 0x2acb90
MASK = {2: 0x3, 6: 0x3f, 12: 0x2d63f}
ok = bad = 0
def check(name, cond, note=''):
    global ok, bad
    ok += bool(cond); bad += not cond; print('  %s %s%s' % ('通过' if cond else '失败', name, '：' + str(note) if note else ''), flush=True)

class Decoder:
    def __init__(self, lib, marker):
        e = self.e = Emu([(DDP, lib), (CFG, DEC)]); self.b = e.libs[0].base; self.asked = 0; self.marker = marker
        e.stubs['__android_log_print'] = lambda q: 0
        e.stubs['__system_property_get'] = self.prop
        self.cfg = e.malloc(0x400); e.wr(self.cfg, bytes(0x400))
        e.call(e.sym('_ZN5dolby16DdpDynamicConfigC1Ev'), self.cfg)
        self.this, self.box, self.ddp, self.par = [e.put(bytes(n)) for n in (0x400, 0x400, 0x68, 16)]
        for at, v in ((0x138, self.box), (0x158, self.ddp), (0x1a8, self.cfg)): e.wr(self.this + at, struct.pack('<Q', v))
        e.wr(self.box + 0x390, struct.pack('<Q', self.par)); e.wr(self.this + 0x1c8, struct.pack('<i', -1)); e.wr(self.this + 0x1a1, b'\1')
        e.wr(self.ddp + 0x48, struct.pack('<ii', -1, -1))
    def prop(self, q):
        self.asked += 1; assert q.cstr(q.arg(0)) == 'debug.mio.dolby.spat'
        v = (self.marker or '').encode(); q.wr(q.arg(1), v + b'\0'); return len(v)
    def run(self, a, b, reg, val, x8=0):
        uc = self.e.uc; uc.reg_write(UC_ARM64_REG_SP, self.e.sp0); uc.reg_write(X[reg], val); uc.reg_write(X[8], x8)
        keep = [uc.reg_read(X[i]) for i in range(19, 30)]; self.e.err = None
        uc.emu_start(self.b + a, self.b + b); assert not self.e.err, self.e.err
        assert uc.reg_read(UC_ARM64_REG_SP) == self.e.sp0
        now = [uc.reg_read(X[i]) for i in range(19, 30)]; self.kept = [i + 19 for i in range(11) if now[i] != keep[i]]
    def want(self, n): self.e.wr(self.par + 8, struct.pack('<i', n))
    def init(self, n): self.want(n); self.run(INIT, INIT_END, 19, self.this, self.box); return self.out()
    def frame(self): self.run(FRAME, FRAME_END, 20, self.this)
    def out(self):
        e = self.e; e.call(e.sym('_ZN7android12C2SoftDdpDec17setPcmOutChannelsEv'), self.this)
        n, m = e.u32(self.ddp + 0x4c), e.u32(self.this + 0x178); assert m == MASK.get(n), (n, hex(m)); return n
    def kind(self): return self.e.u32(self.cfg + 0x70)      # 1 = 双声道并由解码器自己做环绕

print('1. 原来的解码器')
d = Decoder(OLD, '0'); check('没提要求（系统播放器）：2 声道，自己做环绕', (d.init(-1), d.kind()) == (2, 1))
d = Decoder(OLD, '0'); r = d.init(99); check('说“最多 99”（Apple Music、TIDAL）：没有空间音频也给 12 声道', r == 12 and d.kind() != 1, (r, d.kind()))
print('2. 改好的解码器（%s）' % os.path.basename(built))
for m, t in (('0', '没有空间音频'), ('3', '扬声器在做空间音频')):
    for n in (99, 12, 8, 6):
        d = Decoder(NEW, m); r = d.init(n); check('%s，说“最多 %d”：和没提要求一样' % (t, n), (r, d.kind()) == (2, 1) and not d.kept, (r, d.kind()))
for m, t in (('1', '耳机空间音频开着'), ('2', '耳机空间音频正在处理'), (None, '标记没设（FIX_SPAT=0）'), ('00', '标记不认识')):
    for n, w in ((99, 12), (6, 6)):
        d = Decoder(NEW, m); r = d.init(n); o = Decoder(OLD, m); check('%s，说“最多 %d”：照旧 %d 声道' % (t, n, w), r == w == o.init(n) and d.kind() == o.kind())
for n in (-1, 2):
    d = Decoder(NEW, '0'); r = d.init(n); o = Decoder(OLD, '0'); check('说 %d：不看标记，和原来一样' % n, r == o.init(n) == 2 and d.kind() == o.kind() and d.asked == 0)
d = Decoder(NEW, '0'); d.init(99); k = d.asked
for _ in range(50): d.frame()
check('之后每一帧都不再看标记，声道数不变', d.asked == k and d.out() == 2)
d.marker = '2'; d.frame(); check('播放中连上耳机：这首不变，免得播放器炸音', d.out() == 2)
d.want(12); d.frame(); check('播放器中途重新提要求：按当时的情况给', d.out() == 12 and d.asked == k + 1)
d = Decoder(NEW, '2'); d.init(99); d.marker = '0'; d.frame(); check('播放中断开耳机：这首不变', d.out() == 12)
print('合计：通过 %d，失败 %d' % (ok, bad)); sys.exit(bad > 0)
