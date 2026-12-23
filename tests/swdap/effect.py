"""像 AIDL 外壳 libswdapaidl.so 那样使用 libswdap.so：create_effect → command → process。

外壳只发 SET_CONFIG / RESET / ENABLE / DISABLE / SET_PARAM / GET_PARAM，加上本模块补的 SET_DEVICE（patch/hook.c），
没有 INIT；配置里的 frameCount 一直是 0；输出声道照抄输入；处理时输入输出是同一块缓冲。
处理实例要等杜比管理服务第一次参数回调（vbon=2）才建好，这里用 callback() 代替那次回调。
"""
import array, random, struct
from arm64 import Emu, X

STEREO, S51, S71, S512, S514, S714 = 3, 0x3f, 0x63f, 0xc003f, 0x2d03f, 0x2d63f
SPEAKER, BT_A2DP = 0x2, 0x80
CH = {m: bin(m).count('1') for m in (STEREO, S51, S71, S512, S514, S714)}
DEFAULT = 0x40000000
UUID = struct.pack('<IHHH6B', 0x9d4921da, 0x8225, 0x4f29, 0xaefa, 0x39, 0x53, 0x7a, 0x04, 0xbc, 0xaa)
EFFECT_LIB_SYM = 'AELI'          # audio_effect_library_t：+0x18 创建，+0x20 释放
PROCESS_ADDR = 0x136924          # DlbEffect::effectProcess
_r = random.Random(5)
NOISE = array.array('f', [_r.uniform(-1, 1) for _ in range(12 * 4096)]).tobytes()
tag = lambda t: struct.unpack('<I', t.ljust(4, '\0').encode())[0]
s32 = lambda v: struct.unpack('<i', struct.pack('<I', v & 0xffffffff))[0]


class Effect:
    def __init__(self, libs, mode='fence'):
        e = self.e = Emu(libs, mode); e.props['persist.vendor.dolby.loglevel'] = 0
        self.locks = {}; self.over_blocks = 0; self.first_over = None
        for n in e.stub_at:
            if '4IDms13tryGetService' in n: e.stubs[n] = lambda s: s.wr(s.uc.reg_read(X[8]), bytes(8))   # 没有管理服务
        e.stubs['pthread_mutex_lock'] = lambda s: self._lock(1)
        e.stubs['pthread_mutex_unlock'] = lambda s: self._lock(-1)
        self.uuid = e.put(UUID); self.create()

    def _lock(self, d):
        a = self.e.arg(0); self.locks[a] = self.locks.get(a, 0) + d; return 0

    def create(self):
        e = self.e; p = e.malloc(8); assert e.call(e.u64(e.sym(EFFECT_LIB_SYM) + 0x18), self.uuid, 0, 13, p) == 0; self.h = e.u64(p)

    def release(self):
        self.e.call(self.e.u64(self.e.sym(EFFECT_LIB_SYM) + 0x20), self.h)

    @property
    def ctx(self): return self.e.u64(self.h + 8)

    def command(self, code, data=b'', reply=True):
        e = self.e; d = e.put(data or bytes(4)); z = e.put(struct.pack('<I', 4)); r = e.put(bytes(4))
        ret = e.call(e.u64(e.u64(self.h) + 8), self.h, code, len(data), d if data else 0, z if reply else 0, r if reply else 0)
        st = e.u32(r); [e.free(p) for p in (d, z, r)]; assert ret == 0 and st == 0, (code, ret, st)

    def config(self, mask, rate=48000):
        one = lambda access: struct.pack('<QQII24sBBHI', 0, 0, rate, mask, bytes(24), 5, access, 0x1f, 0)
        self.ch = CH[mask]; self.command(1, one(1) + one(0))
    def reset(self): self.command(2, reply=False)
    def on(self): self.command(3)
    def off(self): self.command(4)
    def device(self, d): self.command(9, struct.pack('<I', d), False)

    # ---- 参数：EffectDap 虚表 0x50 记下、0x60 下发有变化的 ----
    def param(self, name, v):
        e = self.e; o = e.u64(self.ctx + 0x30); a = e.put(struct.pack('<%di' % len(v), *v))
        e.call(e.u64(e.u64(o) + 0x50), o, DEFAULT, tag(name), a, len(v)); e.free(a)
    def commit(self):
        e = self.e; o = e.u64(self.ctx + 0x30); e.call(e.u64(e.u64(o) + 0x60), o, DEFAULT)
    def callback(self, params=()):
        """杜比管理服务的参数回调：调音文件里虚拟低音是 2 型，第一次会建出处理实例"""
        for k, v in params: self.param(k, v)
        self.param('vbon', [2]); self.commit()

    def play(self, n=1, frames=960, data=None):
        """处理 n 段声音，返回每段的 (返回值, 输出)"""
        e = self.e; out = []
        for _ in range(n):
            sz = frames * self.ch * 4; b = e.malloc(sz, 4); e.wr(b, (data or NOISE)[:sz])
            i = e.put(struct.pack('<QQ', frames, b)); o = e.put(struct.pack('<QQ', frames, b))
            r = e.call(e.u64(e.u64(self.h)), self.h, i, o); out.append((s32(r), e.rd(b, sz))); [e.free(p) for p in (b, i, o)]
            assert self.locks.get(self.ctx + 8, 0) == 0, '处理完锁没放'
            if e.mode == 'slack':
                ov = e.overflows(); self.over_blocks += bool(ov); self.first_over = self.first_over or (ov[0] if ov else None)
        return out


def start(libs, mask=STEREO, mode='fence', params=()):
    """手机上的正常顺序：创建、配置、告知设备（连上管理服务）、参数回调、打开"""
    f = Effect(libs, mode); f.config(mask); f.device(SPEAKER); f.callback(params); f.on(); return f
