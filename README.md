# rpi3b-pmu-errata

Reproducing and quantifying Arm Cortex-A53 erratum 855827 (the PMU's
`INST_RETIRED` event over-counting) bare metal on a Raspberry Pi 3B+ — no
Linux, no RTOS, just a minimal boot stub and direct PMU register access,
so the instruction count executed is fully known in advance and can be
checked against the hardware counter's reported value.

## Status

Early stage. `src/boot.S` only sets up the stack pointer and `src/link.ld` is the linker script. No test code is written yet. `src/memory-layout.pdf` shows the memory layout.

## License

GPL-2.0, see [LICENSE](LICENSE).
