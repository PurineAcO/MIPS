ENTRY(_start)

SECTIONS
{
    . = 0x00000000;
    .text : SUBALIGN(4)
    {
        *(.text.start)
        *(.text*)
    }

    . = 0x80000000;
    .bss :
    {
        __bss_start = .;
        *(.bss*)
        *(.sbss*)
        *(COMMON)
        __bss_end = .;
    }

    /DISCARD/ :
    {
        *(.comment)
        *(.mdebug*)
        *(.reginfo)
        *(.MIPS.abiflags)
        *(.note*)
        *(.pdr)
        *(.eh_frame)
        *(.llvm_addrsig)
        *(.got)
        *(.got.*)
    }
}
