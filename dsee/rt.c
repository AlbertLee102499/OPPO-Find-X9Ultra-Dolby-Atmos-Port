/*
 * 索尼 DSEE 库（libsonydseeaudioresampler.so）在系统库里要找的函数，全部由这里提供，只剩 libc / libm / libdl / liblog 用手机的。
 * 原因：它是给索尼 system 分区编译的，要的 libc++ / libutils 函数在 vendor 分区的同名库里不一定有
 * （实测 Xperia 自己的 vendor libc++ 就缺 std::__hash_memory），少一个就整个加载不了。
 *
 * 我们只用到 DSEE 的处理部分，真正会走到的只有：分配内存、memcpy_by_audio_format、atrace 三个。
 * 其余的属于调试输出、混音器和普通重采样，从不调用，给个空函数让加载器找得到就行。
 *
 * 名字的第一个字符都换成 D（patch_dsee.py 把 DSEE 库里也一起改了）：用原名的话，同一批加载的系统库（liblog 等）
 * 会找到这里的空函数，当场崩溃。
 */
typedef unsigned long ul; typedef unsigned int u32; typedef int i32;
void *malloc(ul); void free(void *);
#define EXP __attribute__((visibility("default")))

EXP void *DZnwm(ul n) { return malloc(n ? n : 1); }
EXP void *DZnam(ul n) { return malloc(n ? n : 1); }
EXP void DZdlPvm(void *p, ul n) { (void)n; free(p); }
EXP void DZdaPv(void *p) { free(p); }

/* audio_format_t：3 = 32 位整数，5 = float。DSEE 只在这两种之间转，输入输出可以是同一块 */
EXP void Demcpy_by_audio_format(void *dst, u32 df, const void *src, u32 sf, ul n)
{
    if (df == 3 && sf == 5) {
        const float *s = src; i32 *d = dst;
        for (ul i = 0; i < n; i++) {
            float v = s[i];
            d[i] = v >= 1.0f ? 0x7fffffff : v <= -1.0f ? -0x7fffffff - 1 : v != v ? 0 : (i32)(v * 2147483648.0f);
        }
    } else if (df == 5 && sf == 3) {
        const i32 *s = src; float *d = dst;
        for (ul i = 0; i < n; i++) d[i] = (float)s[i] * (1.0f / 2147483648.0f);
    }
}
EXP ul Dtrace_get_enabled_tags(void) { return 0; }
EXP i32 Droperty_get_int32(const char *k, i32 d) { (void)k; return d; }
EXP int Droperty_get_bool(const char *k, int d) { (void)k; return d; }
EXP i32 Droperty_get(const char *k, char *v, const char *d)
{
    (void)k; i32 n = 0;
    if (d) while (d[n] && n < 91) { v[n] = d[n]; n++; }
    v[n] = 0; return n;
}

#define NOP(name) EXP ul name(void) { return 0; }
NOP(Dtrace_begin_body) NOP(Dtrace_end_body) NOP(D_cxa_pure_virtual)
NOP(Demcpy_to_float_from_q4_27) NOP(Demcpy_to_i16_from_float) NOP(Demcpy_to_i16_from_q4_27)
NOP(DZN7android14AudioParameter6addIntERKNS_7String8Ei) NOP(DZNK7android14AudioParameter12toStringImplEb) NOP(DZN7android14AudioParameterD1Ev)
NOP(DZN7android16SortedVectorImplC2Emj) NOP(DZN7android16SortedVectorImplD2Ev) NOP(DZN7android10VectorImpl13finish_vectorEv)
NOP(DZN7android7String8C1Ev) NOP(DZN7android7String8C1ERKS0_) NOP(DZN7android7String8C1EPKc) NOP(DZN7android7String8D1Ev)
NOP(DZNSt3__113__hash_memoryEPKvm) NOP(DZNSt3__122__libcpp_verbose_abortEPKcz) NOP(DZNSt3__112__next_primeEm)
NOP(DZNKSt3__119__shared_weak_count13__get_deleterERKSt9type_info) NOP(DZNSt3__119__shared_weak_count14__release_weakEv) NOP(DZNSt3__119__shared_weak_countD2Ev)
NOP(DZNSt3__19basic_iosIcNS_11char_traitsIcEEED2Ev) NOP(DZNSt3__114basic_iostreamIcNS_11char_traitsIcEEED2Ev)
NOP(DZNSt3__113basic_ostreamIcNS_11char_traitsIcEEElsEi) NOP(DZNSt3__113basic_ostreamIcNS_11char_traitsIcEEElsEm)
NOP(DZNSt3__113basic_ostreamIcNS_11char_traitsIcEEE6sentryC1ERS3_) NOP(DZNSt3__113basic_ostreamIcNS_11char_traitsIcEEE6sentryD1Ev)
NOP(DZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE21__grow_by_and_replaceEmmmmmmPKc)
NOP(DZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE6appendEmc)
NOP(DZNSt3__18ios_base5clearEj) NOP(DZNKSt3__18ios_base6getlocEv) NOP(DZNSt3__18ios_base4initEPv)
NOP(DZNSt3__16localeC1Ev) NOP(DZNKSt3__16locale9use_facetERNS0_2idE) NOP(DZNSt3__16localeD1Ev) NOP(DZNSt3__19to_stringEi)
EXP void *DZTTNSt3__118basic_stringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEE[16], *DZNSt3__15ctypeIcE2idE[2], *DZTVN7android14AudioParameterE[16],
    *DZTVNSt3__115basic_streambufIcNS_11char_traitsIcEEEE[24], *DZTVNSt3__115basic_stringbufIcNS_11char_traitsIcEENS_9allocatorIcEEEE[24],
    *DZTVNSt3__118basic_stringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEE[24];
