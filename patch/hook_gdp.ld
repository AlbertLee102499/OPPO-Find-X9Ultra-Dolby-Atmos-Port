ENTRY(hook_epi)
SECTIONS
{
    . = 0x45240;
    .text : { *(.text.hook_epi) *(.text.hook_cfg) *(.text.hook_clamp) *(.text.hook_set_output_device) *(.text .text.*) *(.rodata .rodata.*) . = ALIGN(4); }
    /DISCARD/ : { *(.comment) *(.note .note.*) *(.eh_frame .eh_frame_hdr) *(.data .data.* .bss .bss.*) }
}
orig_set_output_device = 0x1f3a0;
dap_ctx_vtable = 0x48018;
