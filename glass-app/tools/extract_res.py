"""把原 App 自己的资源（原代码引用到的那些）还原成工程源文件，供新工程编译。
输出：app/src/main/res/... ；同时输出 old_ids.tsv（旧编号 → 类型/名字），重编后用来改写原代码里写死的编号。"""
import re, sys, zipfile, os
from xml.sax.saxutils import escape
from androguard.core.axml import ARSCParser, AXMLPrinter
ORIG = '/home/claude/glassapp/orig'
APK = '/home/claude/work/v131/src/app/out/LunarisDolby.apk'
OUT = sys.argv[1]
z = zipfile.ZipFile(APK)
arsc = ARSCParser(z.read('resources.arsc'))
dump = open(f'{ORIG}/res_dump.txt', encoding='utf-8').read().splitlines()

# 1. aapt2 dump：编号 → (类型, 名字, [(配置, 原文)])
res, cur = {}, None
for line in dump:
    m = re.match(r'    resource (0x[0-9a-f]{8}) ([\w.]+)/([\w.]+)', line)
    if m:
        cur = int(m.group(1), 16); res[cur] = [m.group(2), m.group(3), []]; continue
    m = re.match(r'      \(([^)]*)\) ?(.*)', line)
    if m and cur is not None:
        res[cur][2].append([m.group(1), m.group(2)]); continue
    if line.startswith('        ') and cur is not None and res[cur][2]:
        res[cur][2][-1][1] += '\n' + line.strip()
byname = {(t, n): i for i, (t, n, _) in res.items()}

# 2. 需要的：原代码引用的 + 清单引用的，再顺着引用往下找
need = set()
for l in open(f'{ORIG}/used_ids.txt'):
    i = int(l, 16)
    if i in res: need.add(i)
need |= {0x7f1102b1, 0x7f1000bb, 0x7f0e0000, 0x7f08008f, 0x7f100091, 0x7f130000}
files = {}
def file_of(i):
    for cfg, v in res[i][2]:
        m = re.match(r'\(file\) (\S+)', v)
        if m: files.setdefault(i, []).append((cfg, m.group(1)))
todo = list(need)
while todo:
    i = todo.pop()
    t, n, cfgs = res[i]
    refs = set()
    for cfg, v in cfgs:
        refs |= {byname.get(tuple(r.split('/'))) for r in re.findall(r'@(\w+/[\w.]+)', v)}
        refs |= {int(x, 16) for x in re.findall(r'@(0x7f[0-9a-f]{6})', v)}
        m = re.match(r'\(file\) (\S+)', v)
        if m:
            x = AXMLPrinter(z.read(m.group(1))).get_xml().decode()
            refs |= {int(h, 16) for h in re.findall(r'@([0-9A-Fa-f]{8})', x) if h.lower().startswith('7f')}
    for r in refs:
        if r and r not in need and r in res: need.add(r); todo.append(r)

def rname(i): t, n, _ = res[i]; return f'@{t}/{n}'
android_names = {}
def android_ref(h):
    return f'@android:{android_names[h]}' if h in android_names else None

# 安卓系统资源名字：从 android.jar 里查
import subprocess
sysdump = subprocess.run(['/opt/android-sdk/build-tools/37.0.0/aapt2', 'dump', 'resources', '/opt/android-sdk/platforms/android-37.1/android.jar'], capture_output=True, text=True).stdout
for m in re.finditer(r'resource (0x01[0-9a-f]{6}) ([\w.]+)/([\w.]+)', sysdump):
    android_names[int(m.group(1), 16)] = f'{m.group(2)}/{m.group(3)}'

def fix_refs(text):
    def sub(m):
        h = int(m.group(1), 16)
        if (h >> 24) == 0x7f: return rname(h)
        if (h >> 24) == 0x01: return android_ref(h) or m.group(0)
        return m.group(0)
    return re.sub(r'@([0-9A-Fa-f]{8})\b', sub, text)

def qual(cfg): return '' if cfg in ('', ) else '-' + cfg
values = {}   # 文件夹 → 行
def put(cfg, line): values.setdefault('values' + qual(cfg), []).append(line)
def esc(s):
    s = escape(s).replace('\\', '\\\\').replace("'", "\\'").replace('"', '\\"').replace('\n', '\\n')
    if s[:1] in ('@', '?'): s = '\\' + s
    return s

for i in sorted(need):
    t, n, cfgs = res[i]
    if t == 'string':
        for cfg, val in arsc.get_resolved_res_configs(i):
            q = cfg.get_qualifier()
            put(q, f'<string name="{n}">{esc(val)}</string>')
    elif t in ('bool', 'integer'):
        for cfg, v in cfgs: put(cfg, f'<{t} name="{n}">{v.strip()}</{t}>')
    elif t == 'color':
        for cfg, v in cfgs:
            v = v.strip()
            m = re.match(r'@(0x[0-9a-f]{8})', v)
            v = fix_refs('@' + m.group(1)[2:].upper()) if m else v
            put(cfg, f'<color name="{n}">{v}</color>')
    elif t == 'array':
        for cfg, v in cfgs:
            body = v.split('\n', 1)[1] if '\n' in v else v
            items = re.findall(r'@string/[\w.]+|"[^"]*"', body.replace('\n', ' '))
            kind = 'string-array' if all(x.startswith('@string') for x in items) or all(x.startswith('"') for x in items) else 'array'
            inner = ''.join(f'<item>{x.strip(chr(34))}</item>' for x in items)
            put(cfg, f'<{kind} name="{n}">{inner}</{kind}>')
    elif t == 'style':
        for cfg, v in cfgs:
            head, *items = v.split('\n')
            p = re.search(r'parent=(0x[0-9a-f]{8})', head)
            parent = fix_refs('@' + p.group(1)[2:].upper()).replace('@android:style/', 'android:') if p else ''
            body = ''
            for it in items:
                a, val = it.strip().split('=', 1)
                an = android_names[int(a, 16)].split('/')[1]
                val = fix_refs('@' + val[3:].upper()) if val.startswith('@0x') else val
                body += f'<item name="android:{an}">{val}</item>'
            put(cfg, f'<style name="{n}" parent="{parent}">{body}</style>')
    elif any(v.startswith('(file)') for _, v in cfgs):
        for cfg, v in cfgs:
            path = re.match(r'\(file\) (\S+)', v).group(1)
            x = fix_refs(AXMLPrinter(z.read(path)).get_xml().decode())
            x = x.replace('android:fillType="1"', 'android:fillType="evenOdd"').replace('android:fillType="0"', 'android:fillType="nonZero"')
            d = os.path.join(OUT, t + qual(cfg)); os.makedirs(d, exist_ok=True)
            open(os.path.join(d, n + '.xml'), 'w').write(x)
    else:
        sys.exit(f'没处理的类型 {t}/{n}')

for folder, lines in values.items():
    d = os.path.join(OUT, folder); os.makedirs(d, exist_ok=True)
    open(os.path.join(d, 'orig_values.xml'), 'w').write('<?xml version="1.0" encoding="utf-8"?>\n<resources>\n' + '\n'.join(lines) + '\n</resources>\n')
with open(os.path.join(os.path.dirname(OUT.rstrip('/')), 'old_ids.tsv'), 'w') as f:
    for i in sorted(need): f.write('0x%08x\t%s\t%s\n' % (i, res[i][0], res[i][1]))
print('资源', len(need), '个；values 文件夹', len(values))
