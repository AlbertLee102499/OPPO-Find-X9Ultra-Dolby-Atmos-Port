/* libswdap.so 里两段只打调试日志的函数：0x142970 ~ 0x142a90、0x144e9c ~ 0x144fd0 */
ENTRY(hook_param)
set_angle = 0x25fef0;   /* dap_cpdp_virtualizer_front_speaker_angle_set@plt */
set_gain  = 0x25ffa0;   /* dap_cpdp_virtual_bass_overall_gain_set@plt */
resume    = 0x1430d8;   /* setParam：继续按标签分派 */
done      = 0x144ab4;   /* setParam：收尾，返回 w21 */
SECTIONS
{
    .wide 0x142970 : { *(.text.wide) }
    ASSERT(SIZEOF(.wide) <= 0x120, "wide 放不下")
    .param 0x144e9c : { *(.text.param) }
    ASSERT(SIZEOF(.param) <= 0x134, "param 放不下")
    /DISCARD/ : { *(.text .data .bss .comment .note .note.* .eh_frame) }
}
