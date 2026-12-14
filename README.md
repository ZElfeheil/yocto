# Yocto & Embedded Linux 


Welcome! 👋

This repository is your starting point for the course's hands-on work. In here you'll find:

- **Task instructions** — the homework for each lecture: what to build, and the questions to answer.
- **Complementary tooling** — any helper scripts, configs, or reference files you may need along the way.
- **The repository to fork** — this is the repo you fork to submit your work.

## How to submit your homework

1. **Fork** this repository into your own GitHub account.
2. Work on the assignment in a **separate branch** on your fork.
3. Put your deliverables in the directory the assignment specifies (for example `02-uboot/`).
4. **Tag** the commit that holds your deliverables with the assignment's tag (for example `hw02-uboot`),
   then push both the branch and the tag.

We evaluate your submission from that **tag**, so make sure it points at the commit with your work.

## HW01 toolchain build

I used a GitHub-hosted Actions runner with Ubuntu 24.04 on x86-64 to cross-compile `hello` and `libmessage.so` for ARM64 Linux. The workflow ran `bash commands.txt` from `hello-shared/`, verified both binaries with `file` and `readelf`, and uploaded them with the clean build log and verification output.

The build used [`.github/workflows/hw01-toolchain-build.yml`](https://github.com/ZElfeheil/yocto/blob/a4ea45ccf132aff11b71808ae95e12e97a11fc0a/.github/workflows/hw01-toolchain-build.yml). The [successful GitHub Actions run](https://github.com/ZElfeheil/yocto/actions/runs/48332792823) records the build and verification steps.
