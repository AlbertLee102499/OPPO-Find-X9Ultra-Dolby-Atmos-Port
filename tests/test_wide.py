"""检查声场扩展和虚拟低音强度（patch/swdap_wide.S，patch_libs.py 的“补丁 4”）。用法：python3 test_wide.py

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
HP = lambda width: 120 + width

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
def bassy(x): y = x + 3 * sosfilt(butter(2, 150, fs=FS, output='sos'), x, axis=0); return (y * 10 ** ((-14 - lufs(y)) / 20)).astype(np.float32)
def band(y): f, p = welch(y[-3 * FS:].mean(1), FS, nperseg=8192); return 10 * np.log10(p[(f >= 200) & (f < 400)].sum())
def tone(f, sec=3): t = np.arange(int(sec * FS)) / FS; return np.repeat((.1 * np.sin(2 * np.pi * f * t))[:, None], 2, 1).astype(np.float32)
def harm(y, f):
    n = 2 * FS; s = np.abs(np.fft.rfft(y[-n:].mean(1) * np.hanning(n))) / (n / 4)
    return 10 * np.log10(sum(s[2 * f * k - 2:2 * f * k + 3].max() ** 2 for k in (2, 3, 4)) + 1e-20)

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
    J('单声道', (1, '耳机', 0, {'vssd': [HP(3)]}, tone(1000), [None])); J('切换', (1, '耳机', 0, {}, tone(1000), [HP(0), HP(3), HP(0)]))
    for b in (None, 0, 1, 2):
        for f in (80, 120): J(('低音', b, f), (1, '扬声器', 0, {'vbm': [0 if b is None else 3], 'vssd': [SPK(0, b or 0)]}, tone(f), [None]))
    for b in (None, 0, 1, 2): J(('低音歌', b), (1, '扬声器', 0, {'vbm': [0 if b is None else 3], 'vssd': [SPK(0, b or 0)]}, bassy(m), [None]))
    J('低音先后', (1, '扬声器', 0, {'vbm': [3]}, tone(80), [None, SPK(0, 2)]))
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
    print('4. 虚拟低音（2～4 次谐波，dB）')
    for f in (80, 120):
        h = [harm(r['低音', b, f], f) for b in (None, 0, 1, 2)]; check('%d Hz：关 / 原厂 / 加强 / 最强，一档比一档多' % f, h[0] < -90 and h[1] - h[0] > 40 and h[2] - h[1] > 8 and h[3] - h[2] > 2, ' / '.join('%.1f' % x for x in h))
    check('播放中改强度，立即生效', abs(harm(np.tile(r['低音先后'][-FS:], (2, 1)), 80) - harm(r['低音', 2, 80], 80)) < .5)
    b = [band(r['低音歌', k]) for k in (None, 0, 1, 2)]; check('低音重的歌：谐波所在的 200～400 Hz，加强多 2 dB 以上，最强再多 2 dB 以上', b[2] - b[1] > 2 and b[3] - b[2] > 2, ' / '.join('%.1f' % (x - b[0]) for x in b))
    print('5. 多声道和换声道')
    for mask in (S51, S714):
        f = Effect(NEW, 'packed'); f.config(mask); f.device(SPEAKER); f.callback([('vssd', [HP(3)]), ('vbm', [3])]); f.on(); f.play(4); f.config(STEREO); f.play(4); later(f, SPK(3, 2)); f.config(mask); f.play(4)
        check('%d 声道和双声道来回换，不出错' % CH[mask], True)
    print('6. App 的命令 → 真实的杜比服务 → 核心')
    from service import Adapter, Service
    from test_leveler import smali_bytes
    from build_app import PORT_SETTER_ID
    svc = Service(SRC.read('system/vendor/lib64/libdlbdsservice.so'))
    for name, pid, v, port, who in (('虚拟低音', 112, 1, 0, 0), ('扬声器宽度 + 低音强度', 113, SPK(3, 2), 0, 0), ('耳机宽度', 113, HP(3), 3, 1)):
        num, data = smali_bytes(PORT_SETTER_ID, [None, pid, v, 2, port]); got = svc.send(data); check('%s只写给%s' % (name, ('扬声器', '耳机')[who]), num == 5 and got == [(2, who, pid, [v])], got)
    got = svc.send(struct.pack('<5i', 0x1000000, 1, 2, 111, 0)); check('服务自己会把低音增强抄给虚拟低音（所以要再写一遍）', {g[2] for g in got} == {111, 112}, got)
    for name in pl.SERVICE_FIX:
        raw = SRC.read(name); short = name.split('/')[-1]
        old, new = Adapter(raw), Adapter(pl.patch_service(name, raw))
        check(short + '：没补的会把 113 号改写成 hvrc（1.7.0-pma120.2 没效果的原因）', old.send(2, 0, 113, SPK(3, 2)) == [(2, '全部', 'hvrc', SPK(3, 2))], old.got)
        a, b, c = new.send(2, 0, 113, SPK(3, 2)), new.send(2, 1, 113, HP(3)), new.send(2, 0, 112, 1)
        check(short + '：补好后按输出送到核心的 vssd', a == [(2, 0, 'vssd', SPK(3, 2))] and b == [(2, 1, 'vssd', HP(3))] and c == [(2, 0, 'vbm', 1)], (a, b, c))
    e = svc.e; lo, hi = struct.unpack('<2i', e.rd(svc.l.base + 0x20400, 8)); check('113 号参数服务收得下这些值', lo <= 4 and hi >= HP(3), (lo, hi))
    java = open(os.path.join(ROOT, 'app/src/org/lunaris/dolby/fix/SoundField.java'), encoding='utf-8').read(); t = Tuning(XML)
    on = [t.endpoint(p, 'speaker')[1].find('virtual-bass-process-enable').get('value') == 'true' for p in range(8)]
    check('虚拟低音的出厂值和调音文件一致', 'BASS_SCENES = 3;' in java and on == [True] * 3 + [False] * 5, on)
    check('原值和调音文件一致', all(int(x.find('data').find('virtualizer-front-speaker-angle').get('value')) == 18 for x in t.root.iter('tuning') if x.get('endpoint_type') == 'speaker'))
    print('通过 %d，失败 %d' % (ok, bad)); sys.exit(bad > 0)

if __name__ == '__main__': main()
