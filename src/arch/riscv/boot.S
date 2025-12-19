    .section .text.boot
    .globl _start
    .align  4

_start:
    /* Inicializa o stack pointer a partir do linker */
    la      sp, __stack_top

    /* Salta para a entrada em Rust */
    call    rust_entry

1:
    /* Se rust_entry retornar, dorme para sempre */
    wfi
    j       1b
