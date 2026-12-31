"""检查响度平衡的五个档位（app/src/org/lunaris/dolby/fix/LevelerTuning.java）。用法：python3 test_leveler.py [quick]

不需要手机：真实的杜比核心和杜比服务都在模拟器里直接运行。先确认原来的写法确实有问题，再确认现在五档都有区别、不会一开就变响。
quick 只查参数表和命令，不量声音（几秒钟）；全部跑完约 5 分钟。
依赖：pip install unicorn numpy scipy
"""
import glob, os, re, struct, sys, zipfile
from concurrent.futures import ProcessPoolExecutor
HERE = os.path.dirname(os.path.abspath(__file__)); ROOT = os.path.dirname(HERE)
sys.dont_write_bytecode = True
sys.path[:0] = [os.path.join(HERE, 'swdap'), os.path.join(ROOT, 'patch'), ROOT]
import patch_libs as pl
from dax import Tuning, lufs, music, run, start, FS
SRC = zipfile.ZipFile(pl.SRC)
STORE = 'system/vendor/lib64/soundfx/libdapparamstorage.so'
XML = SRC.read('system/vendor/etc/dolby/dax-default.xml')
# 开进程之前先全部读出来（几个进程共用一个 zip 句柄会读串）
LIBS = [('libswdap.so', pl.patch_swdap(SRC.read(pl.SWDAP), open(os.path.join(ROOT, 'patch', 'out', 'swdap.bin'), 'rb').read())), ('libdapparamstorage.so', SRC.read(STORE))]
JAVA = open(os.path.join(ROOT, 'app/src/org/lunaris/dolby/fix/LevelerTuning.java'), encoding='utf-8').read()


def table(name):
    body = re.search(r'%s = \{(.*?)\n    \};' % name, JAVA, re.S)[1]
    return [[int(v) for v in re.findall(r'-?\d+', r)] for r in re.findall(r'\{([^}]*)\}', re.sub(r'//.*', '', body))]


LEVELS, VOLMAX = table(r'int\[\]\[\] LEVELS'), table(r'int\[\]\[\] VOLMAX')
PORTS = [int(v) for v in re.search(r'PORTS = \{([^}]*)\}', JAVA)[1].split(',')]
VIDEO_SPEAKER = int(re.search(r'VIDEO_SPEAKER = (-?\d+)', JAVA)[1])
NAMES = ['柔和', '较轻', '适中', '较强', '最大']
KIND = {'扬声器': 0, '耳机': 1}


def target(level, output, scene):
    """和 LevelerTuning.out 一样"""
    _, _, i, spk, oth = level; net = oth if output else spk
    if output == 0 and scene == 1 and net < 0: net += VIDEO_SPEAKER
    o = i + net - VOLMAX[output][scene]
    return max(-640, min(0, min(o, i - 1) if net <= 0 else o))


def new(k, scene, out): lv = LEVELS[k]; return dict(dvle=[1], dvla=[lv[1]], dvli=[lv[2]], dvlo=[target(lv, KIND[out], scene)])
def old(k): return dict(dvle=[1], dvla=[[0, 1, 3, 6, 10][k]], dvli=[-256], dvlo=[-320 if k == 0 else -256])


def measure(job):
    scene, out, loud, over, sec = job
    f = start(LIBS, Tuning(XML), scene, out, over)
    return lufs(run(f, music(sec, loud))[-int(sec * FS * .4):])


def smali_bytes(text, args):
    """照着 setDapPortParameter 的 smali 一条条执行，返回它交给 setParameter 的 (编号, 字节)"""
    r = {'p%d' % i: v for i, v in enumerate(args)}; res = None
    for ln in (x.strip() for x in text.splitlines()):
        if m := re.match(r'const(?:/\w+)? (\w+), (0x\w+)$', ln): r[m[1]] = int(m[2], 16)
        elif m := re.match(r'new-array (\w+), (\w+), \[B', ln): r[m[1]] = bytearray(r[m[2]])
        elif m := re.match(r'move-result (\w+)', ln): r[m[1]] = res
        elif m := re.match(r'invoke-\w+ \{([^}]*)\}, \S+->(\S+?)\(', ln):
            a = [r.get(x) for x in m[1].split(', ')]
            if m[2] == 'access$int32ToByteArray': struct.pack_into('<i', a[2], a[3], a[1])
            elif m[2] == 'getId': res = a[0]
            elif m[2] == 'setParameter': sent = a[1], bytes(a[2]); res = 0
            else: assert m[2] == 'checkStatus' and a[1] == 0, ln
        else: assert re.match(r'(\.|sget-object|return-void|$)', ln), ln
    return sent


ok = bad = 0
def check(name, cond, note=''):
    global ok, bad
    ok += bool(cond); bad += not cond; print('  %s %s%s' % ('通过' if cond else '失败', name, '：' + str(note) if note else ''), flush=True)


def main():
    print('1. 参数表')
    t = Tuning(XML)
    check('抵消的固定增益和调音文件一致', VOLMAX == [[t.volmax(p, k) for p in range(8)] for k in ('speaker', 'headphone', 'other')])
    check('档位号沿用原来的 0 / 1 / 3 / 6 / 10', [x[0] for x in LEVELS] == [0, 1, 3, 6, 10])
    built = sorted(glob.glob(os.path.join(ROOT, 'dist', 'dolby_x9ultra-*.zip')), key=os.path.getmtime)
    if built:
        z = zipfile.ZipFile(built[-1]); note = os.path.basename(built[-1])
        check('最近构建的包里还是这份调音文件', z.read('system/odm/etc/dolby/dax-default.xml') == XML, note)
        a = zipfile.ZipFile(__import__('io').BytesIO(z.read('system/system_ext/priv-app/LunarisDolby.apk')))
        dex = b''.join(a.read(n) for n in a.namelist() if re.fullmatch(r'classes\d*\.dex', n))
        check('最近构建的包里 App 带着新档位', b'setDapPortParameter' in dex and b'Lorg/lunaris/dolby/fix/LevelerTuning;' in dex, note)

    print('2. App 发出的命令，交给真实的杜比服务')
    from build_app import PORT_SETTER
    from service import Service
    svc = Service(SRC.read('system/vendor/lib64/libdlbdsservice.so'))
    for port, who in zip(PORTS, range(3)):
        num, data = smali_bytes(PORT_SETTER, [None, 115, -217, 2, port])     # 115 = 输出目标，场景 2
        got = svc.send(data)
        check('端口 %d 只写给%s' % (port, ('扬声器', '耳机', '其他输出')[who]), num == 5 and len(data) == 24 and got == [(2, who, 115, [-217])], got)
    check('蓝牙、USB 和有线耳机是同一份', all(svc.send(struct.pack('<6i', 0x2000000, 2, 2, p, 115, -1)) == [(2, 1, 115, [-1])] for p in (3, 4, 5)))

    if sys.argv[1:] != ['quick']:
        print('3. 用真实的杜比核心量响度（音乐场景，和关闭响度平衡时比）')
        SEC = 14; LOUD = {-9: '响的歌', -14: '正常音量', -30: '小声'}
        jobs = {}
        for out in KIND:
            for L in LOUD:
                jobs[out, L, '关'] = (2, out, L, {}, SEC)
                for k in range(5): jobs[out, L, k] = (2, out, L, new(k, 2, out), SEC)
            for k in (1, 2, 4): jobs[out, -14, '旧%d' % k] = (2, out, -14, old(k), SEC)
        with ProcessPoolExecutor() as ex: r = dict(zip(jobs, ex.map(measure, jobs.values())))
        for out in KIND:
            d = lambda L, k: r[out, L, k] - r[out, L, '关']
            o = [d(-14, '旧%d' % k) for k in (1, 2, 4)]
            check(out + '：原来的强、很强、最大放正常音乐完全一样，而且一开就变响', max(o) - min(o) < .1 and min(o) > 1, ' '.join('%+.1f' % x for x in o))
            for L, nm in LOUD.items():
                v = [d(L, k) for k in range(5)]; gap = min(b - a for a, b in zip(v, v[1:]))
                check('%s：%s，相邻两档至少差 1 dB' % (out, nm), gap >= 1, ' '.join('%s%+.1f' % x for x in zip(NAMES, v)))
            check(out + '：放歌时每一档都比原来小声', max(d(-14, k) for k in range(5)) < min(o))
            check(out + '：最大档放响的歌，音量和关闭时差不多', abs(d(-9, 4)) < 1)
    print('合计：通过 %d，失败 %d' % (ok, bad)); return bad


if __name__ == '__main__':
    sys.exit(main())
