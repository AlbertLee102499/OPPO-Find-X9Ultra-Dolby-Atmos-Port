#!/usr/bin/env python3
"""发完新版后，更新 update.json 和 update/changelog.md。

KernelSU 管理器按 module.prop 里的 updateJson 读 main 分支上的 update.json：versionCode 比手机上装的大，
就提示更新，从 zipUrl 下载，更新说明取 update/changelog.md。

所以顺序是：先在 GitHub 上发 v<版本> 这个 Release、传上 dist/ 里的安装包，再运行本脚本，最后提交。
本脚本会先核对 Release 里的包和 dist/ 里的是同一个，对不上就不改。需要登录过的 gh。

用法：python3 tools/update_json.py
"""
import hashlib
import json
import re
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
REPO = 'AlbertLee102499/OPPO-Find-X9Ultra-Dolby-Atmos-Port'
RAW = f'https://raw.githubusercontent.com/{REPO}/main'


def newer_sections(text, announced):
    """CHANGELOG.md 里比 announced 新的各节，新的在前"""
    parts = re.split(r'(?m)^(?=## )', text)[1:]
    names = [re.match(r'## (\S+?)(?=[（：\s]|$)', p)[1] for p in parts]
    if announced not in names:
        sys.exit(f'CHANGELOG.md 里没有 {announced} 这一节')
    return [p.strip() for p in parts[names.index(announced) + 1:]][::-1]


def main():
    prop = dict(l.split('=', 1) for l in (ROOT / 'module/module.prop').read_text(encoding='utf-8').splitlines() if '=' in l)
    version, tag = prop['version'], 'v' + prop['version']
    if prop['updateJson'] != f'{RAW}/update.json':
        sys.exit('module.prop 的 updateJson 不是本仓库的地址')
    package = ROOT / 'dist' / f'dolby_x9ultra-{version}.zip'
    digest = 'sha256:' + hashlib.sha256(package.read_bytes()).hexdigest()
    r = subprocess.run(['gh', 'api', f'repos/{REPO}/releases/tags/{tag}'], capture_output=True, text=True)
    if r.returncode:
        sys.exit(f'还没有 {tag} 这个 Release：{r.stdout or r.stderr}')
    assets = {a['name']: a for a in json.loads(r.stdout)['assets']}
    asset = assets.get(package.name) or next(iter(assets.values()), None)
    if not asset or asset['digest'] != digest:
        sys.exit(f'Release 里的包和 dist/ 里的不是同一个：{ {n: a["digest"] for n, a in assets.items()} }，应为 {digest}')

    path = ROOT / 'update.json'
    old = json.loads(path.read_text(encoding='utf-8'))
    if int(prop['versionCode']) > int(old['versionCode']):
        notes = newer_sections((ROOT / 'CHANGELOG.md').read_text(encoding='utf-8'), old['version'])
        (ROOT / 'update/changelog.md').write_text('\n\n'.join(notes) + '\n', encoding='utf-8', newline='\n')
    meta = {
        'version': version,
        'versionCode': int(prop['versionCode']),
        'zipUrl': asset['browser_download_url'],
        'changelog': f'{RAW}/update/changelog.md',
    }
    path.write_text(json.dumps(meta, ensure_ascii=False, indent=2) + '\n', encoding='utf-8', newline='\n')
    print(json.dumps(meta, ensure_ascii=False, indent=2))


if __name__ == '__main__':
    main()
