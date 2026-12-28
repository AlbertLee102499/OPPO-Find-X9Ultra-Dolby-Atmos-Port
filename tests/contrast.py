#!/usr/bin/env python3
"""App 里白字压在彩色底上的地方，对比度都要到 4.5:1（苹果《人机界面指南》对小字的要求）。
颜色直接从源码里读，改了颜色跑一下就知道行不行：python3 tests/contrast.py
"""
import re
import sys
from pathlib import Path

SRC = Path(__file__).resolve().parent.parent / 'glass-app/proj/app/src/main/kotlin/org/lunaris/dolby/glass'


def luminance(rgb):
    def linear(v):
        v /= 255
        return v / 12.92 if v <= 0.04045 else ((v + 0.055) / 1.055) ** 2.4
    r, g, b = (linear((rgb >> s) & 255) for s in (16, 8, 0))
    return 0.2126 * r + 0.7152 * g + 0.0722 * b


def contrast(a, b):
    a, b = sorted((luminance(a), luminance(b)), reverse=True)
    return (a + 0.05) / (b + 0.05)


def main():
    page = (SRC / 'Page.kt').read_text(encoding='utf-8')
    music = (SRC / 'AppleMusicStyle.kt').read_text(encoding='utf-8')
    color = r'Color\(0xFF([0-9A-F]{6})\)'
    # 选中的场景块：每个场景三种颜色，第三种是底色
    tiles = [(m[4].strip(), int(m[3], 16)) for m in re.finditer(rf'SceneColor\({color}, {color}, {color}\),\s*//(.*)', page)]
    plain = re.search(rf'PlainScene = SceneColor\({color}, {color}, {color}\)', page)
    red = re.search(rf'val tile\b.*?{color}', music)
    if len(tiles) != 7 or not plain or not red:
        sys.exit(f'源码的写法变了，没读全颜色：场景 {len(tiles)} 个')
    tiles += [('杜比关着', int(plain[3], 16)), ('Apple Music 配色', int(red[1], 16))]
    bad = 0
    for name, rgb in tiles:
        c = contrast(rgb, 0xFFFFFF)
        ok = c >= 4.5
        bad += not ok
        print(f'{"通过" if ok else "不够"}  {c:5.2f}:1  #{rgb:06X}  {name}')
    print(f'{len(tiles) - bad} 个通过，{bad} 个不够')
    return bad > 0


if __name__ == '__main__':
    sys.exit(main())
