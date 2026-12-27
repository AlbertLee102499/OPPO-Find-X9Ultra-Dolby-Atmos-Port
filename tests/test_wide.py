"""检查声场扩展和虚拟低音（patch/swdap_wide.S、patch/swdap_field.c，patch_libs.py 的“补丁 4”）。用法：python3 test_wide.py

不需要手机：在模拟器里运行真实的杜比核心，和没打这个补丁的比。依赖：pip install unicorn numpy scipy capstone
"""
import os, sys, zipfile
from concurrent.futures import ProcessPoolExecutor
HERE = os.path.dirname(os.path.abspath(__file__)); ROOT = os.path.dirname(HERE)
sys.dont_write_bytecode = True
sys.path[:0] = [os.path.join(HERE, 'swdap'), os.path.join(ROOT, 'patch'), ROOT]
import numpy as np
from scipy.signal import butter, sosfilt, welch
import patch_libs as pl
from dax import *
from effect import *
from arm64 import UC_ARM64_REG_SP

SRC = zipfile.ZipFile(pl.SRC); XML = SRC.read('system/vendor/etc/dolby/dax-default.xml')
LIB = SRC.read(pl.SWDAP); STORE = SRC.read('system/vendor/lib64/soundfx/libdapparamstorage.so')
CODE = open(os.path.join(ROOT, 'patch', 'out', 'swdap.bin'), 'rb').read()
def before():
    keep, pl.patch_wide = pl.patch_wide, lambda *a: None
    try: return pl.patch_swdap(LIB, CODE)
    finally: pl.patch_wide = keep
OLD, NEW = [[('libswdap.so', b), ('libdapparamstorage.so', STORE)] for b in (before(), pl.patch_swdap(LIB, CODE))]
# 杜比服务打开环绕时发的输出模式：扬声器带调音文件里的混音矩阵，耳机不带
MIX = [0,2,16384,16384, 1,4,16384,0,0,16384, 10,12,16384,0,0,16384,11583,11583,8192,8192,16384,0,0,16384,
       11,16,16384,0,0,16384,11583,11583,8192,8192,16384,0,0,16384,16384,0,0,16384, 6,16,16384,0,0,16384,11583,11583,8192,8192,16384,0,0,16384,16384,0,0,16384]
DOM = {'扬声器': lambda on: [on, 0, 1] + MIX, '耳机': lambda on: [on, 1, 2]}
SPK = lambda width, bass=0: 100 + width * 4 + bass
HP = lambda width, style=0: 120 + style * 4 + width     # style：0 标准，1 清澈，2 房间
XTC = lambda bass=0: 132 + bass

def make(new, out, virt, over=(), scene=2):
    f = Effect(NEW if new else OLD, 'packed'); f.config(STEREO, FS); f.device(OUTPUTS[out][2]); d = dict(Tuning(XML).params(scene, out)); d.update(dom=DOM[out](virt), vssd=[4]); d.update(over)
    for k, v in d.items(): f.param(k, v)
    f.commit(); f.on(); return f
def later(f, v): f.param('vssd', [v]); f.commit()

def play(job):
    new, out, virt, over, sig, seq = job; f = make(new, out, virt, over); ys = []
    for v, x in zip(seq, np.array_split(sig, len(seq))):
        if v is not None: later(f, v)
        ys.append(run(f, x[:len(x) // 960 * 960]))
    return np.concatenate(ys)
def side(y):
    y = y[-3 * FS:]; f, m = welch(y.mean(1), FS, nperseg=8192); s = welch((y[:, 0] - y[:, 1]) / 2, FS, nperseg=8192)[1]; b = (f > 500) & (f < 8000)
    return 10 * np.log10(s[b].sum() / m[b].sum()), 10 * np.log10(m[(f > 30) & (f < 90)].sum())
def tone(f, sec=3, amp=.1, fs=FS): t = np.arange(int(sec * fs)) / fs; return np.repeat((amp * np.sin(2 * np.pi * f * t))[:, None], 2, 1).astype(np.float32)
def harm(y, f, fs=FS):
    """手机喇叭放得出的那几次谐波（170 Hz～1 kHz）加起来有多响"""
    n = 2 * fs; s = np.abs(np.fft.rfft(y[-n:].mean(1) * np.hanning(n))) / (n / 4)
    return 10 * np.log10(sum(s[2 * f * k - 2:2 * f * k + 3].max() ** 2 for k in range(2, 24) if 170 <= f * k <= 1000) + 1e-20)
def spec(y): n = 2 * FS; return np.arange(FS + 1) / 2, np.abs(np.fft.rfft(y[-n:].mean(1) * np.hanning(n))) / (n / 4)
def rest(y):
    """520 Hz～3 kHz 的谐波（听起来就是刺耳、破音）比 170～520 Hz 的弱多少"""
    f, s = spec(y); e = lambda a, b: (s[(f >= a) & (f < b)] ** 2).sum(); return 10 * np.log10(e(520, 3000) / e(170, 520))
def junk(y, *notes):
    """两个低音同时响：不是任何一个音的整数倍的杂音，比整数倍的强多少（150 Hz～1.5 kHz）"""
    f, s = spec(y); w = (f > 150) & (f < 1500); good = np.zeros(len(s), bool)
    for q in notes:
        for k in range(1, 60): i = round(2 * q * k); good[max(0, i - 3):i + 4] = True
    return 10 * np.log10((s[w & ~good] ** 2).sum() / (s[w & good] ** 2).sum())
PHONE = butter(2, 320, 'high', fs=FS, output='sos')       # 手机喇叭低频放不出来的粗略模型
def louder(y, x):
    """手机喇叭放出来以后，加进去的那部分比歌本身响多少"""
    p = lambda v: (sosfilt(PHONE, v.mean(1))[FS:] ** 2).mean(); return 10 * np.log10(p(y - x) / p(x))
def spiky(y, x):
    """加进去的部分在 50 毫秒里峰值比有效值高多少，取较响的一半的中位数。削波得到的谐波是一下一下的尖脉冲，会高到 9 dB 以上"""
    d = sosfilt(PHONE, (y - x).mean(1)); n = FS // 20; d = d[:len(d) // n * n].reshape(-1, n); r = np.sqrt((d ** 2).mean(1)); k = r > np.median(r); return 20 * np.log10(np.median(np.abs(d[k]).max(1) / r[k]))
# 几种低音：很低的合成贝斯、808 的长低音、贝斯音阶、带泛音的合成贝斯，都加底鼓和铺底的和声，每拍换一个音
LINES = {'很低的合成贝斯（39～65 Hz）': ((38.9, 51.9, 58.3, 65.4), (1, .1, .03)), '808（41～49 Hz）': ((43.7, 43.7, 49, 41.2), (1, .08)), '贝斯（55～82 Hz）': ((55, 65.4, 73.4, 82.4), (1, .55, .3, .16, .09)), '高一点的贝斯（73～110 Hz）': ((82.4, 98, 110, 73.4), (1, .3, .12))}
def song(line, loudness=-14, sec=5):
    notes, parts = LINES[line]; n = int(sec * FS); beat = int(.6 * FS); t = np.arange(beat) / FS; low = np.zeros(n + beat)
    kick = np.sin(2 * np.pi * np.cumsum(48 + 110 * np.exp(-t * 45)) / FS) * np.exp(-t * 11)
    for k, i in enumerate(range(0, n, beat)):
        env = np.minimum(1, t * 200) * np.exp(-t * 2.2) * np.minimum(1, (.6 - t) * 60)
        low[i:i + beat] += .9 * env * sum(a * np.sin(2 * np.pi * notes[k % 4] * (j + 1) * t + j) for j, a in enumerate(parts)) + (.9 * kick if k % 2 == 0 else 0)
    pad = sosfilt(butter(2, 180, 'high', fs=FS, output='sos'), music(sec, -20), axis=0); y = pad / np.sqrt((pad ** 2).mean()) * .17 + .42 * low[:n, None]
    return np.clip(y * 10 ** ((loudness - lufs(y)) / 20), -1, 1).astype(np.float32)
def band(y, a=150, b=450): f, p = welch(y[-3 * FS:].mean(1), FS, nperseg=8192); return 10 * np.log10(p[(f >= a) & (f < b)].sum())
QUIET = 10 ** (-20 / 20)
def noise(sec=4): return (np.random.default_rng(1).standard_normal((int(sec * FS), 2)) * .02).astype(np.float32)
FLAT = {k: [0] for k in ('dvle', 'aron', 'beon', 'deon', 'ieon', 'geon', 'vbm', 'aoon', 'vmb', 'rsse', 'bmde', 'arde')}
def ears(y, x):
    """横拿、正对着听时，左喇叭这一路的声音到左耳比到右耳响多少（300 Hz～6 kHz），还有居中的声音音色变了多少（1/3 倍频程起伏）。
    用 patch/xtc_design.py 的几何模型，不是真人数据；真人数据的验收见 CHANGELOG"""
    import xtc_design as xd
    from scipy.signal import csd
    x, y = x[:len(y)].astype(float), y.astype(float); c = np.fft.irfft(np.fft.rfft(x.sum(1)).conj() * np.fft.rfft(y.sum(1))); d = int(np.argmax(abs(c[:9600]))); a, b = x[9600:-d], y[9600 + d:]
    k = dict(fs=FS, nperseg=2048, noverlap=1024); H = np.array([[csd(a[:, i], b[:, o], **k)[1] / csd(a[:, i], a[:, i], **k)[1] for i in (0, 1)] for o in (0, 1)]).transpose(2, 0, 1)
    C = xd.plant(); E = C @ H; w = (xd.W >= 300) & (xd.W < 6000); p = lambda v: (abs(v[w]) ** 2 / xd.W[w]).sum(); e, z = E[:, 0].sum(1), C[:, 0].sum(1)
    q = [10 * np.log10((abs(e[k]) ** 2).mean() / (abs(z[k]) ** 2).mean()) for k in ((xd.W >= f / 1.12) & (xd.W <= f * 1.12) for f in np.geomspace(300, 8000, 24))]
    return 10 * np.log10(p(E[:, 0, 0]) / p(E[:, 1, 0])), np.std(q)
def periodic(same, sec=6):
    """1 秒一个周期的平谱噪声；右声道是左声道错开半秒，一次就能把两路分开量。same：两边一样（人声的位置）"""
    s = np.exp(1j * np.random.default_rng(7).uniform(0, 2 * np.pi, FS // 2 + 1)); s[0] = 0; s[-1] = 1; x = np.fft.irfft(s, FS); x *= .03 / np.sqrt((x ** 2).mean())
    return np.stack([np.tile(x, sec), np.tile(x if same else np.roll(x, FS // 2), sec)], 1).astype(np.float32)
def impulse(y):
    """左声源的脉冲响应：(半秒, 左耳/右耳)"""
    s = np.fft.rfft(periodic(True, 1)[:, 0]); s[0] = 1; return np.fft.irfft(np.fft.rfft(y[-3 * FS:].reshape(3, FS, 2).mean(0), axis=0) / s[:, None], FS, axis=0)[:FS // 2]
def room(y):
    """左右耳差（400 Hz～6 kHz），3～80 毫秒的回声占多少，都是 dB"""
    h = impulse(y); p = np.argmax(np.abs(h[:, 0])); e = (h ** 2).sum(1); H = np.abs(np.fft.rfft(h, FS, axis=0)[400:6000]) ** 2; H = H.sum(0)
    return 10 * np.log10(H[0] / H[1]), 10 * np.log10(e[p + 144:p + 3840].sum() / e.sum())
def voice(y, ref):
    """居中的声音音色变了多少：200 Hz～10 kHz 每 1/3 倍频程和不开环绕比，最高和最低差多少 dB"""
    s = lambda v: np.abs(np.fft.rfft(impulse(v)[:, 0], FS)) ** 2; a, b = s(y), s(ref); q = [10 * np.log10(a[int(f / 1.12):int(f * 1.12)].sum() / b[int(f / 1.12):int(f * 1.12)].sum()) for f in 200 * 2 ** (np.arange(18) / 3)]; return max(q) - min(q)
PAIRS = ((39, 65.5), (41, 73.5), (50, 82))                # 鼓和贝斯同时响

ok = bad = 0
def check(name, cond, note=''):
    global ok, bad
    ok += bool(cond); bad += not cond; print('  %s %s%s' % ('通过' if cond else '失败', name, '：' + str(note) if note else ''), flush=True)

def main():
    m = music(5, -14); loud = music(4, -7); L = {}
    J = L.setdefault
    for out in OUTPUTS:
        for virt in (0, 1):
            J(('同', out, virt, 0), (0, out, virt, {}, m, [None])); J(('同', out, virt, 1), (1, out, virt, {}, m, [None])); J(('同', out, virt, 2), (1, out, virt, {}, m, [32, 64]))
    for w in range(4): J(('外放宽', w), (1, '扬声器', 1, {'vssd': [SPK(w)]}, m, [None]))
    J('外放后改', (1, '扬声器', 1, {}, m, [None, SPK(3)])); J('外放改回', (1, '扬声器', 1, {}, music(10, -14), [SPK(3), SPK(0)])); J('外放不改', (0, '扬声器', 1, {}, music(10, -14), [None, None]))
    for w in range(4):
        J(('外放不开环绕宽', w), (1, '扬声器', 0, {'vssd': [SPK(w)]}, m, [None]))
        J(('耳机宽', w), (1, '耳机', 0, {'vssd': [HP(w)]}, m, [None])); J(('耳机环绕宽', w), (1, '耳机', 1, {'vssd': [HP(w)]}, m, [None]))
    J('耳机改回', (1, '耳机', 0, {}, m, [HP(3), HP(0)])); J('耳机不改', (0, '耳机', 0, {}, m, [None, None]))
    J('耳机响', (1, '耳机', 0, {'vssd': [HP(3)]}, loud, [None])); J('耳机响原', (0, '耳机', 0, {}, loud, [None]))
    for f in (45, 60, 80, 110):
        for b in (None, 0, 1, 2, 3): J(('低音', b, f), (1, '扬声器', 0, {'vbm': [0 if b is None else 3], 'vssd': [SPK(0, b or 0)]}, tone(f), [None]))
    for b in (0, 2): J(('低音轻', b), (1, '扬声器', 0, {'vssd': [SPK(0, b)]}, tone(60, amp=.005), [None]))
    for s in LINES:
        for v in (1, QUIET):
            for b in range(4): J((s, v, b), (1, '扬声器', 0, {'vssd': [SPK(0, b)]}, (song(s) * v).astype(np.float32), [None]))
    for s in list(LINES)[:1]:
        for b in (0, 3): J((s, '宽', b), (1, '扬声器', 1, {'vssd': [SPK(3, b)]}, song(s), [None]))
    for q in PAIRS:
        for b in (1, 3): J(('一起', q, b), (1, '扬声器', 0, {'vssd': [SPK(0, b)]}, tone(q[0]) + tone(q[1]), [None]))
    J('低音先后', (1, '扬声器', 0, {}, tone(60), [None, SPK(0, 3)])); J('低音改回', (1, '扬声器', 0, {}, tone(60, 6), [SPK(0, 3), SPK(0, 0)])); J('低音不改', (0, '扬声器', 0, {}, tone(60, 6), [None, None]))
    J('低音换档', (1, '扬声器', 0, {}, tone(60), [SPK(0, 1), SPK(0, 3), SPK(0, 1)])); J('低音关着', (1, '扬声器', 0, {'vbm': [0], 'vssd': [SPK(0)]}, tone(60), [None])); J('低音关着原', (0, '扬声器', 0, {'vbm': [0]}, tone(60), [None]))
    for k, v, c in (('不处理', 0, 100), ('宽', 1, SPK(2)), ('横屏', 0, XTC()), ('让开', 1, XTC()), ('环绕', 1, 100)): J(('分离', k), (1, '扬声器', v, {**FLAT, 'vssd': [c]}, noise(), [None]))
    side1 = tone(700); side1[:, 1] = 0
    J('横屏换', (1, '扬声器', 0, {}, side1, [100, XTC(), 100])); J('横屏稳', (1, '扬声器', 0, {'vssd': [XTC()]}, side1, [None]))
    J('横屏退', (1, '扬声器', 0, {}, music(6, -14), [XTC(), 100])); J('横屏没开', (1, '扬声器', 0, {'vssd': [100]}, music(6, -14), [None]))
    for c in (100, XTC(), XTC(3), SPK(0, 3)): J(('横屏响', c), (1, '扬声器', 0, {'vssd': [c]}, song(list(LINES)[0], -9), [None]))
    for z in range(3):
        J(('风格', z), (1, '耳机', 1, {'vssd': [HP(0, z)]}, periodic(False), [None])); J(('风格人声', z), (1, '耳机', 1, {'vssd': [HP(0, z)]}, periodic(True), [None]))
        J(('风格歌', z), (1, '耳机', 1, {'vssd': [HP(0, z)]}, loud, [None])); J(('风格宽', z), (1, '耳机', 1, {'vssd': [HP(3, z)]}, m, [None])); J(('风格不开', z), (1, '耳机', 0, {'vssd': [HP(3, z)]}, m, [None]))
    J('风格人声关', (0, '耳机', 0, {}, periodic(True), [None])); J('风格原', (0, '耳机', 1, {}, periodic(False), [None]))
    J('风格换', (1, '耳机', 1, {}, tone(700, 6), [HP(0), HP(0, 1), HP(0, 2), HP(0)])); J('风格不换', (1, '耳机', 1, {}, tone(700, 6), [None]))
    J('风格改回', (1, '耳机', 1, {}, music(8, -14), [HP(0, 2), HP(0)])); J('风格没改', (0, '耳机', 1, {}, music(8, -14), [None, None])); J('风格外放', (1, '扬声器', 1, {}, m, [HP(0, 2), 4])); J('外放没设', (1, '扬声器', 1, {}, m, [100, 100]))
    J('耳机低音', (1, '耳机', 0, {'vssd': [HP(0)]}, tone(60), [None])); J('耳机低音原', (0, '耳机', 0, {}, tone(60), [None]))
    J('单声道', (1, '耳机', 0, {'vssd': [HP(3)]}, tone(1000), [None])); J('切换', (1, '耳机', 0, {}, tone(1000), [HP(0), HP(3), HP(0)]))
    with ProcessPoolExecutor(2) as ex: r = dict(zip(L, ex.map(play, L.values())))

    print('1. 不用新档位：和没打补丁的逐位相同')
    for out in OUTPUTS:
        for v in (0, 1): check('%s，环绕%s' % (out, '开' if v else '关'), all((r['同', out, v, 0] == r['同', out, v, i]).all() for i in (1, 2)))
    print('2. 外放声场（500 Hz–8 kHz 侧边声音比中间，dB）')
    s = [side(r['外放宽', w])[0] for w in range(4)]; check('每档都更宽，至少差 2 dB', all(b - a > 2 for a, b in zip(s, s[1:])), ' / '.join('%.1f' % x for x in s))
    q = [side(r['外放不开环绕宽', w])[0] for w in range(4)]; check('不开虚拟环绕也有效，每档至少差 1 dB', all(b - a > 1 for a, b in zip(q, q[1:])), ' / '.join('%.1f' % x for x in q))
    check('标准档就是原厂', (r['外放宽', 0] == r['同', '扬声器', 1, 0]).all())
    check('播放中改，立即生效', abs(side(np.tile(r['外放后改'][-FS:], (3, 1)))[0] - s[3]) < .8)
    d = np.abs(r['外放改回'][-FS:] - r['外放不改'][-FS:]).max(); check('改回标准档：回到原样', d < .02, '最大差 %.4f' % d)
    print('3. 耳机声场')
    for k in ('耳机宽', '耳机环绕宽'):
        q = [side(r[k, w]) for w in range(4)]; check(k + '：每档都更宽，至少差 1 dB', all(b[0] - a[0] > 1 for a, b in zip(q, q[1:])), ' / '.join('%.1f' % x[0] for x in q))
        check(k + '：90 Hz 以下低音基本不变', all(abs(x[1] - q[0][1]) < .8 for x in q), ' / '.join('%.1f' % (x[1] - q[0][1]) for x in q))
        print('      响度变化 %s dB' % ' / '.join('%.1f' % (lufs(r[k, w]) - lufs(r[k, 0])) for w in range(4)))
    check('关掉的档位和原样逐位相同', (r['耳机宽', 0] == r['同', '耳机', 0, 0]).all())
    check('改回去：和原样逐位相同', (r['耳机改回'][-FS:] == r['耳机不改'][-FS:]).all())
    a, b = np.abs(r['耳机响']).max(), np.abs(r['耳机响原']).max(); check('很响的歌：峰值不比原来高多少', a < b * 1.03, '%.3f，原来 %.3f' % (a, b))
    x = r['切换'][FS // 2:, 0]; j = np.abs(np.diff(x, 2)); check('播放中换档没有咔哒声', j.max() < 1.3 * np.median(np.sort(j)[-FS // 20:]), '%.5f' % j.max())
    print('   空间风格（标准 / 清澈 / 房间）')
    q = [room(r['风格', z]) for z in range(3)]; w = [voice(r['风格人声', z], r['风格人声关']) for z in range(3)]
    check('标准：和没打补丁的逐位相同', (r['风格', 0] == r['风格原']).all())
    check('清澈：回声少 5 dB 以上，左右分得不比标准差', q[1][1] < q[0][1] - 5 and q[1][0] > q[0][0] - .5, '回声 %s；左右耳差 %s dB' % tuple(' / '.join('%.1f' % x[k] for x in q) for k in (1, 0)))
    check('清澈：居中的人声音色不变（起伏 2 dB 以内）', w[1] < 2, ' / '.join('%.1f' % x for x in w))
    check('房间：回声多 5 dB 以上', q[2][1] > q[0][1] + 5)
    v = [lufs(r['风格歌', z]) for z in range(3)]; k = [np.abs(r['风格歌', z]).max() for z in range(3)]; check('很响的歌：响度差不到 1.5 dB，不超过满幅', max(v) - min(v) < 1.5 and max(k) <= 1, '%s LUFS；峰值 %s' % (' / '.join('%.1f' % x for x in v), ' / '.join('%.2f' % x for x in k)))
    check('不开虚拟环绕：风格不影响声音，逐位相同', all((r['风格不开', z] == r['风格不开', 0]).all() for z in (1, 2)))
    check('宽度和风格可以一起用', all(side(r['风格宽', z])[0] > side(r['风格宽', 0])[0] - 4 and (r['风格宽', z] != r['风格宽', 0]).any() for z in (1, 2)), ' / '.join('%.1f' % side(r['风格宽', z])[0] for z in range(3)))
    a, b = [np.abs(np.diff(r[k][FS // 2:], 2, axis=0)).max() for k in ('风格换', '风格不换')]; check('播放中换风格没有咔哒声', a < 1.6 * b, '%.5f，平时 %.5f' % (a, b))
    d = np.abs(r['风格改回'][-FS:] - r['风格没改'][-FS:]).max(); check('换回标准：回到原样', d < 2e-3, '最大差 %.6f' % d)
    check('换到外放：没有影响', (r['风格外放'][-FS:] == r['外放没设'][-FS:]).all())
    print('4. 虚拟低音（170 Hz～1 kHz 的谐波，dB；关 / 原厂 / 较强 / 强 / 最强）')
    for f in (45, 60, 80, 110):
        h = [harm(r['低音', b, f], f) for b in (None, 0, 1, 2, 3)]; check('%d Hz：较强比原厂多 5 dB 以上，后面每档再多 2 dB 以上' % f, h[0] < -90 and h[2] - h[1] > 5 and h[3] - h[2] > 2 and h[4] - h[3] > 2, ' / '.join('%.0f' % x for x in h))
    x = [harm(r['低音', b, 60], 60) for b in (0, 2)]; q = [harm(r['低音轻', b], 60) for b in (0, 2)]; check('音量开得很小时一样有效', q[1] - q[0] > x[1] - x[0] - 3, '多 %.0f dB，正常音量多 %.0f dB' % (q[1] - q[0], x[1] - x[0]))
    print('   不破音（1.7.0-pma120.4 除了“听得出区别”，下面每一项都不合格）')
    q = [rest(r['低音', b, f]) for f in (45, 60, 80, 110) for b in (1, 2, 3)]; check('没有 520 Hz 以上的谐波：弱 40 dB 以上', max(q) < -40, '最差 %.0f dB' % max(q))
    q = [junk(r['一起', p, b], *p) for p in PAIRS for b in (1, 3)]; check('鼓和贝斯同时响：不属于任何一个音的杂音，比正常的谐波弱 3 dB 以上', max(q) < -3, ' / '.join('%.0f' % x for x in q))
    for s in LINES:
        for v, k in ((1, '音量开满'), (QUIET, '音量小 20 dB')):
            y = [r[s, v, b] for b in range(4)]; q = [louder(x, y[0]) for x in y[1:]]; g = [band(x) - band(y[0]) for x in y[1:]]; e = max(abs(band(x, 520, 1200) - band(y[0], 520, 1200)) for x in y[1:]); c = max(spiky(x, y[0]) for x in y[1:])
            check('%s，%s：加的部分不盖过歌（最多 -5 / -2 / +1 dB），520 Hz 以上不变，没有尖脉冲' % (s, k), q[0] < -5 and q[1] < -2 and q[2] < 1 and e < .25 and c < 7.5, '%s；变化 %.1f dB；%.1f dB' % (' / '.join('%.1f' % x for x in q), e, c))
            check('      听得出区别：150～450 Hz 比原厂多 1.2 dB 以上，每档再多 1 dB 以上', g[0] > 1.2 and g[1] - g[0] > 1 and g[2] - g[1] > 1, ' / '.join('%+.1f' % x for x in g))
    s = list(LINES)[0]; x, y = r[s, '宽', 0], r[s, '宽', 3]; q = louder(y, x), abs(band(y, 520, 1200) - band(x, 520, 1200)), spiky(y, x); check('声场扩展开到最宽、虚拟环绕开着时也一样', q[0] < 1 and q[1] < .25 and q[2] < 7.5, '%.1f dB；%.1f dB；%.1f dB' % q)
    check('播放中改强度，立即生效', abs(harm(np.tile(r['低音先后'][-FS:], (2, 1)), 60) - harm(r['低音', 3, 60], 60)) < .5)
    d = np.abs(r['低音改回'][-FS:] - r['低音不改'][-FS:]).max(); check('改回原厂：回到原样', d < 1e-4, '最大差 %.6f' % d)
    x = r['低音换档'][FS // 2:, 0]; j = np.abs(np.diff(x, 2)); k = np.abs(np.diff(r['低音', 3, 60][FS:, 0], 2)); check('播放中换档没有咔哒声', j.max() < 1.3 * k.max(), '%.5f，最强档平时 %.5f' % (j.max(), k.max()))
    check('开关关着、耳机：和原来逐位相同', (r['低音关着'] == r['低音关着原']).all() and (r['耳机低音'] == r['耳机低音原']).all())
    print('   横屏环绕（串扰消除）')
    x = noise(); q = {k: ears(r['分离', k], x) for k in ('不处理', '宽', '横屏', '环绕')}; n = lambda k: '%.1f' % q[k][0]
    check('左右耳分离比虚拟环绕“宽”高 1.5 dB 以上', q['横屏'][0] > q['宽'][0] + 1.5, '不处理 %s，虚拟环绕标准 %s，宽 %s，横屏环绕 %s' % tuple(map(n, ('不处理', '环绕', '宽', '横屏'))))
    check('居中的声音音色不变', q['横屏'][1] < .5, '起伏 %.1f dB，虚拟环绕“宽” %.1f dB' % (q['横屏'][1], q['宽'][1]))
    check('杜比虚拟环绕开着时让开，逐位相同', (r['分离', '让开'] == r['分离', '环绕']).all())
    a, b = [np.abs(np.diff(r[k][FS // 4:], 2, axis=0)).max() for k in ('横屏换', '横屏稳')]; check('播放中开关没有咔哒声', a < 1.6 * b, '%.5f，平时 %.5f' % (a, b))
    d = np.abs(r['横屏退'][-FS:] - r['横屏没开'][-FS:]).max(); check('关掉：回到原样', d < 1e-3, '最大差 %.6f' % d)
    a, b = r['横屏响', 100], r['横屏响', XTC()]; check('很响的歌：响度差不到 1 dB，不超过满幅', abs(lufs(b) - lufs(a)) < 1 and np.abs(b).max() <= 1, '%+.1f dB' % (lufs(b) - lufs(a)))
    a, b = [band(r['横屏响', c + 3]) - band(r['横屏响', c]) for c in (100, XTC())]; check('和虚拟低音一起开，低音效果不变', abs(a - b) < .5, '%.1f / %.1f' % (a, b))
    print('5. 多声道、换声道、换采样率')
    for mask in (S51, S714):
        f = Effect(NEW, 'packed'); f.config(mask); f.device(SPEAKER); f.callback([('vssd', [HP(3)]), ('vbm', [3])]); f.on(); f.play(4); f.config(STEREO); f.play(4); later(f, SPK(3, 3)); f.config(mask); f.play(4)
        check('%d 声道和双声道来回换，不出错' % CH[mask], True)
    def raw(mask, rate, code, put, f0=60):
        """指定声道放 60 Hz，量输出前两个声道的谐波"""
        n = CH[mask]; t = np.arange(3 * rate) / rate; x = np.zeros((len(t), n), '<f4'); x[:, put] = (.1 * np.sin(2 * np.pi * f0 * t))[:, None]; f = Effect(NEW, 'packed'); f.config(mask, rate); f.device(SPEAKER)
        f.callback([('vssd', [code]), ('vbm', [0]), ('dom', DOM['扬声器'](0))]); f.on(); k = 1920 if rate > 48000 else 960; out = [np.frombuffer(f.play(1, k, x[i:i + k].tobytes())[0][1], '<f4').reshape(k, n)[:, :2] for i in range(0, len(x) // k * k, k)]
        return harm(np.concatenate(out), f0, rate)
    a = raw(STEREO, 48000, SPK(0, 3), [0, 1])
    q = [raw(STEREO, v, SPK(0, 3), [0, 1]) for v in (44100, 96000)]; check('44.1 / 96 kHz 和 48 kHz 一样', all(abs(x - a) < 1.5 for x in q), '%.0f；%s' % (a, ' / '.join('%.0f' % x for x in q)))
    q = [raw(S51, 48000, SPK(0, b), [3]) for b in (0, 3)]; check('5.1：只在低音声道里的低音也能变出来', q[1] - q[0] > 30, '%.0f → %.0f' % tuple(q))
    print('诊断日志（模块页面从这里读核心的实际状态）')
    f = Effect(NEW, 'packed'); e = f.e; lines = []
    def log(s):
        g = lambda k: s.arg(k) if k < 8 else s.u64(s.uc.reg_read(UC_ARM64_REG_SP) + 8 * (k - 8))
        if s.cstr(s.arg(1)) == 'DolbyField':
            fmt = s.cstr(s.arg(2)); lines.append(fmt.replace('%u', '%d') % tuple(s32(g(3 + i)) for i in range(fmt.count('%'))))
        return 0
    e.stubs['__android_log_print'] = log; f.config(STEREO); f.device(SPEAKER); f.callback([('vssd', [4]), ('vbm', [3]), ('dom', DOM['扬声器'](0))]); f.on(); f.play(150); quiet = list(lines)
    later(f, SPK(3, 3)); x = tone(60, 2.1); [f.play(1, 960, x[i:i + 960].tobytes()) for i in range(0, 960 * 104, 960)]; two = list(lines); e.props['debug.mio.dolby.field'] = 7; f.play(1, 960, x[:960].tobytes()); asked = list(lines); f.play(3, 960, x[:960].tobytes())
    check('没设过时不写；收到设置写一行，播放满 2 秒写一行', not quiet and two[0] == 'set code=115' and len(two) == 2 and two[1].startswith('play code=115 out=0 fs=48000 ch=2 vbm=3 low='), (quiet, two))
    check('模块页面一问，下一段声音就回一行，只回一行', len(asked) == 3 and asked[2].startswith('play code=115 ') and len(lines) == 3, asked[2:])
    lines.clear(); later(f, HP(1, 2)); check('耳机风格也写进日志', lines == ['set code=129'], lines)
    v = dict(x.split('=') for x in asked[2].split()[1:]); check('写的音量对得上', abs(int(v['low']) + 23) <= 3 and -45 < int(v['add']) < -30 and int(v['song']) < -40, v)
    ui = open(os.path.join(ROOT, 'module/webui.sh'), encoding='utf-8').read(); check('webui.sh 认得这种格式', all('%s=*)' % k in ui for k in ('code', 'out', 'low', 'add', 'song')) and "'^play '" in ui and 'debug.mio.dolby.field' in ui)
    print('6. App 的命令 → 真实的杜比服务 → 核心')
    from service import Adapter, Service
    from test_leveler import smali_bytes
    from build_app import PORT_SETTER_ID
    svc = Service(SRC.read('system/vendor/lib64/libdlbdsservice.so'))
    for name, pid, v, port, who in (('虚拟低音', 112, 1, 0, 0), ('扬声器宽度 + 低音强度', 113, SPK(3, 3), 0, 0), ('耳机宽度 + 空间风格', 113, HP(3, 2), 3, 1)):
        num, data = smali_bytes(PORT_SETTER_ID, [None, pid, v, 2, port]); got = svc.send(data); check('%s只写给%s' % (name, ('扬声器', '耳机')[who]), num == 5 and got == [(2, who, pid, [v])], got)
    got = svc.send(struct.pack('<5i', 0x1000000, 1, 2, 111, 0)); check('服务自己会把低音增强抄给虚拟低音（所以要再写一遍）', {g[2] for g in got} == {111, 112}, got)
    for name in pl.SERVICE_FIX:
        raw = SRC.read(name); short = name.split('/')[-1]
        old, new = Adapter(raw), Adapter(pl.patch_service(name, raw))
        check(short + '：没补的会把 113 号改写成 hvrc（1.7.0-pma120.2 没效果的原因）', old.send(2, 0, 113, SPK(3, 3)) == [(2, '全部', 'hvrc', SPK(3, 3))], old.got)
        a, b, c = new.send(2, 0, 113, SPK(3, 3)), new.send(2, 1, 113, HP(3)), new.send(2, 0, 112, 1)
        check(short + '：补好后按输出送到核心的 vssd', a == [(2, 0, 'vssd', SPK(3, 3))] and b == [(2, 1, 'vssd', HP(3))] and c == [(2, 0, 'vbm', 1)], (a, b, c))
    e = svc.e; lo, hi = struct.unpack('<2i', e.rd(svc.l.base + 0x20400, 8)); check('113 号参数服务收得下这些值', lo <= 4 and hi >= XTC(3), (lo, hi))
    java = open(os.path.join(ROOT, 'app/src/org/lunaris/dolby/fix/SoundField.java'), encoding='utf-8').read(); t = Tuning(XML)
    on = [t.endpoint(p, 'speaker')[1].find('virtual-bass-process-enable').get('value') == 'true' for p in range(8)]
    check('虚拟低音的出厂值和调音文件一致', 'BASS_SCENES = 3;' in java and 'BASS_LEVELS = 4;' in java and on == [True] * 3 + [False] * 5, on)
    check('原值和调音文件一致', all(int(x.find('data').find('virtualizer-front-speaker-angle').get('value')) == 18 for x in t.root.iter('tuning') if x.get('endpoint_type') == 'speaker'))
    print('通过 %d，失败 %d' % (ok, bad)); sys.exit(bad > 0)

if __name__ == '__main__': main()
