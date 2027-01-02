"""索尼 DSEE 库的改动：
1) 要的系统库从 libcutils / libutils / libaudioutils / libmedia_helper / libc++ 换成我们自己的 libsdsee.so（见 rt.c），
   要从里面找的函数名第一个字符换成 D，免得和系统的同名函数互相顶替；
2) 参数文件从 /product/etc/parameter/ 改到 /odm/etc/dolby/（多出来的斜杠不影响，用来凑一样的长度；这个目录系统本来就有，不用新建）：音频 HAL 读不了 product 分区里的新文件；
3) ne10_init 不再读 /proc/cpuinfo 看有没有 NEON：音频服务不一定有权限读，读不到整个 DSEE 就用不了，而 arm64 手机一定有。"""
import hashlib, struct
SHA = '9e399595d342063fdc3df8ee43d88497e50e788b7ab37c150885e8234872b48e'
OWN = ('libcutils.so', 'libutils.so', 'libaudioutils.so', 'libmedia_helper.so', 'libc++.so')
OLD, NEW = b'/product/etc/parameter/', b'/odm/etc/////////dolby/'

INIT, INIT_DSP, INIT_IMG = 0x53e38, 0x1135c0, 0x1135d0      # ne10_init，ne10_init_dsp@plt，ne10_init_imgproc@plt


def patch(src):
    assert hashlib.sha256(src).hexdigest() == SHA, 'DSEE 库的版本没见过'
    b = bytearray(src)
    phoff, = struct.unpack_from('<Q', b, 0x20); n, = struct.unpack_from('<H', b, 0x38)
    ph = [struct.unpack_from('<IIQQQQQQ', b, phoff + i * 56) for i in range(n)]
    off = lambda va: next(va - p[3] + p[2] for p in ph if p[0] == 1 and p[3] <= va < p[3] + p[5])
    dyn = next(p for p in ph if p[0] == 2)
    tags = [(k,) + struct.unpack_from('<qQ', b, k) for k in range(dyn[2], dyn[2] + dyn[5], 16)]
    st = off(next(v for _, t, v in tags if t == 5)); name = lambda v: bytes(b[st + v:b.index(0, st + v)]).decode()
    need = [(k, v, name(v)) for k, t, v in tags if t == 1]
    assert set(OWN) <= {x[2] for x in need}
    at = next(v for _, v, s in need if s == 'libmedia_helper.so')
    for k, v, s in need:
        if s in OWN: struct.pack_into('<qQ', b, k, 1, at)
    # 要从自己的库里找的函数：没有 @LIBC / @LIBLOG 版本的未定义符号（版本号 1 = 全局）
    sym, ver = off(next(v for _, t, v in tags if t == 6)), off(next(v for _, t, v in tags if t == 0x6ffffff0))
    count = (st - sym) // 24; names = {}
    strsz = next(v for _, t, v in tags if t == 10)
    for i in range(1, count):
        nm, info, other, shn, val, size = struct.unpack_from('<IBBHQQ', b, sym + i * 24)
        if nm >= strsz or nm + st + 1 > len(b): break
        v, = struct.unpack_from('<H', b, ver + i * 2); names.setdefault(nm, []).append((shn, v & 0x7fff))
    own = [nm for nm, u in names.items() if u[0] == (0, 1)]
    for nm in own:
        assert all(u == (0, 1) for u in names[nm]) and b[st + nm - 1] == 0, '名字和别的符号共用'   # 名字独占一段才能改
        b[st + nm:st + nm + 1] = b'D'
    b[st + at:st + at + 18] = b'libsdsee.so'.ljust(18, b'\0')
    bl = lambda at, to: 0x94000000 | (to - at) >> 2 & 0x3ffffff
    o = off(INIT); assert b[o:o + 8] == bytes.fromhex('fd7bbda9fc5701a9')
    struct.pack_into('<8I', b, o, 0xa9bf7bfd, 0x52800000, bl(INIT + 8, INIT_DSP), 0x52800000, bl(INIT + 16, INIT_IMG),   # stp；mov w0, #0（有 NEON）
                     0x52800000, 0xa8c17bfd, 0xd65f03c0)                                                                 # 返回 0
    assert b.count(OLD) == 2 and len(OLD) == len(NEW)
    return bytes(b.replace(OLD, NEW))
