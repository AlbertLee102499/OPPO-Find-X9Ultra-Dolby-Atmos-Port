"""检查戴耳机、空间音频开着时的杜比核心。用法：python3 test_spatial.py [内存检查的秒数，默认 60]

这时杜比夹在系统的 7.1.4 混音和空间音频之间：双声道歌曲只占左右两个声道，多声道歌曲占满，
Hi-Res 模式下采样率可能是 96 / 192 kHz。不需要手机：在模拟器里运行打过补丁的真实核心。
依赖：pip install unicorn numpy scipy capstone
"""
import os, random, struct, sys, time
from concurrent.futures import ProcessPoolExecutor
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, HERE); sys.dont_write_bytecode = True
import numpy as np
from scipy.signal import resample_poly
from test_wide import *
import test_leveler as TL
import effect
from arm64 import Fault

RATES = (48000, 96000, 192000)
ON = DOM['耳机'](1)                                   # 虚拟沉浸音频开着：最容易改坏多声道的情况


def core(mask, rate, over=(), mode='packed'):
    f = Effect(NEW, mode); f.config(mask, rate); f.device(BT_A2DP); d = dict(Tuning(XML).params(2, '耳机')); d.update(over)
    for k, v in d.items(): f.param(k, v)
    f.commit(); f.on(); return f


def play_all(f, x, rate):
    """处理一整段（每块 20 毫秒），返回 (输出, 返回值的集合)"""
    e = f.e; ch = x.shape[1]; fr = rate // 50; sz = fr * ch * 4; n = len(x) // fr; out = np.empty((n * fr, ch), np.float32); data = x.astype('<f4').tobytes(); rs = set()
    b = e.malloc(sz, 16); i, o = (e.put(struct.pack('<QQ', fr, b)) for _ in (0, 1)); proc = e.u64(e.u64(f.h))
    for k in range(n):
        e.wr(b, data[k * sz:(k + 1) * sz]); rs.add(s32(e.call(proc, f.h, i, o))); out[k * fr:(k + 1) * fr] = np.frombuffer(e.rd(b, sz), '<f4').reshape(-1, ch)
    return out, rs


def level(job):
    """音乐只放在左右两个声道：响度变化多少、别的声道多响（dB）"""
    mask, rate, k = job; f = core(mask, rate, dict(dvle=[0]) if k is None else TL.new(k, 2, '耳机'))
    m = music(9, -32); m = m if rate == FS else resample_poly(m, rate // FS, 1, axis=0); x = np.zeros((len(m), CH[mask]), np.float32); x[:, :2] = m[:, :2]
    y, rs = play_all(f, x, rate); n = len(y) // 3; p = lambda v: 10 * np.log10((v[-n:].astype(float) ** 2).mean() + 1e-20)
    return p(y[:, :2]) - p(x[:len(y), :2]), p(y[:, 2:]) if CH[mask] > 2 else -200, rs


def tone(job):
    """一项调音对五个频段的改变（dB）。put：音乐放在哪几个声道，(0, 1) 是左右，(2,) 是中置"""
    mask, put, over = job; off = dict(dvle=[0], beon=[0], deon=[0], ieon=[0], geon=[0]); m = music(3, -24); r = []
    for d in (off, dict(off, **over)):
        x = np.zeros((len(m), CH[mask]), np.float32); x[:, put] = m[:, :len(put)]; f, p = welch(play_all(core(mask, FS, d), x, FS)[0][-2 * FS:, put[0]].astype(float), FS, nperseg=8192)
        r.append([10 * np.log10(p[(f >= a) & (f < b)].sum() + 1e-20) for a, b in ((40, 120), (120, 400), (400, 1500), (1500, 5000), (5000, 12000))])
    return [q - p for p, q in zip(*r)]


def clean(mask):
    """响度平衡开到最大：很响的歌最高冲到多少；1 kHz 单音（-6 dBFS）的谐波失真（dB）；60 Hz 加 1 kHz 时低音给 1 kHz 带来的杂音（互调，dB）"""
    def go(x):
        f = core(mask, FS, TL.new(4, 2, '耳机')); w = np.zeros((len(x), CH[mask]), np.float32); w[:, :2] = x; return play_all(f, w, FS)[0][:, :2]
    n = FS * 2; t = np.arange(FS * 4) / FS; sp = lambda y: np.abs(np.fft.rfft(y[-n:, 0].astype(float) * np.hanning(n))) / (n / 4); at = lambda v, q: v[2 * q - 3:2 * q + 4].max()
    one = sp(go(np.repeat((.5 * np.sin(2 * np.pi * 1000 * t))[:, None], 2, 1))); two = sp(go(np.repeat((.35 * np.sin(2 * np.pi * 60 * t) + .15 * np.sin(2 * np.pi * 1000 * t))[:, None], 2, 1)))
    db = lambda v, ref: 10 * np.log10((np.array(v) ** 2).sum() / ref ** 2 + 1e-20)
    return np.abs(go(music(5, -9))).max(), db([at(one, 1000 * k) for k in range(2, 9)], at(one, 1000)), db([at(two, 1000 + k * 60) for k in (-3, -2, -1, 1, 2, 3)], at(two, 1000))


def split(job):
    """7.1.4 每个声道一个频率（低音声道除外）：自己变了多少、串到别的声道的最响有多响（dB）"""
    rate, code = job; f = core(S714, rate, dict(dom=ON, vssd=[code])); fr = rate // 50; t = np.arange(fr * 60) / rate; use = [c for c in range(12) if c != 3]
    x = np.zeros((len(t), 12), np.float32)
    for c in use: x[:, c] = .02 * np.sin(2 * np.pi * (300 + 100 * c) * t)
    y, rs = play_all(f, x, rate); y = y[-fr * 20:]; s = np.abs(np.fft.rfft(y * np.hanning(len(y))[:, None], axis=0)) / (len(y) / 4) / .02; own, leak = [], []
    for c in use: k = round((300 + 100 * c) * len(y) / rate); v = 20 * np.log10(s[k - 2:k + 3].max(0) + 1e-9); own.append(v[c]); leak.append(np.delete(v, c).max())
    return max(map(abs, own)), max(leak), rs


def back(switch):
    """双声道放着歌 → 空间音频打开（系统把同一个杜比搬到 7.1.4 上）→ 关掉，看声场扩展还起不起作用。switch=False 是一直双声道。
    顺便在 7.1.4 时像模块页面那样问一次核心"""
    f = Effect(NEW, 'packed'); e = f.e; lines = []; asked = []
    def log(s):
        g = lambda k: s.arg(k) if k < 8 else s.u64(s.uc.reg_read(UC_ARM64_REG_SP) + 8 * (k - 8))
        if s.cstr(s.arg(1)) == 'DolbyField': fmt = s.cstr(s.arg(2)); lines.append(fmt.replace('%u', '%d') % tuple(s32(g(3 + i)) for i in range(fmt.count('%'))))
        return 0
    e.stubs['__android_log_print'] = log; f.config(STEREO, FS); f.device(BT_A2DP); d = dict(Tuning(XML).params(2, '耳机')); d.update(dom=DOM['耳机'](0), vssd=[HP(3)])
    for k, v in d.items(): f.param(k, v)
    f.commit(); f.on(); m = music(5, -20); play_all(f, m[:FS * 2], FS)
    if switch:
        w = np.zeros((FS, 12), np.float32); w[:, :2] = m[:FS, :2]; f.config(S714, FS); f.on(); play_all(f, w, FS)
        lines.clear(); e.props['debug.mio.dolby.field'] = 7; play_all(f, w[:960], FS); asked = list(lines); f.config(STEREO, FS); f.on()
    y, rs = play_all(f, m, FS); return side(y), rs, asked


def fuzz(job):
    """随机切换声道数、采样率、块大小和参数，盯住每一次内存访问"""
    sec, seed = job; rnd = random.Random(seed); effect.NOISE = np.random.default_rng(5).uniform(-1, 1, 12 * 15360).astype('<f4').tobytes(); end = time.time() + sec; rounds = blocks = 0; R = lambda a, b: lambda: [rnd.randint(a, b)]
    P = {'dvle': R(0, 1), 'dvla': R(0, 10), 'vmb': R(0, 192), 'beon': R(0, 1), 'beb': R(0, 384), 'deon': R(0, 1), 'dea': R(0, 16), 'ngon': R(0, 1), 'ieon': R(0, 1), 'iea': R(0, 16), 'aoon': R(0, 1), 'aron': R(0, 1),
         'dom': lambda: DOM['耳机'](rnd.randint(0, 1)), 'vssd': lambda: [rnd.choice([4, 32] + list(range(120, 132)))]}
    some = lambda: [(k, P[k]()) for k in sorted(rnd.sample(list(P), rnd.randint(1, 8)))]
    while time.time() < end:
        rounds += 1; f = Effect(NEW); last = []
        def do(name, *a): last.append((name,) + a); return getattr(f, name)(*a)
        try:
            do('config', STEREO, 48000); do('device', BT_A2DP); do('callback', some()); do('on'); do('play', 2)
            for _ in range(25):
                r = rnd.random()
                if r < .25: do('config', rnd.choice([S714, S714, S714, S514, S512, STEREO]), rnd.choice([48000, 96000, 96000, 192000, 192000, 44100, 88200, 176400]))
                elif r < .31: do('off')
                elif r < .40: do('on')
                elif r < .46: do('device', rnd.choice([SPEAKER, BT_A2DP]))
                elif r < .56: do('callback', some())
                else: k = rnd.randint(1, 3); do('play', k, rnd.choice([960, 1920, 3840, 7680, 1024, 2048, 4096, 256, 17, 15360])); blocks += k
        except (Fault, AssertionError) as x: return rounds, blocks, '%s；最近 %s' % (x, last[-6:])
    return rounds, blocks, None


def main():
    sec = int(sys.argv[1]) if len(sys.argv) > 1 else 60; T = __import__('test_wide'); check = T.check
    K = {'关': None, '适中': 2, '最大': 4}; L = {(m, r, n): (m, r, k) for m, r in [(STEREO, 48000)] + [(S714, r) for r in RATES] for n, k in K.items() if r == 48000 or n != '适中'}
    geq = list(dict(Tuning(XML).params(2, '耳机'))['gebs']); geq[21:] = [int(-160 + 320 * k / 19) for k in range(20)]
    N = {'低音增强': dict(beon=[1], beb=[192]), '智能均衡器': dict(ieon=[1], iea=[10]), '图形均衡器': dict(geon=[1], gebs=geq), '对白增强': dict(deon=[1], dea=[10])}; W = {(m, p, n): (m, p, d) for n, d in N.items() for m, p in ((STEREO, (0, 1)), (S714, (0, 1)), (S714, (2,))) if len(p) > 1 or n == '对白增强'}
    S = [(48000, 4), (48000, HP(3)), (48000, HP(0, 1)), (48000, HP(3, 2)), (96000, HP(3, 2)), (192000, HP(3, 2))]
    with ProcessPoolExecutor(2) as ex:
        a = ex.map(level, L.values()); b = ex.map(split, S); c = ex.map(back, (False, True)); g = ex.map(clean, (STEREO, S714)); d = ex.map(fuzz, [(sec / 2, k) for k in (11, 12, 13, 14)])
        w = ex.map(tone, W.values()); lv = dict(zip(L, a)); tn = dict(zip(W, w)); sp = dict(zip(S, b)); bk = list(c); cl = list(g); fz = list(d)
    print('1. 双声道歌曲：响度平衡（音乐只在左右声道，响度变化 dB：%s）' % ' / '.join(K)); ref = [lv[STEREO, 48000, n][0] for n in K]; show = lambda v: ' / '.join('%+.1f' % q for q in v)
    check('双声道：适中、最大都明显更响', ref[1] - ref[0] > 3 and ref[2] - ref[1] > 3, show(ref))
    for r in RATES:
        use = [n for n in K if (S714, r, n) in lv]; v = [lv[S714, r, n] for n in use]; g = [q[0] for q in v]
        check('7.1.4，%d kHz：和双声道一样，差不到 0.5 dB' % (r // 1000), max(abs(p - q) for p, q in zip(g, [lv[STEREO, 48000, n][0] for n in use])) < .5 and all(q[2] == {0} for q in v), show(g))
        check('      没有声音的声道还是静音', max(q[1] for q in v) < -80, '%.0f dB' % max(q[1] for q in v))
    (p0, h0, i0), (p1, h1, i1) = cl
    check('开到最大也不破音：很响的歌不超过满幅', p1 <= 1 and p1 < p0 * 1.03, '最高 %.3f，双声道 %.3f' % (p1, p0))
    check('      单音的失真、低音对别的音的影响，都不比双声道大', h1 < max(h0 + 3, -60) and i1 < max(i0 + 3, -50), '%.0f dB、%.0f dB；双声道 %.0f dB、%.0f dB' % (h1, i1, h0, i0))
    for n in N:
        s, w, *mid = [tn[k] for k in W if k[2] == n]; near = max(abs(p - q) for p, q in zip(s, w)) < .5
        if mid: check(n + '：7.1.4 里只管中置声道，双声道歌曲不受影响（App 里有提示）', max(map(abs, w)) < .05 and max(s) > 2 and max(mid[0]) > 2, '左右 %s；中置 %s；双声道 %s' % (show(w), show(mid[0]), show(s)))
        else: check(n + '：和双声道一样', near and max(map(abs, s)) > 2, '五个频段 %s；双声道 %s' % (show(w), show(s)))
    print('2. 7.1.4 的歌：虚拟沉浸音频、声场扩展、空间风格不会改坏各个声道')
    for (r, code), (own, leak, rs) in sp.items(): check('%d kHz，编号 %d：各声道音量变化不到 1.5 dB，互相不串' % (r // 1000, code), own < 1.5 and leak < -80 and rs == {0}, '%.1f dB；串音 %.0f dB' % (own, leak))
    print('3. 空间音频打开再关掉'); (s0, r0, _), (s1, r1, asked) = bk
    check('回到双声道后，声场扩展重新起作用，和没切换过一样', abs(s0[0] - s1[0]) < .3 and r0 == r1 == {0}, '侧边 %.1f dB，没切换过 %.1f dB' % (s1[0], s0[0]))
    check('空间音频开着时，模块页面能从核心的回应里认出来', len(asked) == 1 and asked[0].startswith('play code=123 out=1 fs=48000 ch=12 '), asked)
    print('4. 内存：随机切换声道数、采样率（到 192 kHz）、块大小和参数')
    check('没有越界', not any(x[2] for x in fz), '%d 轮，%d 块%s' % (sum(x[0] for x in fz), sum(x[1] for x in fz), ''.join('\n      ' + x[2] for x in fz if x[2])))
    print('合计：通过 %d，失败 %d' % (T.ok, T.bad)); sys.exit(bool(T.bad))


if __name__ == '__main__': main()
