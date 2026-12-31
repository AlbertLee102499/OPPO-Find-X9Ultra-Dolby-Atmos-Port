"""检查杜比音效服务收不收设置，以及它要的条件：存设置的目录 /data/vendor/dolby 要在它启动之前建好。用法：python3 test_dsinit.py

2.2.0 及以前，临时 root 下均衡器一直选不了（App 里报 -4），就是因为没人建这个目录：正常开机由 gate.sh 建，临时 root 没有那一步。
不需要手机：dist/ 里最新的模块包，真实的音效核心 libswdap.so 和真实的音效服务 libdlbdsservice.so 都在模拟器里运行，数据库也是真的建在磁盘上。
依赖：pip install unicorn，NDK（用它的 arm64 版 libc++，环境变量 NDK 指定位置）
"""
import glob, os, sqlite3, struct, subprocess, sys, tempfile, zipfile
HERE = os.path.dirname(os.path.abspath(__file__)); ROOT = os.path.dirname(HERE)
sys.dont_write_bytecode = True
sys.path.insert(0, os.path.join(HERE, 'swdap'))
from dsinit import Dms, Link

Z = zipfile.ZipFile(max(glob.glob(os.path.join(ROOT, 'dist', 'dolby_x9ultra-*.zip')), key=os.path.getmtime)); V = 'system/vendor/lib64/'
CORE = [(n, Z.read(V + 'soundfx/' + n)) for n in ('libswdap.so', 'libdapparamstorage.so')]
ON, SCENE2 = struct.pack('<3i', 0, 1, 1), struct.pack('<3i', 0xA000000, 1, 2)      # App 发的：打开杜比；切到 2 号场景
# 另一个进程占着数据库
HOLD = '''import sqlite3, sys
c = sqlite3.connect(sys.argv[1], isolation_level=None); c.execute('BEGIN EXCLUSIVE'); c.execute('CREATE TABLE IF NOT EXISTS hold (a)')
print('占住了', flush=True); sys.stdin.readline(); c.execute('ROLLBACK')'''


class Phone:
    """一台手机：只有调音文件；folder 决定有没有存设置的目录"""
    def __init__(self, tmp, folder):
        self.root = tempfile.mkdtemp(dir=tmp); self.dir = self.root + '/data/vendor/dolby'; self.db = self.dir + '/dax_sqlite3.db'
        os.makedirs(self.root + '/odm/etc/dolby'); os.makedirs(os.path.dirname(self.dir))
        open(self.root + '/odm/etc/dolby/dax-default.xml', 'wb').write(Z.read('system/odm/etc/dolby/dax-default.xml'))
        if folder: os.mkdir(self.dir)

    def service(self):
        """启动一个新的音效服务进程，音效连上来"""
        d = Dms(lambda n: Z.read(V + n), self.root); d.start(); d.register(); return d

    def rows(self, table, where=''):
        with sqlite3.connect(self.db) as c: return c.execute('SELECT * FROM %s %s' % (table, where)).fetchall()


ok = bad = 0
def check(name, cond, note=''):
    global ok, bad
    ok += bool(cond); bad += not cond; print('  %s %s%s' % ('通过' if cond else '失败', name, '' if cond else '：%s' % (note,)), flush=True)


def main():
    with tempfile.TemporaryDirectory() as tmp:
        print('没有目录（从没正常开过机的临时 root）')
        p = Phone(tmp, False); d = Dms(lambda n: Z.read(V + n), p.root); d.start(); k = Link(CORE, d); r = k.app(ON)
        check('音效照样连得上服务，但写设置被拒绝（-19，App 看到的就是 -4）', r == -19 and 'registerClient(6)' in k.calls and k.calls[-1] == 'setDapParam → -19', (r, k.calls))
        check('原因是打不开数据库，服务自己的日志里写着', d.opened == [('/data/vendor/dolby/dax_sqlite3.db', 14)] and any('No profiles found' in l for l in d.e.log), d.opened)
        os.mkdir(p.dir); d.register(); check('这时才补上目录：没用，音效重连也没用', d.set_param(ON)[0] == -19)
        check('补上目录，再换新的服务进程：收了', p.service().set_param(ON) == (0, 1))

        print('有目录（正常开机；2.2.1 起临时 root 也是）')
        p = Phone(tmp, True); d = Dms(lambda n: Z.read(V + n), p.root); d.start(); k = Link(CORE, d); r = k.app(ON)
        check('写设置成功', r == 0 and k.calls[-1] == 'setDapParam → 0', (r, k.calls))
        n = [len(p.rows(t, "WHERE custom_name='default'")) for t in ('profiles', 'ieq_presets', 'geq_presets')]; check('数据库建好了：8 个场景、3 个智能均衡、8 组均衡器', n == [8, 3, 8], n)
        d.deliver(SCENE2); got = p.rows('configuration', "WHERE key='Profile'")[0][2]; check('切场景会存进数据库', got == '2', got)
        d = p.service(); check('下次启动直接用，不重建，场景还在', d.set_param(ON)[0] == 0 and not any('has been updated' in l for l in d.e.log) and p.rows('configuration', "WHERE key='Profile'")[0][2] == '2')

        print('数据库有问题')
        half = open(p.db, 'rb').read(); open(p.db, 'wb').write(half[:len(half) // 2]); d = p.service()
        check('文件坏了：拒绝，日志里写着 No profiles found（tmproot.sh 靠它判断）', d.set_param(ON)[0] == -19 and any('No profiles found' in l for l in d.e.log))
        os.remove(p.db); check('挪开坏的，换新的服务进程：重建，收了', p.service().set_param(ON)[0] == 0)
        h = subprocess.Popen([sys.executable, '-c', HOLD, p.db], stdin=subprocess.PIPE, stdout=subprocess.PIPE, text=True); h.stdout.readline(); d = p.service(); a = d.set_param(ON)[0]
        h.communicate('\n'); d.register(); b = d.set_param(ON)[0]; check('第一次打开时正被占着：一直拒绝，换新的服务进程才行', (a, b, p.service().set_param(ON)[0]) == (-19, -19, 0), (a, b))
    print('通过 %d，失败 %d' % (ok, bad)); sys.exit(bad > 0)


if __name__ == '__main__': main()
