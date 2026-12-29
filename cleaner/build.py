"""打包杜比清理包：python3 cleaner/build.py → dist/dolby_cleanup-<版本>.zip"""
import os, zipfile
H = os.path.dirname(os.path.abspath(__file__)); R = os.path.dirname(H)
files = {n: os.path.join(H, n) for n in ('module.prop', 'customize.sh', 'clean.sh', 'finish.sh')}
files['spk.dex'] = os.path.join(R, 'app/out/spk.dex')   # 恢复空间音频开关用
ver = next(l.split('=', 1)[1].strip() for l in open(files['module.prop'], encoding='utf-8') if l.startswith('version='))
os.makedirs(os.path.join(R, 'dist'), exist_ok=True)
dst = os.path.join(R, 'dist', f'dolby_cleanup-{ver}.zip')
with zipfile.ZipFile(dst, 'w', zipfile.ZIP_DEFLATED) as w:
    for n, p in sorted(files.items()):
        i = zipfile.ZipInfo(n, (2026, 12, 29, 0, 0, 0)); i.create_system = 3; i.external_attr = 0o100644 << 16; i.compress_type = zipfile.ZIP_DEFLATED
        w.writestr(i, open(p, 'rb').read())
print(dst)
