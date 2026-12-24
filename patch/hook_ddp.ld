ENTRY(hook_ddp_max)
SECTIONS
{
    . = 0x2c0160;
    .text : { *(.text .text.*) . = ALIGN(4); }
    /DISCARD/ : { *(.comment) *(.note .note.*) }
}
sys_prop_get = 0x2c0100;
