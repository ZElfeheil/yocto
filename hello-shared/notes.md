# ARM64 shared-library build

## Reproduce the build

From `hello-shared/` on x86-64 Ubuntu Linux, run `bash commands.txt`. It installs the GNU AArch64 cross-toolchain and target C library headers, runs a clean build with `CROSS_COMPILE=aarch64-linux-gnu-`, and records the `file` and `readelf` results. The full compiler version and build commands are in `build.log`.

## What the outputs show

- `-fPIC` compiles `message.o` as position-independent code. The loader can map the shared library at different virtual addresses without rewriting its executable code, so processes can share the read-only code pages.
- The compiler runs on x86-64 Linux and emits AArch64 instructions. An x86-64 CPU cannot execute those instructions natively. Running the program requires an AArch64 Linux userspace with a compatible dynamic loader and C library.
- `hello` records `libmessage.so` in its `DT_NEEDED` entries. The executable's dynamic symbol table lists `print_message` as undefined (`UND`). The shared object's dynamic symbol table defines it as a global function.
- `libmessage.so` calls `puts` and lists it as an undefined dynamic symbol. Its `DT_NEEDED` entry for `libc.so.6` identifies glibc, which supplies `puts`.
- At build time, `-L. -lmessage` tells the linker to find `libmessage.so` in the project directory. At runtime, `hello` has `DT_RUNPATH` set to `$ORIGIN`. The dynamic loader expands it to the executable's directory, so the two files can move together and still link at runtime.

The optional ARM64 hardware run was skipped.
