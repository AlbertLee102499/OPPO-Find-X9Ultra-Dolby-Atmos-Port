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
 *   120 + 风格*4 + 宽度   耳机：宽度只压低中间声道；风格见“四”。核心里记成 120 + 宽度，风格另记
 *   132 + 低音     扬声器：横屏环绕（xtc）。核心里记成 100 + 低音，另记一个开关，所以宽度的两种做法都不起作用
 *
 * 二、低音谐波（bass_pre）：低音 1～3
 *
 * 杜比自己的虚拟低音只处理 76～166 Hz，最多做到 4 次谐波。很多歌的鼓和贝斯在 40～70 Hz，4 次谐波还不到 280 Hz，
 * 手机喇叭照样放不出来，所以增益拉到最大也听不出多少区别（1.7.0-pma120.3 就是这样）。
 * 这里在声音进杜比之前另外做一份，加回左右声道，后面照常经过杜比给喇叭做的均衡和限幅。
 *
 * 做法：把 30～125 Hz 分成 5 段，每段用复数谐振器取出这一段低音的幅度和相位，直接把相位乘上倍数，得到干净的谐波：
 * 60 Hz 以上的低音取 2、3、4 次；更低的先升一个八度再取，也就是 4、6、8 次。大多落在 150～450 Hz，手机喇叭放得出来。
 * 两条规矩，都是为了不破音（1.7.0-pma120.4 靠削波得到一长串谐波，又加得太多，低音重的歌听起来就是破音）：
 *   不削波，也不要更高的谐波；鼓和贝斯同时响时各走各的段，互相干扰少。
 *   谐波的量跟着歌走：喇叭放得出的范围（300 Hz 以上）里，谐波平均最多是歌本身的 0.4 / 0.57 / 0.8 倍，低音再重也不会盖过歌。
 * 幅度都是按比例算的，音量大小不影响效果。
 *
 * 三、横屏环绕（xtc）：串扰消除。只给左右声道的差加一条 FIR（xtc_design.py 算出来的），中间声道只延时，人声音色不变。
 * 也加在杜比之前，后面照常经过杜比给两个喇叭做的均衡和限幅。只处理 48 kHz 双声道；杜比自己的虚拟环绕开着时让开，不叠加。
 *
 * 四、耳机空间风格（room）：0 标准、1 清澈、2 房间。只在杜比的耳机虚拟环绕开着时有意义，改的是它的房间参数
 * （dap_cpdp_advanced_headphone_virtualizer_rendering_config）。原厂 8 个数的后三个分别管前方、中置、环绕声道放在什么房间里：
 * 0 不加房间，1 回声最少，3 中等（原厂三个都是 3），2 最多。
 *   清澈 1/0/1：左右分得和标准一样开，回声少约 7 dB；中置不加房间，人声不变味
 *   房间 2/2/2：回声多约 7 dB
 * 传空指针就是出厂值，所以标准和没设过时逐位相同。实例重建后参数会重发，每次都要重新写。
 *
 * 五、诊断：系统日志里标签 DolbyField。收到设置时写一行 set；播放时写 play，是核心正在用的档位和刚过去约半秒的音量
 * （low 低音，add 加上的谐波，song 歌本身；后两个只算喇叭放得出的 300 Hz 以上）：
 * 改设置或换声音格式后满 2 秒一行，之后 10 秒一行；属性 debug.mio.dolby.field 变了（模块页面打开时会改它）就马上写。
 * 没在播放、声音没经过杜比、没设过档位时都不写。
 *
 * 状态放在处理实例（Dap2Process）后面加长的内存里。参数线程和处理线程拿的是同一把锁（swdap.S），不会同时进来。
 */
typedef unsigned int u32;
typedef float f32;

/* dolby::BufferProvider + 8，就是杜比的 dlb_buffer */
struct buf { u32 ch; long stride; u32 type; f32 **data; u32 frames; };

#include "xtc_taps.h"
struct svf { f32 a, b; };
#define BANDS 5
struct bass {                       /* 第一次用时清零 */
    u32 magic, code, ch, fs;        /* 上次的档位和格式 */
    u32 left;                       /* 再放多少帧就写一行 */
    int asked;                      /* 上次看到的 debug.mio.dolby.field */
    f32 gain;                       /* 谐波现在乘多少 */
    f32 low, harm, song;            /* 最近约半秒的平均功率：低音；没乘 gain 的谐波、歌本身在喇叭放得出的范围里的部分 */
    struct svf hs, hh;              /* 量 song、harm 用的高通 */
    f32 z[BANDS][4];                /* 各段的两级谐振器：实部、虚部 */
    f32 mix;                        /* 横屏环绕：0 关，1 开，中间是在过渡 */
    f32 mid[XTC_DELAY], side[XTC_TAPS];
    u32 pos;
};
#define FIELD(p, off, T) (*(T *)((char *)(p) + (off)))
#define OBJ_INST   0x30             /* 杜比处理实例 */
#define OBJ_FS     0x38             /* 采样率 */
#define OBJ_CODE   0x12c            /* 档位，0 表示没设过。这里和下面几项 swdap_wide.S 也用 */
#define OBJ_LP     0x2f8            /* 中间声道的低频、现在压低多少 */
#define OBJ_ANGLE  0x300            /* 调音文件里的夹角 */
#define OBJ_TMP    0x308            /* 换掉的值 */
#define OBJ_VBM    0x30c            /* 杜比自己的虚拟低音：0 关，3 开 */
#define OBJ_OUT    0x310            /* 输出：0 扬声器，1 耳机 */
#define OBJ_XTC    0x314            /* 横屏环绕：32 开。耳机：空间风格 * 4 */
#define OBJ_VIRT   0x318            /* 杜比自己的虚拟环绕：1 开 */
#define OBJ_BASS   0x31c
#define OBJ_SIZE   0x500
#define MAGIC      0x42415353u
#define ASK        "debug.mio.dolby.field"
_Static_assert(OBJ_BASS + sizeof(struct bass) <= OBJ_SIZE, "实例加长得不够");

#ifdef HOST
#include <math.h>
#define android_log(...) ((void)0)
#define property_get_int32(k, d) (d)
static void set_angle(void *i, int v) { (void)i; (void)v; }
static void set_room(void *i, const int *v) { (void)i; (void)v; }
#else
int android_log(int prio, const char *tag, const char *fmt, ...);
int property_get_int32(const char *key, int def);
f32 log10f(f32);
void set_angle(void *inst, int v);
void set_room(void *inst, const int *v);
#endif

static int angle_for(u32 code, int raw)
{
    u32 w = code - 100 < 16 ? (code - 100) >> 2 : 0;
    return w == 0 ? raw : w == 1 ? 14 : w == 2 ? 10 : 7;
}

/* 耳机空间风格 1、2 的房间参数。前四个数和出厂值一样 */
__attribute__((section(".rodata.taps"))) static const int rooms[2][8] = {
    { 103, 32568, 11164, 5090, 0, 1, 0, 1 },
    { 103, 32568, 11164, 5090, 0, 2, 2, 2 },
};

/* setParam 检查完参数之后先问这里。返回要用的值的地址；返回 0 表示已经处理完，原来的代码不用管 */
__attribute__((minsize)) const int *field_param(void *t, u32 tag, const int *v)
{
    u32 *code = &FIELD(t, OBJ_CODE, u32);
    int *tmp = &FIELD(t, OBJ_TMP, int);
    if (tag == 0x61736664) {                    /* dfsa */
        FIELD(t, OBJ_ANGLE, int) = *v;
        *tmp = angle_for(*code, *v);
        return tmp;
    }
    if (tag == 0x6d6276) {                      /* vbm */
        FIELD(t, OBJ_VBM, int) = *v;
        return v;
    }
    if (tag == 0x6d6f64) {                      /* dom：[虚拟环绕, 输出, …]，至少 3 个数 */
        FIELD(t, OBJ_VIRT, int) = v[0];
        FIELD(t, OBJ_OUT, int) = v[1];
        return v;
    }
    if (tag != 0x64737376) return v;            /* vssd */
    if (*v < 100 && !*code) return v;           /* 没用过新档位，照原来的走 */
    u32 now = *v < 100 ? 100 : *v;
    if (!*code) FIELD(t, OBJ_LP, unsigned long) = 0;
    const u32 style = now - 120 < 12 ? (now - 120) >> 2 : 0, extra = now >= 132 ? 32 : style * 4;
    FIELD(t, OBJ_XTC, int) = extra;
    now -= extra;
    *code = now;
    set_room(FIELD(t, OBJ_INST, void *), style ? rooms[style - 1] : 0);
    set_angle(FIELD(t, OBJ_INST, void *), angle_for(now, FIELD(t, OBJ_ANGLE, int)));
    android_log(4, "DolbyField", "set code=%u", now + extra);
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
static inline f32 root(f32 x) { return __builtin_sqrtf(x); }

#define FIRST 36.f                  /* 各段中心频率：36、48、63、83、109 Hz */
#define STEP  1.32f
#define HALF  .24f                  /* 每级的半带宽 ÷ 中心频率。越窄，鼓和贝斯分得越开，但声音越拖 */
#define TURN_R -.50572f             /* 相邻两段的相位差：-2·(atan((√STEP-1)/HALF) + atan((1-1/√STEP)/HALF)) 的余弦和正弦。 */
#define TURN_I -.86270f             /* 补上以后，两段交界处的音不会互相抵消 */
#define TOP1 .4f                    /* 谐波平均最多是歌本身的多少倍 */
#define TOP2 .57f
#define TOP3 .8f
#define MAX1 1.f                    /* 低音很轻的歌：谐波最多是低音的多少倍 */
#define MAX2 1.4f
#define MAX3 2.f
#define SOLO .06f                   /* 只剩低音、没有别的声音的段落：歌本身按低音的这么多算（功率） */
#define KEEP .5f                    /* 平均多少秒 */

/* 谐波落在 f Hz 时给多少：手机喇叭放得出 200～400 Hz，再低白费劲，再高就刺耳 */
static inline f32 fit(f32 f)
{
    f32 a = 190 / f, b = f / 430;
    a *= a; b *= b;
    return 1 / root((1 + a * a) * (1 + b * b));
}

static int decibel(f32 power)
{
#ifdef HOST
    (void)power; return 0;
#else
    return power > 1e-12f ? (int)(10 * log10f(power) - .5f) : -120;
#endif
}

/* 横屏环绕。code 设过才会来；没开、也没在退出时马上返回，声音不变 */
static inline void surround(void *t, struct bass *s, struct buf *in)
{
    const f32 to = FIELD(t, OBJ_XTC, int) == 32 && FIELD(t, OBJ_VIRT, int) != 1 && in->ch == 2 && in->type == 7 && s->fs == 48000;
    if (to == 0 && s->mix == 0) return;
    if (in->ch != 2 || in->type != 7) { s->mix = 0; return; }
    if (s->mix == 0) {
        for (u32 i = 0; i < XTC_DELAY; i++) ((volatile f32 *)s->mid)[i] = 0;
        for (u32 i = 0; i < XTC_TAPS; i++) ((volatile f32 *)s->side)[i] = 0;
        s->pos = 0;
        s->mix = 1e-6f;                         /* 缓冲填满之后才淡入，不然会有咔哒声 */
    }
    const long st = in->stride;
    f32 *l = in->data[0], *r = in->data[1], mix = s->mix;
    u32 pos = s->pos;
    for (u32 n = in->frames; n; n--, l += st, r += st) {
        f32 m = .5f * (*l + *r), y = 0;
        s->side[pos & (XTC_TAPS - 1)] = .5f * (*l - *r);
        for (u32 k = 0; k < XTC_TAPS; k++) y += xtc_taps[k] * s->side[(pos - k) & (XTC_TAPS - 1)];
        y *= 1 / 8192.f;
        f32 *d = &s->mid[pos & (XTC_DELAY - 1)], c = *d;
        *d = m;
        pos++;
        if (pos > XTC_TAPS) mix += (to - mix) * (1 / 800.f);
        *l += (c + y - *l) * mix;
        *r += (c - y - *r) * mix;
    }
    if (to == 0 && mix < 1e-4f) mix = 0;
    if (!(mix >= 0 && mix <= 1)) mix = 0;
    s->mix = mix;
    s->pos = pos;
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
        s->left = 2 * fs;
    }
    if (!n) return;
    const u32 lv = code - 100 < 16 ? code & 3 : 0;      /* 100 是 4 的倍数 */
    if (ch >= 2 && in->type == 7 && fs >= 32000 && (lv || s->gain != 0)) {
        const f32 r = fs, top = lv == 1 ? TOP1 : lv == 2 ? TOP2 : TOP3, max = lv == 1 ? MAX1 : lv == 2 ? MAX2 : MAX3;
        const f32 ref = s->song > SOLO * s->low ? s->song : SOLO * s->low;
        /* 刚开始还没量到时先不加 */
        const f32 to = lv && s->harm > 0 ? 1 / root(1 / (max * max) + s->harm / (top * top * ref + 1e-20f)) : 0;
        const f32 ramp = 60 / r, keep = 1 / (KEEP * r);         /* 换档约 16 毫秒 */
        const f32 gh = tan_pi(300, r), kh = 1.41421f, ah = 1 / (1 + gh * (gh + kh));
        f32 pr[BANDS], pi[BANDS], g[BANDS], tr[BANDS], ti[BANDS], w[BANDS][3], f = FIRST, a = 2, b = 0;
        for (int k = 0; k < BANDS; k++, f *= STEP) {
            f32 o = 6.2831853f * f / r, d = o * HALF, v = f < 60 ? 2 * f : f, q = root(f / 100);
            d -= d * d * .5f;                                   /* 1 - e^-d */
            pr[k] = (1 - d) * (1 - o * o * (.5f - o * o * (1 / 24.f)));
            pi[k] = (1 - d) * (o - o * o * o * (1 / 6.f));
            g[k] = d; tr[k] = a * d; ti[k] = b * d;
            f32 c = a * TURN_R - b * TURN_I;
            b = a * TURN_I + b * TURN_R; a = c;
            w[k][0] = q * fit(2 * v); w[k][1] = q * fit(3 * v); w[k][2] = q * .8f * fit(4 * v);
        }
        const long st = in->stride;
        f32 gain = s->gain, low = s->low, harm = s->harm, song = s->song, hp;
        struct svf hs = s->hs, hh = s->hh;
        f32 *l = in->data[0], *q = in->data[1], *c = ch >= 6 ? in->data[2] : 0, *e = ch >= 6 ? in->data[3] : 0;
        for (u32 i = 0; i < n; i++, l += st, q += st) {
            f32 x = .5f * (*l + *q), y = 0, sum = 1e-20f, u[BANDS][3];
            if (c) { x += .7f * *c + *e; c += st; e += st; }    /* 多声道：中置和低音声道也算进来 */
            step(&hs, x, gh, kh, ah, &hp);
            song += (hp * hp - song) * keep;
            for (int k = 0; k < BANDS; k++) {
                f32 *z = s->z[k], ar = pr[k] * z[0] - pi[k] * z[1] + x * tr[k], ai = pr[k] * z[1] + pi[k] * z[0] + x * ti[k];
                f32 br = pr[k] * z[2] - pi[k] * z[3] + ar * g[k], bi = pr[k] * z[3] + pi[k] * z[2] + ai * g[k];
                z[0] = ar; z[1] = ai; z[2] = br; z[3] = bi;
                u[k][0] = br; u[k][1] = bi;
                sum += u[k][2] = br * br + bi * bi;
            }
            for (int k = 0; k < BANDS; k++) {
                f32 p = u[k][2];
                if (p < 1e-16f) continue;
                f32 m = 1 / root(p), cr = u[k][0] * m, ci = u[k][1] * m;        /* 只剩相位 */
                if (k < 2) { f32 v = cr * cr - ci * ci; ci *= 2 * cr; cr = v; } /* 60 Hz 以下先升一个八度 */
                f32 r2 = cr * cr - ci * ci, i2 = 2 * cr * ci;
                /* 三个谐波的相位错开四分之一圈，合起来起伏最小。同一个音会落进相邻两段，按强弱分配 */
                y += p * p * m * (w[k][0] * r2 + w[k][1] * (r2 * ci + i2 * cr) + w[k][2] * (r2 * r2 - i2 * i2));
            }
            y /= sum;
            low += (.5f * sum - low) * keep;
            step(&hh, y, gh, kh, ah, &hp);
            harm += (hp * hp - harm) * keep;
            gain += (to - gain) * ramp;
            y *= gain;
            *l += y;
            *q += y;
        }
        if (!lv && gain < 1e-4f) gain = 0;
        s->gain = gain; s->low = low; s->harm = harm; s->song = song; s->hs = hs; s->hh = hh;
        /* 静音时把极小的数清掉；送来的声音里有坏数据时从头来 */
        f32 *p = &s->gain, bad = 0;
        const u32 count = (__builtin_offsetof(struct bass, mix) - __builtin_offsetof(struct bass, gain)) / 4;
        for (u32 i = 0; i < count; i++) {
            f32 a = p[i] < 0 ? -p[i] : p[i];
            if (a < 1e-15f) p[i] = 0;
            bad += a * 0;
        }
        if (bad != 0) for (u32 i = 0; i < count; i++) ((volatile f32 *)p)[i] = 0;
    } else {
        s->low = s->harm = s->song = 0;
    }
    surround(t, s, in);
    int ask = property_get_int32(ASK, 0);
    s->left = s->left > n ? s->left - n : 0;
    if (ask != s->asked || !s->left) {
        s->asked = ask;
        s->left = 10 * fs;
        android_log(4, "DolbyField", "play code=%u out=%d fs=%u ch=%u vbm=%d low=%d add=%d song=%d", code + (FIELD(t, OBJ_XTC, int) & 12) + (s->mix != 0 ? 32 : 0), FIELD(t, OBJ_OUT, int), fs, ch,
                    FIELD(t, OBJ_VBM, int), decibel(s->low), decibel(s->harm * s->gain * s->gain), decibel(s->song));
    }
}
