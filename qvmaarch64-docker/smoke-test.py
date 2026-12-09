import argparse
import sys

import pexpect


def main():
    parser = argparse.ArgumentParser(description="Boot the Yocto guest and test Docker.")
    parser.add_argument("boot_config", help="Path to the generated .qemuboot.conf file")
    args = parser.parse_args()
    guest = pexpect.spawn(
        "runqemu",
        [args.boot_config, "snapshot", "nographic", "novga", "slirp", "qemuparams=-m 1024"],
        encoding="utf-8",
        codec_errors="replace",
        timeout=180,
    )
    guest.logfile_read = sys.stdout

    try:
        guest.expect_exact("login:")
        guest.sendline("root")
        if guest.expect_exact(["# ", "Password:"]) == 1:
            guest.sendline("")
            guest.expect_exact("# ")
        guest.sendline("uname -m")
        guest.expect(r"\r*\naarch64\r*\n")
        guest.expect_exact("# ")
        guest.sendline(
            "docker version && docker run --rm hello-world; "
            "printf '\\nDOCKER_TEST_EXIT=%s\\n' \"$?\""
        )
        guest.expect(r"\r*\nDOCKER_TEST_EXIT=(\d+)\r*\n", timeout=240)
        if guest.match.group(1) != "0":
            raise SystemExit("Docker Engine could not run the hello-world container.")
        print("Docker Engine ran hello-world inside the ARM64 Yocto image.", flush=True)
    finally:
        if guest.isalive():
            guest.sendcontrol("a")
            guest.send("x")
            try:
                guest.expect(pexpect.EOF, timeout=15)
            except pexpect.TIMEOUT:
                guest.close(force=True)


if __name__ == "__main__":
    main()
