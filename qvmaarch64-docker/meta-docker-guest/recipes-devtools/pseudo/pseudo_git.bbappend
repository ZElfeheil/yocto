# Backport Scarthgap's openat2 support for packaging with Ubuntu's host tar.
FILESEXTRAPATHS:prepend:class-native := "${THISDIR}/files:"

SRC_URI:class-native = "git://git.yoctoproject.org/pseudo;branch=pseudo-1.9;protocol=https \
                        file://fallback-passwd \
                        file://fallback-group \
                       "
SRCREV:class-native = "e627b0dcb639f387db935fae1f9b93b30cded5e1"
PV:class-native = "1.9.12+git"

PSEUDO_SETSCENE_DEPS = ""
PSEUDO_SETSCENE_DEPS:class-native = "sqlite3-native:do_populate_sysroot"
do_populate_sysroot_setscene[depends] += "${PSEUDO_SETSCENE_DEPS}"
