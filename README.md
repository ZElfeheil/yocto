# Yocto & Embedded Linux — Introduction Course

Welcome! 👋

This repository is your starting point for the course's hands-on work. In here you'll find:

- **Task instructions** — the homework for each lecture: what to build, and the questions to answer.
- **Complementary tooling** — any helper scripts, configs, or reference files you may need along the way.
- **The repository to fork** — this is the repo you fork to submit your work.

## How to submit your homework

1. **Fork** this repository into your own GitHub account.
2. Work on the assignment in a **separate branch** on your fork.
3. Put your deliverables in the directory the assignment specifies (for example `02-uboot/`).
4. **Tag** the commit that holds your deliverables with the assignment's tag (must be`hw02-uboot`),
   then push both the branch and the tag.

We evaluate your submission from that **tag**, so make sure it points at the commit with your work.

## HW02 U-Boot build and QEMU console test

I used a GitHub-hosted Ubuntu 24.04 x86-64 runner and the `aarch64-linux-gnu-` cross-toolchain to build U-Boot `v2024.10`. The workflow runs when a push to `l2-homework` changes the YAML file. [Workflow YAML](.github/workflows/hw02-uboot.yml)

- **Raspberry Pi 4.** The `rpi_arm64_defconfig` build produces `u-boot.bin` and the Pi 4 device tree. The `rpi4-uboot` artifact also contains the Raspberry Pi firmware, the `disable-bt` overlay, and `config.txt` for the SD card.
- **QEMU.** A separate `qemu_arm64_defconfig` build boots on the emulated `virt` machine. The workflow stops autoboot, runs `version` at the U-Boot prompt, and saves the serial output in the `qemu-uboot` artifact.

The saved console log shows U-Boot `2024.10` responding to `version` in QEMU. Task 2.6 calls for a separate UART capture from the physical Pi. [Serial log](02-uboot/qemu-serial.log) · [Successful Actions run](https://github.com/ZElfeheil/yocto/actions/runs/49359273511)
