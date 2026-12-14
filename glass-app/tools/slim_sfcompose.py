"""把 Glasmio 自带的完整 SF Symbols 库（约 75 MB）裁成只含用到的图标。
用到的 = 我们代码里的图标名 + SfSymbol 枚举（底栏）+ Glasmio 各控件源码里写死的图标名。
每个图标连同它引用的粗细变体（variants/<哈希>）、本地化版本一起保留；名称表只留保留下来的，
没打包的名字查不到就返回空，Glasmio 会不画，而不是去读不存在的文件崩溃。

用法：python3 slim_sfcompose.py <原 sfcompose 目录> <输出目录> <源码目录...>"""
import gzip, io, os, re, sys

src, out, *roots = sys.argv[1:]
SHARD = 1024 * 1024

def lines(name):
    return gzip.open(os.path.join(src, name), 'rt', encoding='utf-8').read().splitlines()

index = {}
for l in lines('index.sfc')[1:]:
    p, s, o, n = l.split('\t')
    index[p] = (int(s), int(o), int(n))
shards = {}
def payload(p):
    s, o, n = index[p]
    if s not in shards:
        shards[s] = open(os.path.join(src, f'{s}.sfc'), 'rb').read()
    return shards[s][o:o + n]

alias = {}
for l in lines('names.sfc'):
    a, _, c = l.partition('\t')
    alias[a] = c or a

# 1. 源码里出现的图标名
literal = re.compile(r'"([a-z0-9][a-z0-9.]*)"')
wanted = set()
for root in roots:
    for d, _, files in os.walk(root):
        for f in files:
            # 图标目录（自动生成，列着全部名字）不算“用到”
            if f.endswith(('.kt', '.java')) and 'Catalog' not in f:
                wanted |= {m for m in literal.findall(open(os.path.join(d, f), encoding='utf-8').read()) if m in alias}
canon = {alias[n] for n in wanted}

# 2. 对应的符号文件，加上同名的本地化版本（如 xxx.ar / xxx.zh / xxx.rtl）
locale_tail = re.compile(r'^([a-z]{2,3}(-[a-z0-9]+)?|rtl)$')
# symbols/index.json 是总目录（名字像图标，不能当图标过滤掉），缺了它所有图标都加载失败
keep = {'symbols/index.json', 'symbols/resource-selection.json.sfgz'} | {p for p in index if p.startswith('symbols/fill-images/')}
for p in index:
    m = re.fullmatch(r'symbols/([^/]+)\.json', p)
    if not m:
        continue
    base = m.group(1)
    for c in canon:
        if base == c or (base.startswith(c + '.') and locale_tail.match(base[len(c) + 1:])):
            keep.add(p)

# 3. 顺着引用把粗细变体也带上（变体里也可能再引用别的变体）
variant = {p.split('/')[-1].split('.')[0]: p for p in index if p.startswith('symbols/variants/')}
todo = [p for p in keep if p.endswith('.json')]
while todo:
    data = payload(todo.pop())
    try:
        data = gzip.decompress(data)
    except OSError:
        pass
    for h in set(re.findall(rb'[0-9a-f]{24}', data)):
        p = variant.get(h.decode())
        if p and p not in keep:
            keep.add(p)
            todo.append(p)

# 4. 重新分片写出
os.makedirs(out, exist_ok=True)
for f in os.listdir(out):
    os.remove(os.path.join(out, f))
rows, shard, buf = [], 0, io.BytesIO()
for p in sorted(keep):
    data = payload(p)
    if buf.tell() and buf.tell() + len(data) > SHARD:
        open(os.path.join(out, f'{shard}.sfc'), 'wb').write(buf.getvalue())
        shard, buf = shard + 1, io.BytesIO()
    rows.append(f'{p}\t{shard}\t{buf.tell()}\t{len(data)}')
    buf.write(data)
open(os.path.join(out, f'{shard}.sfc'), 'wb').write(buf.getvalue())
kept_names = {re.fullmatch(r'symbols/([^/]+)\.json', p).group(1) for p in keep if re.fullmatch(r'symbols/[^/]+\.json', p)}
names = [f'{a}\t{c}' if a != c else a for a, c in alias.items() if c in kept_names]
for name, text in (('index.sfc', 'GSFC1\n' + '\n'.join(rows) + '\n'), ('names.sfc', '\n'.join(names) + '\n')):
    open(os.path.join(out, name), 'wb').write(gzip.compress(text.encode(), compresslevel=9, mtime=0))
size = sum(os.path.getsize(os.path.join(out, f)) for f in os.listdir(out))
print(f'图标 {len(kept_names)} 个（源码里 {len(canon)} 个名字），文件 {len(keep)} 个，{size / 1e6:.1f} MB，分片 {shard + 1} 个')
