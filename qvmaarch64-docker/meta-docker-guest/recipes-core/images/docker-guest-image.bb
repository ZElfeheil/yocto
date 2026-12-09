require recipes-core/images/core-image-minimal.bb

SUMMARY = "Minimal Linux guest with Docker Engine"

inherit features_check

REQUIRED_DISTRO_FEATURES = "virtualization seccomp"
IMAGE_INSTALL:append = " docker-moby ca-certificates"
IMAGE_ROOTFS_EXTRA_SPACE = "524288"
