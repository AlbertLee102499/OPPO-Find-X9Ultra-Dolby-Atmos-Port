"""按调音文件 dax-default.xml 配置杜比核心，像手机上那样处理声音，再按 ITU-R BS.1770 量响度。
依赖：pip install unicorn numpy scipy
"""
import struct
import xml.etree.ElementTree as ET
import numpy as np
from scipy.signal import fftconvolve, firwin2, lfilter
from effect import BT_A2DP, SPEAKER, STEREO, Effect, s32

FS = 48000
OUTPUTS = {'扬声器': ('speaker', 'speaker_portrait_normal', SPEAKER), '耳机': ('headphone', 'headphone', BT_A2DP)}
_ints = lambda s: [int(x) for x in s.split(',')]


class Tuning:
    def __init__(self, xml):
        self.root = ET.fromstring(xml)
        self.preset = {(p.get('type'), p.get('id')): [(int(x.get('frequency')), int(x.get('target') or x.get('gain'))) for x in p.iter() if x.get('frequency')]
                       for p in self.root.iter('preset')}

    def endpoint(self, scene, kind):
        d = next(p for p in self.root.iter('profile') if p.get('id') == str(scene)).find('data')
        return d, next(x for x in d.findall('endpoint_type') if x.get('id') == kind)

    def volmax(self, scene, kind): return int(self.endpoint(scene, kind)[1].find('volmax-boost').get('value'))

    def params(self, scene, output):
        """杜比管理服务会发给核心的参数：[(标签, [值...])]"""
        kind, tuning, _ = OUTPUTS[output]
        d, e = self.endpoint(scene, kind); t = next(x for x in self.root.iter('tuning') if x.get('name') == tuning).find('data')
        P = []; add = lambda k, *v: P.append((k, list(v)))
        def num(node, name): v = node.find(name).get('value'); return int(v == 'true') if v in ('true', 'false') else int(v)
        def many(tags, node): [add(k, num(node, n)) for k, n in tags]
        add('vbon', 2)
        many((('mdle', 'mi-dv-leveler-steering-enable'), ('miee', 'mi-ieq-steering-enable'), ('msce', 'mi-surround-compressor-steering-enable'),
              ('mave', 'mi-adaptive-virtualizer-steering-enable'), ('dvme', 'volume-modeler-enable')), d)
        b = self.preset['ieq', e.find('include').get('preset')]; add('iebs', len(b), *[f for f, _ in b], *[g for _, g in b])
        b = self.preset['geq', '0']; add('gebs', len(b), *[f for f, _ in b], *[0] * len(b))
        many((('iea', 'ieq-amount'), ('ieon', 'ieq-enable'), ('geon', 'graphic-equalizer-enable'), ('plb', 'calibration-boost'), ('deon', 'dialog-enhancer-enable'),
              ('dea', 'dialog-enhancer-amount'), ('ded', 'dialog-enhancer-ducking'), ('mvbe', 'mi-virtualizer-binaural-steering-enable'), ('ngon', 'surround-decoder-enable'),
              ('dsb', 'surround-boost'), ('vmb', 'volmax-boost'), ('dvle', 'volume-leveler-enable'), ('dvla', 'volume-leveler-amount'),
              ('dvli', 'volume-leveler-in-target'), ('dvlo', 'volume-leveler-out-target'), ('beon', 'bass-enhancer-enable')), e)
        o = list(t.find('audio-optimizer-bands')); ch = [k for k in o[0].attrib if k != 'frequency']
        add('aobs', len(o), len(ch), *[int(x.get('frequency')) for x in o], *[int(x.get(k)) for k in ch for x in o])
        r = [list(x.attrib.values()) for x in t.find('regulator-tuning')]
        add('arbs', len(r), *[int(x[k]) for k in (0, 1, 2) for x in r], *[int(x[3] == 'true') for x in r])
        s = _ints(t.find('regulator-stress-amount').get('value')); add('arsa', len(s), *s)
        add('rssa', 2, 6, *[v for side in ('left', 'right') for v in _ints(t.find('regulator-sibilance-suppress-amounts-' + side).get('value'))])
        many((('aoon', 'audio-optimizer-enable'), ('aron', 'regulator-enable'), ('arde', 'regulator-speaker-dist-enable'), ('arod', 'regulator-overdrive'),
              ('artp', 'regulator-timbre-preservation'), ('ards', 'regulator-distortion-slope'), ('rsse', 'regulator-sibilance-suppress-enable'),
              ('beb', 'bass-enhancer-boost'), ('becf', 'bass-enhancer-cutoff-frequency'), ('bew', 'bass-enhancer-width'), ('bexf', 'bass-extraction-cutoff-frequency'),
              ('bexe', 'bass-extraction-enable'), ('bmde', 'bass-mbdrc-enable'), ('dvmc', 'volume-modeler-calibration'), ('dvlc', 'volume-leveler-compressor-enable'),
              ('vbog', 'virtual-bass-overall-gain'), ('vbsg', 'virtual-bass-slope-gain'), ('vbrg', 'virtual-bass-rolloff-gain'), ('vbbg', 'virtual-bass-blend-linear-gain'),
              ('dfsa', 'virtualizer-front-speaker-angle'), ('dhsa', 'virtualizer-height-speaker-angle'), ('dsa', 'virtualizer-surround-speaker-angle')), t)
        for k, n in (('vbmf', 'virtual-bass-mix-freqs'), ('vbsf', 'virtual-bass-src-freqs')): add(k, *[int(t.find(n).get('frequency_' + x)) for x in ('low', 'high')])
        for k, n in (('bmdt', 'bass-mbdrc-tuning'), ('vbhm', 'virtual-bass-harmgains'), ('vbhb', 'virtual-bass-hybgains'), ('vbmx', 'virtual-bass-mix-frequency'),
                     ('vbct', 'virtual-bass-compressor-tuning')): add(k, *_ints(t.find(n).get('value')))
        add('vbm', num(t, 'virtual-bass-mode') if num(e, 'virtual-bass-process-enable') else 0)
        return P


def start(libs, tuning, scene, output, over=()):
    """over：用户在 App 里改过的参数，盖在调音文件上"""
    f = Effect(libs, 'packed'); f.config(STEREO, FS); f.device(OUTPUTS[output][2]); over = dict(over)
    for k, v in tuning.params(scene, output): f.param(k, over.get(k, v))
    f.commit(); f.on(); return f


def run(f, x, frames=960):
    """(n, 2) 的 float32 立体声进，同样形状出"""
    e = f.e; sz = frames * 8; n = len(x) // frames; out = np.empty((n * frames, 2), np.float32); data = x.astype('<f4').tobytes()
    b = e.malloc(sz, 16); i = e.put(struct.pack('<QQ', frames, b)); o = e.put(struct.pack('<QQ', frames, b)); proc = e.u64(e.u64(f.h))
    for k in range(n):
        e.wr(b, data[k * sz:(k + 1) * sz]); assert s32(e.call(proc, f.h, i, o)) == 0
        out[k * frames:(k + 1) * frames] = np.frombuffer(e.rd(b, sz), '<f4').reshape(-1, 2)
    return out


def lufs(x):
    y = lfilter([1, -2, 1], [1, -1.99004745483398, .99007225036621],
                lfilter([1.53512485958697, -2.69169618940638, 1.19839281085285], [1, -1.69065929318241, .73248077421585], x, axis=0), axis=0) ** 2
    c = np.vstack([np.zeros((1, 2)), np.cumsum(y, 0)]); w, h = int(.4 * FS), int(.1 * FS); s = np.arange(0, len(y) - w + 1, h)
    p = ((c[s + w] - c[s]) / w).sum(1); L = -.691 + 10 * np.log10(np.maximum(p, 1e-12)); g = p[L > -70]
    return float(-.691 + 10 * np.log10(p[(L > -70) & (L > -10.691 + 10 * np.log10(g.mean()))].mean()))


def music(seconds, loudness, seed=3):
    """音乐长时频谱的噪声加节拍，调到指定 LUFS；超过 -1 dBFS 的地方像母带那样软限幅"""
    n = int(seconds * FS); r = np.random.default_rng(seed)
    f = np.array([0, 30, 60, 100, 200, 500, 1000, 2000, 4000, 8000, 12000, 16000, 24000]); g = np.array([-60, -12, 0, 0, -2, -6, -9, -13, -18, -25, -32, -42, -70.])
    h = firwin2(2049, f / (FS / 2), 10 ** (g / 20)); m, s = r.standard_normal((2, n + 4096)); m, s = [fftconvolve(v, h)[2048:2048 + n] for v in (m, s)]
    t = np.arange(n) / FS; env = (.35 + .65 * np.exp(-((t * 2) % 1) * 3.5)) * (1 + .25 * np.sin(2 * np.pi * 3.1 * t + 1) + .15 * np.sin(2 * np.pi * .37 * t))
    x = np.stack([m + .45 * s, m - .45 * s], 1) * env[:, None]; x /= np.sqrt((x ** 2).mean()); c = 10 ** (-1 / 20); g = 10 ** ((loudness - lufs(x)) / 20)
    for _ in range(12):
        y = c * np.tanh(x * g / c); d = loudness - lufs(y); g *= 10 ** (d / 20)
        if abs(d) < .02: break
    return y.astype(np.float32)
