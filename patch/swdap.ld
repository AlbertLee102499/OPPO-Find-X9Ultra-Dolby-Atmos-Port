/* libswdap.so 代码段末尾的空白：0x261f70 ~ 0x262000 */
ENTRY(hook_process)
lock   = 0x25f6c0;   /* pthread_mutex_lock@plt */
unlock = 0x25f6e0;   /* pthread_mutex_unlock@plt */
set_mave = 0x142744;             /* dolby::Dap2Process::setMave() */
update_output_mode = 0x141e30;   /* dolby::Dap2Process::updateOutputMode() */
SECTIONS
{
    . = 0x261f80;
    .text : { *(.text .text.*) . = ALIGN(4); }
    /DISCARD/ : { *(.comment) *(.note .note.*) *(.eh_frame .eh_frame_hdr) *(.data .data.* .bss .bss.*) }
}
