/* libswdap.so：前两段放在只打调试日志的函数上（0x142970 ~ 0x142a90、0x144e9c ~ 0x144fd0），
   第三段放在没人调用的 dap_cpdp_clear 上（0x1bb8c4 ~ 0x1bc5c0） */
ENTRY(hook_param)
set_angle   = 0x25fef0;   /* dap_cpdp_virtualizer_front_speaker_angle_set@plt */
set_room    = 0x25fed0;   /* dap_cpdp_advanced_headphone_virtualizer_rendering_config_set@plt */
prepare     = 0x25fea0;   /* dap_cpdp_prepare@plt */
android_log = 0x25f3d0;   /* __android_log_print@plt */
log10f      = 0x25fa10;   /* log10f@plt */
property_get_int32 = 0x25f3c0;   /* property_get_int32@plt */
resume      = 0x1430d8;   /* setParam：继续按标签分派 */
done        = 0x144ab4;   /* setParam：收尾，返回 w21 */
SECTIONS
{
    .wide 0x142970 : { *(.text.wide) }
    ASSERT(SIZEOF(.wide) <= 0x120, "wide 放不下")
    .param 0x144e9c : { *(.text.param) *(.text.pre) *(.rodata.taps) }     /* 后面还空着，放 hook_pre 和横屏环绕的系数 */
    ASSERT(SIZEOF(.param) <= 0x134, "param 放不下")
    .field 0x1bb8c4 : { *(.text .text.*) . = ALIGN(16); *(.rodata .rodata.*) }
    ASSERT(SIZEOF(.field) <= 0xcfc, "field 放不下")
    /DISCARD/ : { *(.data .bss .comment .note .note.* .eh_frame .ARM.attributes) }
}
