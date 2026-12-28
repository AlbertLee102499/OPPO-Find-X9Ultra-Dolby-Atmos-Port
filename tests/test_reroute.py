"""检查“打开空间音频时，把正在放的歌切过去”（enhance/common/direct.sh 对 libaudiopolicyextimpl.so 的改动）。用法：python3 test_reroute.py

系统自己有一遍（checkVirtualizerClientRoutes），漏了 Poweramp 这类用 OpenSL ES 的播放器；这里检查的是厂商另外加的那一遍。
不需要手机：在模拟器里运行手机原来的库和改过的库，造几路正在放的声音，看系统会让哪几路重新选输出。
补丁由 direct.sh 里的函数来打，和手机上一样。依赖：pip install unicorn
"""
import os, struct, subprocess, sys, tempfile
HERE = os.path.dirname(os.path.abspath(__file__)); ROOT = os.path.dirname(HERE)
sys.dont_write_bytecode = True
sys.path.insert(0, os.path.join(HERE, 'swdap'))
from arm64 import Emu, X

STOCK = os.path.join(ROOT, 'stock', 'libaudiopolicyextimpl.so'); EN = os.path.join(ROOT, 'module', 'enhance')
C = '_ZN7android25AudioPolicyManagerExtImpl'
A2DP, SPEAKER, SCO = 0x80, 0x2, 0x20
WHITE = 10600                                           # 在系统的空间音频名单里的应用


def patched(stereo_all):
    """用 direct.sh 自己的函数打补丁"""
    with tempfile.TemporaryDirectory() as d:
        p = os.path.join(d, 'ext.so'); open(p, 'wb').write(open(STOCK, 'rb').read())
        r = subprocess.run(['bash', '-c', '''getprop() { [ "$1" != ro.audio.stereo_spatialization_enabled ] || echo "$ALL"; }
            MODDIR=$EN; LOG=/dev/null; . "$EN/common/policy.sh"; . "$EN/common/direct.sh"; direct_patch_ext "$LIB"; [ "$(policy_hash "$LIB")" = "$DIRECT_EXT_OUT" ]'''],
            env=dict(os.environ, EN=EN, LIB=p, ALL='true' if stereo_all else ''))
        assert r.returncode == 0, '补丁结果和 direct.sh 登记的校验值不一致'
        return open(p, 'rb').read()


def song(uid, mask=3, rate=48000, flags=8, attr=0, stream=3, spatial=False, marked=False):
    """marked：系统只给名单里的应用做的记号，表示这首已经在空间音频里"""
    return dict(uid=uid, mask=mask, rate=rate, flags=flags | (0x40000 if marked else 0), asked=flags, attr=attr, stream=stream, spatial=spatial)


SONGS = {
    '普通歌曲': song(10515), '普通歌曲，没有特别要求': song(10516, flags=0), '名单里的应用': song(WHITE),
    '应用说明不要空间音频': song(10517, attr=0x8000), '低延迟的声音（游戏、按键音）': song(10518, flags=4),
    '7.1.4 的歌': song(10519, mask=0x2d63f), '已经在空间音频里': song(10520, spatial=True), '已经在空间音频里（名单里的）': song(WHITE, spatial=True, marked=True), '不是音乐（铃声、提示音）': song(10521, stream=5),
    '直通 192 kHz': song(10522, rate=192000, flags=1),
}


def run(lib, holo, enabled, device):
    """系统发出“检查要不要切”时，返回被要求重新选输出的那几路。holo 全息音频总开关，enabled 耳机空间音频，device 当前设备"""
    e = Emu([('ext.so', lib)]); uc = e.uc; moved = []
    q = lambda *v: struct.pack('<%dQ' % len(v), *v)
    def fn(name, f):                                    # 给系统其他部分的虚函数做个替身
        a = e.stub_at[name] = e.STUB + 0x1000 + len(e.stub_at) * 16; e.stub_name[a] = name; e.stubs[name] = f; return a
    def table(slots): t = bytearray(0x600); [struct.pack_into('<Q', t, k, v) for k, v in slots.items()]; return e.put(q(e.put(bytes(t))))
    text = lambda s: e.put(s.encode() + b'\0')
    for k in ('C1', 'C2'): e.stubs['_ZN7android7String8%sEPKc' % k] = lambda s: s.wr(s.arg(0), q(text(s.cstr(s.arg(1)))))
    for n in ('_ZN7android7String8D1Ev', '_ZN7android7String8D2Ev', '__android_log_print', '_ZNK7android7RefBase9incStrongEPKv', '_ZNK7android7RefBase9decStrongEPKv'): e.stubs[n] = lambda s: None
    for n in e.stub_at:
        if 'SortedVectorImpl' in n or 'VectorImpl13finish_vector' in n: e.stubs[n] = lambda s: s.arg(0)
    e.stubs['_ZdlPvm'] = lambda s: s.free(s.arg(0))
    e.stubs['strtol'] = lambda s: int(s.cstr(s.arg(0)) or 0)
    ids = {40 + i: (n, s) for i, (n, s) in enumerate(SONGS.items())}

    def ask(s):
        key = s.cstr(s.u64(s.arg(2))); io = s.arg(1) & 0xffffffff
        s.wr(uc.reg_read(X[8]), q(text({'meta_audio_switch': 'true' if holo else 'false'}.get(key) or str(ids[io][1]['uid']))))
    def devices(s):                                     # DeviceVector：40 字节的表、设备类型的集合、一个空表
        at = uc.reg_read(X[8]); node = e.malloc(0x20); s.wr(node, q(0, 0, at + 0x30) + struct.pack('<II', 1, device)); s.wr(at, bytes(0x28) + q(node, node, 1, 0, 0, 0, 0))
    def move(s): v = s.arg(1); a, b = s.u64(v), s.u64(v + 8); moved.extend(ids[i][0] for i in struct.unpack('<%dI' % ((b - a) // 4), s.rd(a, b - a)))
    client, engine = table({0x68: fn('ask', ask), 0x100: fn('move', move)}), table({0x68: fn('devices', devices)})
    e.stubs['_ZN7android17ListWrapperRouter11getInstanceEv'] = lambda s: 1
    e.stubs['_ZN7android17ListWrapperRouter16checkInListByUidEPKci12tMMListMatch'] = lambda s: int(s.cstr(s.arg(1)) == 'spatializer-whitelist' and s.arg(2) == WHITE)

    desc = e.put(bytes(0x200)); nodes = [e.put(bytes(0x30)) for _ in ids]
    for i, (key, (_, s)) in enumerate(ids.items()):
        c = bytearray(0x190); P = lambda o, v: struct.pack_into('<I', c, o, v)
        for o, v in ((0x10, key), (0x14, s['uid']), (0x18, key), (0x28, s['attr']), (0x12c, s['rate']), (0x130, s['mask']), (0x140, s['stream']), (0x14c, s['flags']), (0x150, s['asked'])): P(o, v)
        c[0x186] = s['spatial']
        e.wr(nodes[i], q(0, nodes[i + 1] if i + 1 < len(nodes) else 0, nodes[i - 1] if i else desc + 0xd0, 0, key, e.put(bytes(c))))
    e.wr(desc + 0xc8, q(nodes[0], nodes[0], len(nodes)))
    apm = bytearray(0x500); struct.pack_into('<Q', apm, 0x30, engine); struct.pack_into('<Q', apm, 0x70, client); struct.pack_into('<QQ', apm, 0xa8, e.put(q(13, desc)), 1)
    me = bytearray(0x400); struct.pack_into('<Q', me, 0x50, e.put(bytes(apm))); me[0x124] = 1; me[0x10d] = enabled
    e.call(e.sym(C + '35checkInvalidateForSpatializerOutputEb'), e.put(bytes(me)), 0)
    return moved


ok = bad = 0
def check(name, got, want):
    global ok, bad
    good = sorted(got) == sorted(want); ok += good; bad += not good; print('  %s %s：%s' % ('通过' if good else '失败', name, '、'.join(got) or '没有'), flush=True)


def main():
    old, plain, new = open(STOCK, 'rb').read(), patched(False), patched(True); S = list(SONGS); songs = S[:3]; inside = [n for n in S if n.startswith('已经')]
    print('戴着蓝牙耳机，打开空间音频时，正在放的声音里会切过去的')
    check('手机原来的库，全息音频开着（12 月 23 日真机上就是这样）', run(old, True, True, A2DP), [])
    check('手机原来的库，全息音频关着：只切名单里的应用', run(old, False, True, A2DP), S[2:3])
    check('双声道头部追踪没开的人用的库：和原来一样', run(plain, True, True, A2DP) + run(plain, False, True, A2DP), S[2:3])
    check('改过的库：双声道歌曲都切，别的声音不动', run(new, True, True, A2DP), songs)
    check('改过的库，全息音频关着也一样', run(new, False, True, A2DP), songs)
    print('不该切的时候')
    check('空间音频关着', run(new, True, False, A2DP), [])
    check('换到外放：只把还在空间音频里的双声道歌曲挪出来', run(new, True, True, SPEAKER), inside)
    check('蓝牙通话中也一样', run(new, True, True, SCO), inside)
    print('合计：通过 %d，失败 %d' % (ok, bad)); sys.exit(bool(bad))


if __name__ == '__main__': main()
