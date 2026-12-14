"""把 Gradle 打出的新界面 APK 和原 App 的类合在一起，生成最终的 LunarisDolby.apk。

1. 图标库换成精简版（slim_sfcompose.py 的输出）
2. 原 App 的类（含模块原有的全部补丁，不含被替换的 DolbyActivity 和旧 R 类）
   用 smali 原样组装成一个 dex，作为下一个 classesN.dex 加进去
3. 对齐、签名、校验

用法：python3 package.py <gradle 打出的 apk> <精简图标目录> <原 smali 目录> <输出 apk> <签名库>"""
import hashlib, os, re, shutil, subprocess, sys, tempfile, zipfile

gradle_apk, sfc_dir, smali_root, out_apk, keystore = sys.argv[1:]
BT = '/opt/android-sdk/build-tools/37.0.0'
CP = ':'.join(os.path.join('/opt/tools/lib', f) for f in sorted(os.listdir('/opt/tools/lib')))
KPASS, KALIAS = 'lunaris_glass', 'glass'

def run(*a):
    r = subprocess.run([str(x) for x in a], capture_output=True, text=True)
    if r.returncode:
        sys.exit(f'失败：{a[:4]}\n{r.stdout}\n{r.stderr}')
    return r.stdout

w = tempfile.mkdtemp(prefix='glasspkg-')
# 原 App 的类：整个 org/lunaris/dolby，去掉被替换的入口和旧 R 类
keep = os.path.join(w, 'smali')
src = os.path.join(smali_root, 'org/lunaris/dolby')
n = 0
for d, _, files in os.walk(src):
    for f in files:
        rel = os.path.relpath(os.path.join(d, f), smali_root)
        if re.match(r'org/lunaris/dolby/(R(\$[a-z]+)?\.smali$|ui/DolbyActivity)', rel):
            continue
        dst = os.path.join(keep, rel)
        os.makedirs(os.path.dirname(dst), exist_ok=True)
        shutil.copy(os.path.join(d, f), dst)
        n += 1
# 头部追踪页的 Material 开关改画成 iOS 样式：onDraw 交给新界面里的 GlassSkin.drawSwitch（只改外观）
SW = os.path.join(keep, 'org/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch.smali')
SW_DRAW = """.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 5
    iget v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;->frac:F
    iget-boolean v1, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;->checked:Z
    invoke-static {p0, p1, v0, v1}, Lorg/lunaris/dolby/glass/GlassSkin;->drawSwitch(Landroid/view/View;Landroid/graphics/Canvas;FZ)F
    move-result v0
    iput v0, p0, Lorg/lunaris/dolby/headtrack/HeadTrackPageView$M3Switch;->frac:F
    return-void
.end method"""
t = open(SW).read()
t, k = re.subn(r'\.method protected onDraw\(Landroid/graphics/Canvas;\)V.*?\.end method', lambda m: SW_DRAW, t, flags=re.S)
if k != 1:
    sys.exit('M3Switch.onDraw 补丁没对上')
open(SW, 'w').write(t)
# 原版界面首页顶栏：在原有两个按钮后面再放一个“界面风格”按钮（切回液态玻璃、改深浅色）
HS = os.path.join(keep, 'org/lunaris/dolby/ui/screens/ModernDolbySettingsScreenKt.smali')
t = open(HS).read()
m = re.search(r'\.method private static final ModernDolbySettingsScreen\$lambda\$8\$0\(.*?\.end method', t, flags=re.S)
if not m:
    sys.exit('原版首页顶栏补丁：没找到按钮那段')
body = m.group(0)
call = 'invoke-static/range {v0 .. v9}, Landroidx/compose/material3/IconButtonKt;->IconButton('
idx = [i.start() for i in re.finditer(re.escape(call), body)]
if len(idx) != 2:
    sys.exit('原版首页顶栏补丁：按钮数量不对')
end = body.index('\n', idx[1]) + 1
body = body[:end] + '    invoke-static {p3}, Lorg/lunaris/dolby/ui/OldUi;->styleAction(Landroidx/compose/runtime/Composer;)V\n' + body[end:]
t = t[:m.start()] + body + t[m.end():]
open(HS, 'w').write(t)
# 原版界面底栏：原导航条和“切回 iOS 风格”圆按钮排成一行居中（换成 OldUi.navBar）
NV = os.path.join(keep, 'org/lunaris/dolby/ui/screens/NavigationKt.smali')
t = open(NV).read()
old = """    invoke-static/range {v5 .. v10}, Lorg/lunaris/dolby/ui/components/FloatingNavToolbarKt;->FloatingNavToolbar(Ljava/lang/String;Lkotlin/jvm/functions/Function1;Landroidx/compose/ui/Modifier;Landroidx/compose/runtime/Composer;II)V"""
if t.count(old) != 1:
    sys.exit('原版底栏补丁没对上')
t = t.replace(old, "    invoke-static {v5, v6, v8}, Lorg/lunaris/dolby/ui/OldUi;->navBar(Ljava/lang/String;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;)V")
open(NV, 'w').write(t)
orig_dex = os.path.join(w, 'orig.dex')
run('java', '-cp', CP, 'com.android.tools.smali.smali.Main', 'a', keep, '-o', orig_dex, '-a', '28')   # 28 写出 dex 039；更高会写成 041 容器格式，手机打不开

z = zipfile.ZipFile(gradle_apk)
dexes = sorted(x for x in z.namelist() if re.fullmatch(r'classes\d*\.dex', x))
next_dex = f'classes{len(dexes) + 1}.dex'
raw = os.path.join(w, 'raw.apk')
with zipfile.ZipFile(raw, 'w') as o:
    for i in z.infolist():
        name = i.filename
        if name.startswith('META-INF/') and re.search(r'\.(SF|RSA|DSA|EC)$|MANIFEST\.MF$', name):
            continue
        if name.startswith('assets/glasmio/sfcompose/'):
            continue
        o.writestr(i, z.read(name))
    for f in sorted(os.listdir(sfc_dir)):
        info = zipfile.ZipInfo('assets/glasmio/sfcompose/' + f, (1981, 1, 1, 1, 1, 2))
        info.compress_type = zipfile.ZIP_STORED   # 和原来一样不压缩，运行时可以直接定位
        o.writestr(info, open(os.path.join(sfc_dir, f), 'rb').read())
    info = zipfile.ZipInfo(next_dex, (1981, 1, 1, 1, 1, 2))
    info.compress_type = zipfile.ZIP_DEFLATED
    o.writestr(info, open(orig_dex, 'rb').read())

aligned = os.path.join(w, 'aligned.apk')
run(f'{BT}/zipalign', '-f', '-P', '16', '4', raw, aligned)
if not os.path.exists(keystore):
    os.makedirs(os.path.dirname(keystore), exist_ok=True)
    run('keytool', '-genkeypair', '-keystore', keystore, '-storetype', 'PKCS12', '-storepass', KPASS, '-alias', KALIAS,
        '-keyalg', 'RSA', '-keysize', '3072', '-validity', '18250', '-dname', 'CN=lunaris_dolby_glass')
run('java', '-jar', f'{BT}/lib/apksigner.jar', 'sign', '--ks', keystore, '--ks-pass', 'pass:' + KPASS,
    '--ks-key-alias', KALIAS, '--v1-signing-enabled', 'false', '--v2-signing-enabled', 'true',
    '--v3-signing-enabled', 'true', '--v4-signing-enabled', 'false', '--out', out_apk, aligned)
run('java', '-jar', f'{BT}/lib/apksigner.jar', 'verify', '--min-sdk-version', '35', out_apk)
b = open(out_apk, 'rb').read()
print(f'原 App 的类 {n} 个 → {next_dex}；APK {len(b) / 1e6:.1f} MB，sha256 {hashlib.sha256(b).hexdigest()}')
shutil.rmtree(w)
