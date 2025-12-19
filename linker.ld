OUTPUT_ARCH(riscv)
ENTRY(_start)

/* =========================
 * Mapa de Memória
 * ========================= */
MEMORY
{
    RAM (rwx) : ORIGIN = 0x80000000, LENGTH = 16M
}

/* =========================
 * Símbolos Globais Fundamentais
 * ========================= */
PROVIDE(__ram_start = ORIGIN(RAM));
PROVIDE(__ram_end   = ORIGIN(RAM) + LENGTH(RAM));
PROVIDE(__stack_top = __ram_end);

/* =========================
 * Seções
 * ========================= */
SECTIONS
{
    /* Endereço físico inicial esperado pelo OpenSBI */
    . = ORIGIN(RAM);

    /* -------------------------
     * Código de Boot
     * ------------------------- */
    .text.boot ALIGN(4) :
    {
        KEEP(*(.text.boot))
    } > RAM

    /* -------------------------
     * Código principal + rodata
     * ------------------------- */
    .text ALIGN(8) :
    {
        *(.text*)
        *(.rodata*)
    } > RAM

    /* -------------------------
     * BSS (zero-inicializado)
     * ------------------------- */
    .bss ALIGN(8) (NOLOAD) :
    {
        *(.bss*)
        *(COMMON)
    } > RAM
}
