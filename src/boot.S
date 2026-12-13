.equ STACK_TOP, 0x200000
.equ HCR_EL2.RW, 0x80000000
.equ MDCR_EL2.TPM, 0x00000000
.equ SPSR_EL1H, 0b0101           /* EL1, using SP_EL1 */
.equ SPSR_MASK_DAIF, 0b1111 << 6 /* D, A, I, F all masked */

.global _start

_start:
    mov x0, STACK_TOP           /* value to load into the stack pointer */
    mov sp, x0                  /* SP can't take an immediate directly, so go through x0 */
    ldr x1, =__bss_start        /* x1 = current address, start of .bss */
    ldr x2, =__bss_end          /* x2 = end address, from the linker script */

bss_zero_loop:
    cmp x1, x2                  /* reached the end of .bss? */
    beq bss_zero_done           /* yes -- stop */
    add x1, x1, #8              /* advance the pointer by 8 bytes */
    str xzr, [x1, #-8]          /* write zero to the address we just left */
    b bss_zero_loop             /* repeat */

bss_zero_done:
    mov x0, HCR_EL2.RW
    msr hcr_el2, x0
    mov x0, MDCR_EL2.TPM
    msr mdcr_el2, x0
    mov x0, SPSR_EL1H | SPSR_MASK_DAIF
    msr spsr_el2, x0

