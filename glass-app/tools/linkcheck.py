"""静态链接检查：APK 里每一处对库类（androidx/kotlin/kotlinx/com/io）的方法、字段引用，
都要能在 APK 自己的 dex 里找到定义（沿父类、接口往上找）。系统类（android.* / java.*）交给系统，不检查。
重点是原 App 的类：它们按旧版库编译，换成新版库后有没有被删掉或改签名的方法。

用法：python3 linkcheck.py <apk> [只报告这些包前缀的调用方，如 org/lunaris/dolby]"""
import os, re, subprocess, sys, tempfile, zipfile, collections

apk = sys.argv[1]
callers = tuple(sys.argv[2:]) or ('',)
CP = ':'.join(os.path.join('/opt/tools/lib', f) for f in sorted(os.listdir('/opt/tools/lib')))
w = tempfile.mkdtemp(prefix='linkchk-')
z = zipfile.ZipFile(apk)
for n in z.namelist():
    if re.fullmatch(r'classes\d*\.dex', n):
        open(os.path.join(w, n), 'wb').write(z.read(n))
        subprocess.run(['java', '-cp', CP, 'com.android.tools.smali.baksmali.Main', 'd', os.path.join(w, n),
                        '-o', os.path.join(w, 'smali'), '-a', '35'], check=True, capture_output=True)

classes = {}   # 类 → (父类, [接口], {方法签名}, {字段签名})
refs = collections.defaultdict(set)   # (类型, 目标) → 调用方类
for d, _, files in os.walk(os.path.join(w, 'smali')):
    for f in files:
        text = open(os.path.join(d, f), encoding='utf-8').read()
        m = re.search(r'^\.class .*?(L[^;]+;)', text, re.M)
        cls = m.group(1)
        sup = re.search(r'^\.super (L[^;]+;)', text, re.M)
        itf = re.findall(r'^\.implements (L[^;]+;)', text, re.M)
        meths = set(re.findall(r'^\.method .*?(\S+\(.*)$', text, re.M))
        fields = set(m.group(1).split(' = ')[0] for m in re.finditer(r'^\.field .*?(\S+:\S+)', text, re.M))
        classes[cls] = (sup.group(1) if sup else None, itf, meths, fields)
        if cls[1:].startswith(callers):
            for t in re.findall(r'invoke-[\w/]+ \{[^}]*\}, (L[^;]+;->[^\s]+)', text):
                refs[('m', t)].add(cls)
            for t in re.findall(r'[si]get[\w-]*|[si]put[\w-]*', ''):
                pass
            for t in re.findall(r'(?:[si](?:get|put)[\w-]*) [^,]+, (?:[^,]+, )?(L[^;]+;->[^\s]+:\S+)', text):
                refs[('f', t)].add(cls)
            for t in re.findall(r'(?:new-instance|const-class|check-cast|instance-of|filled-new-array[\w/]*|new-array) [^\n]*?(L[^;\s]+;)\s*$', text, re.M):
                refs[('c', t)].add(cls)

SYSTEM = ('Landroid/', 'Ljava/', 'Ljavax/', 'Ldalvik/', 'Lorg/json/', 'Lorg/xml/', 'Lorg/w3c/', 'Lsun/', 'Llibcore/', 'Lcom/android/internal/')
def find(cls, member, kind, seen=None):
    seen = seen or set()
    if cls in seen: return True
    seen.add(cls)
    if cls.startswith(SYSTEM): return True       # 系统类：交给系统
    if cls not in classes: return False
    sup, itf, meths, fields = classes[cls]
    if member in (meths if kind == 'm' else fields): return True
    return any(find(c, member, kind, seen) for c in ([sup] if sup else []) + itf)

missing = collections.defaultdict(set)
for (kind, target), who in refs.items():
    if kind == 'c':
        cls = target
        if not cls.startswith(SYSTEM) and cls not in classes and not cls.startswith('['):
            missing['缺类 ' + cls] |= who
        continue
    cls, member = target.split('->', 1)
    cls = cls.lstrip('[')
    if cls.startswith(SYSTEM) or not cls.startswith('L'): continue
    if cls not in classes:
        missing['缺类 ' + cls] |= who
    elif not find(cls, member, kind):
        missing[('缺方法 ' if kind == 'm' else '缺字段 ') + target] |= who
print(f'类 {len(classes)} 个，检查引用 {len(refs)} 处，缺失 {len(missing)} 处')
for k in sorted(missing):
    print(k, '  ← ', ', '.join(sorted(missing[k])[:3]))
