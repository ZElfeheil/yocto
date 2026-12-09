# Docker guest for QNX Hypervisor on Raspberry Pi 4

This Yocto Scarthgap build produces a minimal ARM64 Linux guest with Docker Engine. The build script pins QNX Poky, `meta-qnx`, `meta-openembedded`, and `meta-virtualization` to the revisions used for the QEMU-tested image.

## Build in Lima

Run on an Ubuntu 22.04 Linux host. On Apple Silicon, use an ARM64 Lima VM with its disk on the external SSD and run the commands inside that VM. Install the [Scarthgap build dependencies](https://docs.yoctoproject.org/scarthgap/ref-manual/system-requirements.html#ubuntu-and-debian), including `python3-pexpect` for the smoke test.

From this directory, run the following commands.

```bash
./build.sh check
./build.sh build
./build.sh smoke
```

`check` resolves the image's build dependencies. `smoke` boots the completed image and pulls and runs Docker's ARM64 `hello-world` container using QEMU user-mode networking. The guest has a passwordless serial root login for development and testing.

The default workspace is `~/qvmaarch64-docker-work`. Set `YOCTO_WORK_DIR` to choose another directory on the Linux filesystem. Set `YOCTO_CACHE_DIR` to a directory containing `downloads/` and `sstate-cache/` to reuse an existing build cache. Use the same values for all three commands.

## Guest artifacts

The workspace's `build/tmp/deploy/images/qvmaarch64/` directory contains these files.

- `Image` for the ARM64 kernel
- `docker-guest-image-qvmaarch64.rootfs.ext4` for the root filesystem

These are the files to export for QEMU on macOS or for use with a Pi 4 QNX Hypervisor setup. Booting directly on the Pi under QNX needs a target-specific ARM64 `.qvmconf` and hardware verification. [QNX Hypervisor on Raspberry Pi 4](https://gitlab.com/qnx/hypervisor/getting-started#linux-guest)
