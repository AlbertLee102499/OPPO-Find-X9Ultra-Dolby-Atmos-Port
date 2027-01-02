"""把模块源码 app/src 里的 Java 类编译成 smali，换进底包 smali；再打上 build_app.py 里响度平衡、声场扩展的几处补丁（已经打过就跳过）。
改了 app/src/org/lunaris/dolby 下的类之后、运行 package.py 之前要先跑它，否则 APK 里还是旧的。

用法：python3 sync_fix.py <模块源码目录> <底包 smali 目录> [--check 只检查，不改]"""
import glob, os, re, subprocess, sys, tempfile
from pathlib import Path

src, base = Path(sys.argv[1]).resolve(), Path(sys.argv[2]).resolve(); check = '--check' in sys.argv
SDK = Path('/opt/android-sdk'); ANDROID = SDK / 'platforms/android-37.1/android.jar'
KOTLIN = os.environ.get('KOTLIN_STDLIB') or sorted(glob.glob('/root/.gradle/caches/modules-2/files-2.1/org.jetbrains.kotlin/kotlin-stdlib/*/*/kotlin-stdlib-*[0-9].jar'))[-1]
TOOLS = ':'.join(sorted(glob.glob('/opt/tools/lib/*.jar')))
ENV = {k: v for k, v in os.environ.items() if k not in ('JAVA_TOOL_OPTIONS', '_JAVA_OPTIONS')}


def run(*a):
    r = subprocess.run([str(x) for x in a], capture_output=True, text=True, env=ENV)
    if r.returncode: sys.exit('失败：%s\n%s\n%s' % (a[:3], r.stdout, r.stderr))


w = Path(tempfile.mkdtemp(prefix='syncfix-')); java = lambda d: sorted((src / 'app' / d).rglob('*.java'))
for d in ('stubs', 'out', 'dex'): (w / d).mkdir()
J = ['javac', '-encoding', 'UTF-8', '-source', '11', '-target', '11', '-proc:none', '-nowarn', '-Xlint:-options']
run(*J, '-cp', '%s:%s' % (ANDROID, KOTLIN), '-d', w / 'stubs', *java('stubs'))
run(*J, '-cp', '%s:%s:%s' % (ANDROID, KOTLIN, w / 'stubs'), '-d', w / 'out', *java('src'))
run('java', '-cp', SDK / 'build-tools/36.0.0/lib/d8.jar', 'com.android.tools.r8.D8', '--release', '--min-api', '35', '--lib', ANDROID,
    '--classpath', w / 'stubs', '--classpath', KOTLIN, '--output', w / 'dex', *sorted((w / 'out').rglob('*.class')))
run('java', '-cp', TOOLS, 'com.android.tools.smali.baksmali.Main', 'd', w / 'dex/classes.dex', '-o', w / 'smali', '-a', '28')

plain = lambda f: re.sub(r'^\s*\.line \d+\n', '', f.read_text(encoding='utf-8'), flags=re.M) if f.exists() else None
stale = []
# fix/ 整个换；info/ 里只换读音频状态、写通知文字的这两组（底包里的和源码逐行一样，没有别的补丁）
for d, names in (('fix', '*.smali'), ('info', 'AudioDump*.smali'), ('info', 'AudioText*.smali')):
    for f in sorted((w / 'smali/org/lunaris/dolby' / d).glob(names)):
        dst = base / 'org/lunaris/dolby' / d / f.name
        if plain(f) != plain(dst):
            stale.append(f.name)
            if not check: dst.write_text(f.read_text(encoding='utf-8'), encoding='utf-8', newline='\n')

# info/、headtrack/ 其余的类不自动换（底包里的可能带别的补丁），只核对文字：源码里有、底包里没有的要手工改底包
strings = lambda f: set(re.findall(r'const-string(?:/jumbo)? \w+, (".*")', f.read_text(encoding='utf-8')))
for d in ('info', 'headtrack'):
    for f in sorted((w / 'smali/org/lunaris/dolby' / d).glob('*.smali')):
        dst = base / 'org/lunaris/dolby' / d / f.name
        if not dst.exists(): continue   # 单独的后台小程序（SpeakerSpat、SpatialBridge 等），不进 App
        miss = strings(f) - strings(dst)
        if miss: print('文字和源码不一致，要手工改：', d, f.name, *[s.encode().decode('unicode_escape') for s in sorted(miss)][:4]); stale.append(f.name)

sys.path.insert(0, str(src)); sys.dont_write_bytecode = True
import build_app as b
for x in b.SMALI:
    # 补丁里的标志字样 → 在整个文件里找（新加的方法），还是只在这个方法里找
    mark, whole = next(((m, w) for m, w in (('setDapPortParameter(', 1), ('setDapPort(IIII)V', 1), ('constructor <init>()V', 1), ('fix/LevelerTuning;', 0), ('fix/SoundField;', 0), ('fix/EffectFix;', 0), ('0x2710', 0), ('EQ_DB', 0), ('EQ_LIMIT', 0), ('EQ_RANGE', 0), ('EQ_LABEL', 0)) if m in x[3]), (None, 0))
    if not mark: continue
    t = (base / x[0]).read_text(encoding='utf-8'); i = next(m.start() for m in re.finditer(r'^\.method[^\n]*$', t, re.M) if x[1] in m[0])
    done = mark in (t if whole else t[i:t.index('.end method', i)])
    if done: continue
    stale.append(x[0].rsplit('/', 1)[1] + x[1])
    if not check: b.SMALI, keep = [x], b.SMALI; b.patch_smali(base); b.SMALI = keep
print(('和源码不一致：' if check else '已更新：') + '、'.join(stale) if stale else '底包和源码一致')
sys.exit(bool(check and stale))
