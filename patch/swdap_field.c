/*
 * 声场扩展和虚拟低音的参数处理、外放的低音谐波，放在杜比音效核心 libswdap.so 里没人调用的 dap_cpdp_clear 上
 * （说明见 patch_libs.py 的“补丁 4”）。编译要求见 build_hook.sh。
 *
 * 一、参数（field_param）
 *
 * App 能写的参数里没有扬声器夹角和低音强度。借用 113 号参数（核心里叫 vssd，耳机环绕的“声源距离”）带过来：
 * 它按输出分别存，服务收 4～160；原来的值不超过 64，而且用我们这份调音文件时改了没有任何变化。
 *   不超过 99      原来的意思
 *   100 + 宽度*4 + 低音   扬声器：宽度 0～3 对应前方扬声器夹角 原值 / 14 / 10 / 7 度（夹角越小，越往外推），
 *                          同时和耳机一样压低中间声道（swdap_wide.S），所以不开虚拟环绕也有效；低音 0～3 见下面
 *   120 + 宽度     耳机：只压低中间声道
 *
 * 二、低音谐波（bass_pre）：低音 1～3
 *
 * 杜比自己的虚拟低音只处理 76～166 Hz，最多做到 4 次谐波。很多歌的鼓和贝斯在 40～70 Hz，4 次谐波还不到 280 Hz，
 * 手机喇叭照样放不出来，所以增益拉到最大也听不出多少区别（1.7.0-pma120.3 就是这样）。
 * 这里在声音进杜比之前，取 30～120 Hz 的低音削波，得到一长串谐波，只留 180～700 Hz 加回左右声道。
 * 削波前按包络归一化，所以音量大小不影响谐波的比例。加在杜比之前，后面照常经过它给喇叭做的均衡和限幅。
 *
 * 三、诊断：系统日志里标签 DolbyField。收到设置时写一行 set；播放时写 play，是核心正在用的档位和刚过去约 1 秒的音量：
 * 改设置或换声音格式后满 2 秒一行，之后 10 秒一行；属性 debug.mio.dolby.field 变了（模块页面打开时会改它）就马上写。
 * 没在播放、声音没经过杜比、没设过档位时都不写。
 *
 * 状态放在处理实例（Dap2Process）后面加长的内存里。参数线程和处理线程拿的是同一把锁（swdap.S），不会同时进来。
 */
typedef unsigned int u32;
typedef float f32;

/* dolby::BufferProvider + 8，就是杜比的 dlb_buffer */
struct buf { u32 ch; long stride; u32 type; f32 **data; u32 frames; };

struct svf { f32 a, b; };
struct bass {                       /* 第一次用时清零 */
    u32 magic, code, ch, fs;        /* 上次的档位和格式 */
    f32 gain, env, tilt;
    struct svf z[6];                /* 去次声、低通两级、高通两级、低通 */
    f32 in2, add2;                  /* 诊断用：低音、谐波最近约 1 秒的平均功率 */
    u32 left;                       /* 再放多少帧就写一行 */
    int asked;                      /* 上次看到的 debug.mio.dolby.field */
};
#define FIELD(p, off, T) (*(T *)((char *)(p) + (off)))
#define OBJ_INST   0x30             /* 杜比处理实例 */
#define OBJ_FS     0x38             /* 采样率 */
#define OBJ_CODE   0x12c            /* 档位，0 表示没设过。这里和下面几项 swdap_wide.S 也用 */
#define OBJ_LP     0x2f8            /* 中间声道的低频、现在压低多少 */
#define OBJ_ANGLE  0x300            /* 调音文件里的夹角 */
#define OBJ_GAIN   0x304            /* 调音文件里的虚拟低音总增益 */
#define OBJ_TMP    0x308            /* 换掉的值 */
#define OBJ_VBM    0x30c            /* 杜比自己的虚拟低音：0 关，3 开 */
#define OBJ_OUT    0x310            /* 输出：0 扬声器，1 耳机 */
#define OBJ_BASS   0x314
#define OBJ_SIZE   0x370
#define MAGIC      0x42415353u
#define ASK        "debug.mio.dolby.field"
_Static_assert(OBJ_BASS + sizeof(struct bass) <= OBJ_SIZE, "实例加长得不够");

#ifdef HOST
#include <math.h>
#define android_log(...) ((void)0)
#define property_get_int32(k, d) (d)
static void set_angle(void *i, int v) { (void)i; (void)v; }
static void set_gain(void *i, int v) { (void)i; (void)v; }
#else
int android_log(int prio, const char *tag, const char *fmt, ...);
int property_get_int32(const char *key, int def);
f32 log10f(f32);
void set_angle(void *inst, int v);
void set_gain(void *inst, int v);
#endif

static int angle_for(u32 code, int raw)
{
    u32 w = code - 100 < 16 ? (code - 100) >> 2 : 0;
    return w == 0 ? raw : w == 1 ? 14 : w == 2 ? 10 : 7;
}
/* 杜比自己的虚拟低音也跟着提一点：它做 76 Hz 以上的音比较干净。上限是 0 */
static int gain_for(u32 code, int raw)
{
    u32 b = code - 100 < 16 ? code & 3 : 0;
    return b == 0 ? raw : b == 1 ? -85 : 0;
}

/* setParam 检查完参数之后先问这里。返回要用的值的地址；返回 0 表示已经处理完，原来的代码不用管 */
const int *field_param(void *t, u32 tag, const int *v)
{
    u32 *code = &FIELD(t, OBJ_CODE, u32);
    int *tmp = &FIELD(t, OBJ_TMP, int);
    if (tag == 0x61736664) {                    /* dfsa */
        FIELD(t, OBJ_ANGLE, int) = *v;
        *tmp = angle_for(*code, *v);
        return tmp;
    }
    if (tag == 0x676f6276) {                    /* vbog */
        FIELD(t, OBJ_GAIN, int) = *v;
        *tmp = gain_for(*code, *v);
        return tmp;
    }
    if (tag == 0x6d6276) {                      /* vbm */
        FIELD(t, OBJ_VBM, int) = *v;
        return v;
    }
    if (tag == 0x6d6f64) {                      /* dom：[虚拟环绕, 输出, …]，至少 3 个数 */
        FIELD(t, OBJ_OUT, int) = v[1];
        return v;
    }
    if (tag != 0x64737376) return v;            /* vssd */
    if (*v < 100 && !*code) return v;           /* 没用过新档位，照原来的走 */
    u32 now = *v < 100 ? 100 : *v;
    if (!*code) FIELD(t, OBJ_LP, unsigned long) = 0;
    *code = now;
    void *inst = FIELD(t, OBJ_INST, void *);
    set_angle(inst, angle_for(now, FIELD(t, OBJ_ANGLE, int)));
    set_gain(inst, gain_for(now, FIELD(t, OBJ_GAIN, int)));
    android_log(4, "DolbyField", "set code=%u", now);
    return 0;
}

/* tan(πf/fs)，f 远小于 fs 时三阶就够准 */
static inline f32 tan_pi(f32 f, f32 fs) { f32 w = 3.14159265f * f / fs; return w + w * w * w * (1.f / 3); }

/* 二阶状态变量滤波器，k = 1/Q。返回低通，*hp 是高通 */
static inline f32 step(struct svf *s, f32 x, f32 g, f32 k, f32 a1, f32 *hp)
{
    f32 v3 = x - s->b, v1 = a1 * (s->a + g * v3), v2 = s->b + g * v1;
    s->a = 2 * v1 - s->a;
    s->b = 2 * v2 - s->b;
    *hp = x - k * v1 - v2;
    return v2;
}
static inline f32 clip(f32 x)       /* 近似 tanh */
{
    if (x > 3) return 1;
    if (x < -3) return -1;
    return x * (27 + x * x) / (27 + 9 * x * x);
}

#ifndef DRIVE
#define LOW_HZ 120.f
#define OUT_LO 180.f
#define OUT_HI 700.f
#define DRIVE  8.f
#define SKEW   .3f
#define TILT_HZ 60.f
#define G1 2.8f
#define G2 4.8f
#define G3 8.f
#endif

static int decibel(f32 power)
{
#ifdef HOST
    (void)power; return 0;
#else
    return power > 1e-12f ? (int)(10 * log10f(power) - .5f) : -120;
#endif
}

/* 每段声音进杜比之前（代替 process 里的 dap_cpdp_prepare，见 swdap_wide.S 的 hook_pre）。没设过档位时马上返回，声音不变 */
void bass_pre(void *t, struct buf *in)
{
    u32 code = FIELD(t, OBJ_CODE, u32);
    if (!code) return;
    struct bass *s = &FIELD(t, OBJ_BASS, struct bass);
    u32 fs = FIELD(t, OBJ_FS, u32), ch = in->ch, n = in->frames;
    if (s->magic != MAGIC) {
        for (u32 i = 0; i < sizeof *s / 4; i++) ((volatile u32 *)s)[i] = 0;
        s->magic = MAGIC;
        s->asked = property_get_int32(ASK, 0);
    }
    if (code != s->code || ch != s->ch || fs != s->fs) {
        s->code = code; s->ch = ch; s->fs = fs;
        s->left = 2 * fs; s->in2 = s->add2 = 0;
    }
    if (!n) return;
    f32 in2 = 0, add2 = 0;
    u32 lv = code - 100 < 16 ? code & 3 : 0;            /* 100 是 4 的倍数 */
    const f32 to = lv == 0 ? 0 : lv == 1 ? G1 : lv == 2 ? G2 : G3;
    if (ch >= 2 && in->type == 7 && fs >= 32000 && (to != 0 || s->gain != 0)) {
        const f32 r = fs;
        const f32 g0 = tan_pi(32, r), g1 = tan_pi(LOW_HZ, r), g2 = tan_pi(OUT_LO, r), g3 = tan_pi(OUT_HI, r);
        const f32 kb = 1.41421f, k1 = 1.84776f, k2 = .76537f;   /* 后两个合成四阶巴特沃斯 */
#define A1(g, k) (1 / (1 + (g) * ((g) + (k))))
        const f32 a0 = A1(g0, kb), a1 = A1(g1, k1), a2 = A1(g1, k2), a3 = A1(g2, k1), a4 = A1(g2, k2), a5 = A1(g3, kb);
        const f32 rel = 1 - 14 / r, ramp = 60 / r;              /* 包络约 70 毫秒落下；换档约 16 毫秒 */
        const f32 slope = 6.2831853f * TILT_HZ / r;
        f32 gain = s->gain, env = s->env, tilt = s->tilt, hp;
        struct svf z0 = s->z[0], z1 = s->z[1], z2 = s->z[2], z3 = s->z[3], z4 = s->z[4], z5 = s->z[5];
        const long d = in->stride;
        f32 *l = in->data[0], *q = in->data[1], *c = ch >= 6 ? in->data[2] : 0, *w = ch >= 6 ? in->data[3] : 0;
        for (u32 i = 0; i < n; i++, l += d, q += d) {
            f32 x = .5f * (*l + *q);
            if (c) { x += .7f * *c + *w; c += d; w += d; }      /* 多声道：中置和低音声道也算进来 */
            step(&z0, x, g0, kb, a0, &x);
            x = step(&z1, x, g1, k1, a1, &hp);
            x = step(&z2, x, g1, k2, a2, &hp);
            x = tilt += (x - tilt) * slope;                     /* 越低的音，落在喇叭放得出的范围里的谐波越弱，这里给它多一点 */
            f32 m = x < 0 ? -x : x;
            env *= rel;
            if (m > env) env = m;
            f32 y = env * clip(DRIVE * (x / (env + 1e-4f) + SKEW));
            step(&z3, y, g2, k1, a3, &y);
            step(&z4, y, g2, k2, a4, &y);
            y = step(&z5, y, g3, kb, a5, &hp);
            gain += (to - gain) * ramp;
            y *= gain;
            *l += y;
            *q += y;
            in2 += x * x;
            add2 += y * y;
        }
        if (to == 0 && gain < 1e-4f) gain = 0;
        s->gain = gain; s->env = env; s->tilt = tilt;
        s->z[0] = z0; s->z[1] = z1; s->z[2] = z2; s->z[3] = z3; s->z[4] = z4; s->z[5] = z5;
        /* 静音时把极小的数清掉；送来的声音里有坏数据时从头来 */
        f32 *p = &s->env, bad = add2 * 0;
        for (u32 i = 0; i < 14; i++) {
            f32 a = p[i] < 0 ? -p[i] : p[i];
            if (a < 1e-15f) p[i] = 0;
            bad += a * 0;
        }
        if (bad != 0) { for (u32 i = 0; i < 14; i++) ((volatile f32 *)p)[i] = 0; s->gain = in2 = add2 = 0; }
    }
    f32 part = n < fs ? (f32)n / fs : 1;
    s->in2 += (in2 / n - s->in2) * part;
    s->add2 += (add2 / n - s->add2) * part;
    int ask = property_get_int32(ASK, 0);
    s->left = s->left > n ? s->left - n : 0;
    if (ask != s->asked || !s->left) {
        s->asked = ask;
        s->left = 10 * fs;
        android_log(4, "DolbyField", "play code=%u out=%d fs=%u ch=%u vbm=%d low=%d add=%d", code, FIELD(t, OBJ_OUT, int), fs, ch,
                    FIELD(t, OBJ_VBM, int), decibel(s->in2), decibel(s->add2));
    }
}
