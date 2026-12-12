# rpi3b-pmu-errata

A project to reproduce and measure Arm Cortex-A53 erratum 855827 (the PMU's `INST_RETIRED` event over-counting) on a bare-metal Raspberry Pi 3B+, by running a known number of instructions and comparing it with the hardware counter.

## Status

Early stage. `src/boot.S` only sets up the stack pointer and `src/link.ld` is the linker script. No test code is written yet. `src/memory-layout.pdf` shows the memory layout.

## License

GPL-2.0, see [LICENSE](LICENSE).
