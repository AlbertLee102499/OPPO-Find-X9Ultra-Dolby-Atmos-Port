"""“空间音频声场”三档的参数表：在 OPPO 原厂 HP_{MUSIC,MOVIE}_*.bin 上按固定偏移改一批 float32。

  python3 style.py                      写出 module/spatstyle/<档>_<music|movie>.tab（每行：偏移 四个字节的八进制转义）
  python3 style.py <放原厂文件的目录>     另外算出改好后的 SHA-256，填进 module/spatstyle.sh

字段（在 X9 Ultra 的 liboplus_audiox.so 上逐个改、逐个量过）：
  0x20+4i    12 个声道的增益，16384 = 0 dB；次序 L R C LFE Lb Rb Ls Rs TFL TFR TBL TBR
  0xf0+16i   虚拟音箱：方位、仰角；次序 FL FR FC BL BR SL SR TFL TFR TBL TBR
  0x1c0      早期反射量，16384 = 1.0；0x1dc 后期混响量；0x1cc 0x1d0 0x1d4 0x1d8 四个频段的混响时间（秒）
0x254 到 0x274 不能动：试过，输出会失控变大。
"""
import hashlib, os, re, struct, sys
RT = (0x1cc, .1624), (0x1d0, .2356), (0x1d4, .1864), (0x1d8, .1533)
# g 总增益（音乐, 电影），用来和原厂对齐响度；gc 中置、gs 环绕、gt 顶部、lfe 低音声道，单位 dB
STYLES = {
    'clear': dict(front=30, brir=1024, fdn=.15, rt=.7, g=(.1, .25), gc=2.0),
    'wide': dict(front=60, side=100, back=145, topel=50, brir=11000, fdn=.5, g=(-.55, -.1)),
    'cinema': dict(front=40, side=100, back=140, brir=16384, fdn=1.1, rt=1.6, g=(-.8, -.4), gs=.5, gt=.5, lfe=2.0),
}


def table(front=None, side=None, back=None, topel=None, brir=None, fdn=None, rt=None, g=(0, 0), gc=0, gs=0, gt=0, lfe=0, movie=0):
    d = {}
    for i, a in (0, front), (3, back), (5, side):
        if a is not None: d[0xf0 + 16 * i], d[0xf0 + 16 * (i + 1)] = a, 360 - a
    if topel is not None: d.update({0xf0 + 16 * i + 4: topel for i in range(7, 11)})
    d[0x1c0], d[0x1dc] = brir, fdn
    if rt: d.update({o: v * rt for o, v in RT})
    g = g[movie]
    for i, db in enumerate([g, g, g + gc, g + lfe] + [g + gs] * 4 + [g + gt] * 4):
        d[0x20 + 4 * i] = round(16384 * 10 ** (db / 20))
    assert not any(0x254 <= o <= 0x274 for o in d)
    return {o: struct.pack('<f', v) for o, v in sorted(d.items())}


def apply(data, name, movie):
    b = bytearray(data); assert len(b) == 56280
    for o, v in table(**STYLES[name], movie=movie).items(): b[o:o + 4] = v
    return bytes(b)


if __name__ == '__main__':
    root = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', 'module')
    os.makedirs(root + '/spatstyle', exist_ok=True)
    for name in STYLES:
        for m, kind in enumerate(('music', 'movie')):
            with open(f'{root}/spatstyle/{name}_{kind}.tab', 'w', newline='\n') as f:
                for o, v in table(**STYLES[name], movie=m).items(): f.write(f'{o} ' + ''.join('\\%03o' % c for c in v) + '\n')
    if len(sys.argv) > 1:
        s = open(root + '/spatstyle.sh', encoding='utf-8').read()
        for m, kind in enumerate(('music', 'movie')):
            src = open(f'{sys.argv[1]}/HP_{kind.upper()}_BLUETOOTH.bin', 'rb').read()
            for n, h in [(0, src)] + [(i + 1, apply(src, k, m)) for i, k in enumerate(STYLES)]:
                s, c = re.subn(rf'(?m)^SHA_{kind}_{n}=\S*', f'SHA_{kind}_{n}={hashlib.sha256(h).hexdigest()}', s); assert c == 1
        open(root + '/spatstyle.sh', 'w', encoding='utf-8', newline='\n').write(s)
