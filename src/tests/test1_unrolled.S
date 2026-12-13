.equ PMCR_INIT, 0b111            /* E=1, P=1, C=1: enable + reset both counter types */
.equ PMEVTYPER0_INIT, 0x08        /* INST_RETIRED, no EL0/EL1 filtering */
.equ PMCNTENSET_INIT, 0b1         /* enable counter 0 only */

.global el1_entry

el1_entry:
    mov x0, PMCR_INIT
    msr pmcr_el0, x0
    mov x0, PMEVTYPER0_INIT
    msr pmevtyper0_el0, x0
    mov x0, PMCNTENSET_INIT
    msr pmcntenset_el0, x0

.rept 1000000
    add x0, x0, #1    /* one simple, side-effect-free instruction repeated 1 million times */
.endr

halt:
    b halt
