/* PMA120 17.0.2.300：代码段整体后移一页，补丁放在新代码段末尾空白（0x17f750 起全为 0），PLT 也跟着移了 */
ENTRY(nuplayer_spat)
SECTIONS
{
    . = 0x17f760;
    .text : { *(.text) }
    /DISCARD/ : { *(.comment) *(.note .note.*) *(.data .bss) }
}
property_get_int32 = 0x17d830;
