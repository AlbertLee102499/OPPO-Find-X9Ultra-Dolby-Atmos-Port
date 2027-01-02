/*
 * 杜比音效外壳（libswdapaidl.so）和音效核心（libswdap.so）之间的转接层：声音进杜比之前，先经过索尼 DSEE 补高频。
 *
 * 外壳本来直接打开 libswdap.so、取 AELI；带 DSEE 的包把外壳里的文件名改成 libsdsee.so（build.py），由这里再去打开 libswdap.so。
 * 除了处理声音，所有调用原样转给杜比核心。DSEE 关着、加载不了、或格式不合适时，声音也原样转过去，逐位相同。
 *
 * 什么时候生效：属性 debug.mio.dsee 是 1（有损音乐）或 2（高码率），输出是耳机（有线、USB、蓝牙），48 kHz、双声道、float。
 * 扬声器不处理：DSEE 补的是 16 kHz 以上，手机喇叭放不出来，白白多出延迟。
 *
 * 延迟：DSEE 一次只收 1024 帧，要攒一块（1024 帧），它自己还有 2589 帧，一共约 75 ms。系统不知道这段延迟，所以看视频、玩游戏会对不上。
 *
 * 线程：加载库、读参数文件、建实例都在单独的控制线程里做，等属性变化时才醒；处理声音的线程只用原子变量交接，不拿锁、不分配内存。
 * 开、关、换档时，在原声和处理过的声音之间渐变，不会咔哒响。
 */
typedef unsigned long ul; typedef unsigned int u32; typedef int i32; typedef unsigned char u8; typedef float f32;
void *calloc(ul, ul); void free(void *); void *memcpy(void *, const void *, ul);
void *dlopen(const char *, int); void *dlsym(void *, const char *); char *dlerror(void);
int pthread_create(long *, const void *, void *(*)(void *), void *); int pthread_detach(long);
typedef struct { int v[10]; } mutex;
int pthread_mutex_lock(mutex *); int pthread_mutex_unlock(mutex *);
int usleep(u32);
int __android_log_print(int, const char *, const char *, ...);
const void *__system_property_find(const char *);
void __system_property_read_callback(const void *, void (*)(void *, const char *, const char *, u32), void *);
struct ts { long s, n; };
_Bool __system_property_wait(const void *, u32, u32 *, const struct ts *);
#define LOG(p, ...) __android_log_print(p, "MioDsee", __VA_ARGS__)

#define CORE "/vendor/lib64/soundfx/libswdap.so"
#define DSEE "/vendor/lib64/soundfx/libsonydseeaudioresampler.so"
#define PROP "debug.mio.dsee"

/* ---- 旧音效接口 ---- */
struct audio_buffer { ul frames; f32 *raw; };
struct itf {
    i32 (*process)(void *, struct audio_buffer *, struct audio_buffer *);
    i32 (*command)(void *, u32, u32, void *, u32 *, void *);
    i32 (*get_descriptor)(void *, void *);
    i32 (*process_reverse)(void *, struct audio_buffer *, struct audio_buffer *);
};
struct aeli {
    u32 tag, version; const char *name, *implementor;
    i32 (*create)(const void *, i32, i32, void **);
    i32 (*release)(void *);
    i32 (*get_descriptor)(const void *, void *);
    i32 (*create31)(const void *, i32, i32, i32, void **);
};
struct cfg { struct audio_buffer buf; u32 rate, mask; void *prov[3]; u8 format, access; unsigned short valid; };
#define CMD_SET_CONFIG 1
#define CMD_SET_DEVICE 9
#define DEV_HEADPHONE (0x4u | 0x8u | 0x80u | 0x2000u | 0x4000u | 0x4000000u | 0x8000000u)
#define DEV_SPEAKER   (0x1u | 0x2u | 0x400000u)

/* ---- DSEE ---- */
#define BLOCK 1024
#define WARM  4096                  /* 新实例先跑这么多帧再渐变进来：延迟线里还是空的 */
#define FADE  2048
static void (*ds_ctor)(void *, i32, i32), (*ds_param)(void *, i32, i32), (*ds_rate)(void *, i32), (*ds_free)(void *), (*ds_ring_free)(void *);
static i32 (*ds_proc)(void *, const f32 *, f32 *, ul, ul *);
struct engine {
    _Alignas(16) char obj[0x200];   /* AudioResamplerDSEE，实际 0x110 字节 */
    i32 level; u32 pos, age, bad;
    f32 in[BLOCK * 2], out[BLOCK * 2];
};
#define NONE ((struct engine *)1)   /* offer 里没有新东西；0 表示“关掉” */

struct ctx {
    const struct itf *v;            /* 必须在最前面 */
    struct itf **core;
    struct ctx *next;
    /* 控制线程放进 offer，处理线程取走；处理线程把不用的放进 retired，控制线程释放 */
    struct engine *offer, *retired;
    /* 下面只有处理线程用 */
    struct engine *cur, *nxt; _Bool has_next;
    f32 mix;
    /* 命令线程写，处理线程读 */
    u32 fmt_ok, dev;
    f32 tmp[4096 * 2];
};
static mutex lock;                  /* 只保护 list、level 和建实例；处理线程不碰 */
static struct ctx *list;
static i32 level, ds_state;         /* ds_state：0 没加载，1 好了，-1 加载失败 */
static const struct aeli *core;

static _Bool ds_load(void)
{
    if (ds_state) return ds_state > 0;
    void *h = dlopen(DSEE, 2);
    if (h) {
        *(void **)&ds_ctor = dlsym(h, "_ZN7android18AudioResamplerDSEEC1Eii");
        *(void **)&ds_param = dlsym(h, "_ZN7android18AudioResamplerDSEE12setParameterEii");
        *(void **)&ds_rate = dlsym(h, "_ZN7android18AudioResamplerDSEE13setSampleRateEi");
        *(void **)&ds_free = dlsym(h, "_ZN7android18AudioResamplerDSEE10deallocateEv");
        *(void **)&ds_ring_free = dlsym(h, "_ZN7android18AudioResamplerDSEE10RingBufferD1Ev");
        *(void **)&ds_proc = dlsym(h, "_ZN7android18AudioResamplerDSEE11dseeProcessEPKfPfmPm");
    }
    ds_state = h && ds_ctor && ds_param && ds_rate && ds_free && ds_ring_free && ds_proc ? 1 : -1;
    if (ds_state < 0) LOG(6, "load failed: %s", h ? "symbols" : dlerror());
    return ds_state > 0;
}

/* 不能调它的析构函数：里面会从全局的“重采样负载”里减去自己那份，减成负数就主动中止进程，而那份只有它自己的 create() 才加 */
static void engine_free(struct engine *e)
{
    if (!e || e == NONE) return;
    free(*(void **)(e->obj + 0x100)); free(*(void **)(e->obj + 0x108));      /* 这两块它自己忘了释放，每个实例 32 KB */
    ds_free(e->obj); ds_ring_free(e->obj + 0x70); free(e);
}

static struct engine *engine_new(i32 lv)
{
    if (!lv || !ds_load()) return 0;
    struct engine *e = calloc(1, sizeof *e);
    if (!e) return 0;
    e->level = lv;
    ds_ctor(e->obj, 2, 48000);
    ds_param(e->obj, 0x4002, 0x04000000);               /* 编码：AAC */
    ds_param(e->obj, 0x4003, lv == 2 ? 256000 : 128000); /* 码率，决定用哪份参数 */
    ds_rate(e->obj, 48000);                             /* 读参数文件、建实例 */
    if (!e->obj[0x60] || *(i32 *)(e->obj + 0xc0) != BLOCK || *(i32 *)(e->obj + 0x68) != 1) {
        LOG(6, "init failed"); engine_free(e); return 0;
    }
    return e;
}

/* 拿着 lock 时调用 */
static void give(struct ctx *c)
{
    engine_free(__atomic_exchange_n(&c->retired, 0, __ATOMIC_ACQ_REL));
    engine_free(__atomic_exchange_n(&c->offer, engine_new(level), __ATOMIC_ACQ_REL));
}

static void on_prop(void *cookie, const char *name, const char *value, u32 serial)
{
    (void)name; i32 *r = cookie;
    r[0] = (value[0] == '1' || value[0] == '2') && !value[1] ? value[0] - '0' : 0; r[1] = (i32)serial;
}

static void *control(void *arg)
{
    (void)arg;
    const void *pi;
    while (!(pi = __system_property_find(PROP))) usleep(5000000);   /* 模块开机时会设好，一般第一次就有 */
    for (;;) {
        i32 r[2] = { 0, 0 }; u32 now; u32 left = 0;
        __system_property_read_callback(pi, on_prop, r);
        pthread_mutex_lock(&lock);
        if (r[0] != level) {
            level = r[0];
            for (struct ctx *c = list; c; c = c->next) give(c);
            LOG(4, "set level=%d state=%d", level, ds_state);
            left = 5;
        }
        pthread_mutex_unlock(&lock);
        const struct ts second = { 1, 0 };
        while (!__system_property_wait(pi, (u32)r[1], &now, left ? &second : 0) && left) {
            left--;                     /* 换下来的实例等处理线程渐变完再收；没在放声音就留到下次 */
            pthread_mutex_lock(&lock);
            for (struct ctx *c = list; c; c = c->next) engine_free(__atomic_exchange_n(&c->retired, 0, __ATOMIC_ACQ_REL));
            pthread_mutex_unlock(&lock);
        }
    }
    return 0;
}

/* 处理线程：s 进，d 出（可以是同一块），都是双声道 */
static void run(struct ctx *c, const f32 *s, f32 *d, ul n)
{
    for (ul i = 0; i < n; i++, s += 2, d += 2) {
        struct engine *e = c->cur;
        const f32 l = s[0], r = s[1];
        f32 wl = l, wr = r;
        if (e) {
            f32 *p = &e->in[e->pos * 2], *q = &e->out[e->pos * 2];
            wl = q[0]; wr = q[1]; p[0] = l; p[1] = r;
            if (++e->pos == BLOCK) {
                ul got = 0;
                e->pos = 0;
                if (ds_proc(e->obj, e->in, e->out, BLOCK, &got) || got != BLOCK) {
                    if (!e->bad) LOG(6, "process failed");
                    e->bad = 1;
                    for (u32 k = 0; k < BLOCK * 2; k++) e->out[k] = e->in[k];
                }
            }
            if (e->age < WARM) e->age++;
        }
        const _Bool on = e && !e->bad && !c->has_next && e->age >= WARM;
        c->mix += on ? 1.0f / FADE : -1.0f / FADE;
        if (c->mix > 1.0f) c->mix = 1.0f;
        if (c->mix <= 0.0f) {
            c->mix = 0.0f;
            d[0] = l; d[1] = r;
            if (c->has_next && !(c->cur && __atomic_load_n(&c->retired, __ATOMIC_ACQUIRE))) {
                if (c->cur) __atomic_store_n(&c->retired, c->cur, __ATOMIC_RELEASE);
                c->cur = c->nxt; c->has_next = 0;
            }
        } else {
            d[0] = l + (wl - l) * c->mix; d[1] = r + (wr - r) * c->mix;
        }
    }
}

static i32 fx_process(void *self, struct audio_buffer *in, struct audio_buffer *out)
{
    struct ctx *c = self;
    const u32 dev = __atomic_load_n(&c->dev, __ATOMIC_RELAXED);
    const _Bool ok = in && in->raw && __atomic_load_n(&c->fmt_ok, __ATOMIC_RELAXED) && (dev & DEV_HEADPHONE) && !(dev & DEV_SPEAKER);
    if (!c->has_next && __atomic_load_n(&c->offer, __ATOMIC_ACQUIRE) != NONE) {
        c->nxt = __atomic_exchange_n(&c->offer, NONE, __ATOMIC_ACQ_REL);
        c->has_next = c->nxt != NONE;
    }
    if (ok && (c->cur || c->has_next) && in->frames <= sizeof c->tmp / 8) {
        if (out && out->raw == in->raw) run(c, in->raw, in->raw, in->frames);   /* 外壳就是这样用的 */
        else {
            struct audio_buffer b = { in->frames, c->tmp };
            run(c, in->raw, c->tmp, in->frames);
            return (*c->core)->process(c->core, &b, out);
        }
    } else if (!ok && c->cur) {     /* 换到扬声器或多声道：直接停，回来时重新预热 */
        c->mix = 0.0f; c->cur->age = 0;
    }
    return (*c->core)->process(c->core, in, out);
}

static i32 fx_command(void *self, u32 code, u32 size, void *data, u32 *rsize, void *reply)
{
    struct ctx *c = self;
    if (code == CMD_SET_CONFIG && data && size >= 2 * sizeof(struct cfg)) {
        const struct cfg *k = data;
        u32 ok = 1;
        for (u32 i = 0; i < 2; i++) ok &= k[i].rate == 48000 && k[i].mask == 3 && k[i].format == 5;
        __atomic_store_n(&c->fmt_ok, ok, __ATOMIC_RELAXED);
    } else if (code == CMD_SET_DEVICE && data && size >= 4) {
        __atomic_store_n(&c->dev, *(const u32 *)data, __ATOMIC_RELAXED);
    }
    return (*c->core)->command(c->core, code, size, data, rsize, reply);
}
static i32 fx_descriptor(void *self, void *d) { struct ctx *c = self; return (*c->core)->get_descriptor(c->core, d); }
static const struct itf fx_itf = { fx_process, fx_command, fx_descriptor, 0 };

/* ---- 库接口 ---- */
static const struct aeli *get_core(void)
{
    pthread_mutex_lock(&lock);
    if (!core) {
        void *h = dlopen(CORE, 2);
        const struct aeli *a = h ? dlsym(h, "AELI") : 0;
        if (a && a->tag == 0x41454c54) core = a;
        else LOG(6, "no dolby core: %s", h ? "AELI" : dlerror());
        long t;
        if (core && !pthread_create(&t, 0, control, 0)) pthread_detach(t);
    }
    pthread_mutex_unlock(&lock);
    return core;
}

static i32 lib_create(const void *uuid, i32 session, i32 io, void **h)
{
    const struct aeli *a = get_core();
    if (!a) return -19;
    void *in = 0;
    const i32 r = a->create(uuid, session, io, &in);
    if (r) return r;
    struct ctx *c = calloc(1, sizeof *c);
    if (!c) { a->release(in); return -12; }
    c->v = &fx_itf; c->core = in; c->offer = NONE;
    pthread_mutex_lock(&lock);
    c->next = list; list = c;
    if (level) give(c);
    pthread_mutex_unlock(&lock);
    *h = c;
    return 0;
}

static i32 lib_release(void *h)
{
    struct ctx *c = h;
    if (!c) return -22;
    pthread_mutex_lock(&lock);
    for (struct ctx **p = &list; *p; p = &(*p)->next) if (*p == c) { *p = c->next; break; }
    pthread_mutex_unlock(&lock);
    const i32 r = core->release(c->core);       /* 外壳保证这时已经不再处理声音 */
    engine_free(c->cur); engine_free(c->offer); engine_free(c->retired);
    if (c->has_next) engine_free(c->nxt);
    free(c);
    return r;
}
static i32 lib_descriptor(const void *uuid, void *d) { const struct aeli *a = get_core(); return a ? a->get_descriptor(uuid, d) : -19; }

__attribute__((visibility("default"))) const struct aeli AELI = {
    0x41454c54, 3 << 16, "Dolby DAP + DSEE", "mio", lib_create, lib_release, lib_descriptor, 0
};
