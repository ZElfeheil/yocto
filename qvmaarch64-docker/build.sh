#!/usr/bin/env bash
set -eo pipefail

action=${1:-build}
if [[ $# -gt 1 || ! "$action" =~ ^(build|check|smoke)$ ]]; then
    printf 'Usage: %s [build|check|smoke]\n' "$0" >&2
    exit 2
fi

project_dir=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)
work_dir=${YOCTO_WORK_DIR:-"$HOME/qvmaarch64-docker-work"}
mkdir -p "$work_dir"
work_dir=$(cd "$work_dir" && pwd -P)

checkout_source() {
    local destination=$1 url=$2 revision=$3 current

    if [[ -e "$destination/.git" ]]; then
        current=$(git -C "$destination" rev-parse --verify HEAD 2>/dev/null || true)
        if [[ -n "$current" ]]; then
            if [[ "$current" != "$revision" ]] ||
                [[ -n "$(git -C "$destination" status --porcelain --untracked-files=no)" ]]; then
                printf 'Expected a clean checkout of %s at %s. Use another YOCTO_WORK_DIR.\n' \
                    "$revision" "$destination" >&2
                return 1
            fi
            return
        fi
    fi

    git init --quiet "$destination"
    git -C "$destination" fetch --no-tags --depth=1 "$url" "$revision"
    git -C "$destination" checkout --quiet --detach "$revision"
}

checkout_source "$work_dir/poky" https://gitlab.com/qnx/hypervisor/yocto/poky.git \
    bbc2df2a0fd529893b7a76472f70ef5bfa63ddcb
checkout_source "$work_dir/meta-qnx" https://gitlab.com/qnx/hypervisor/yocto/meta-qnx.git \
    4b4fb0675bfa04f0c2619fb36b3a39289db28105
checkout_source "$work_dir/meta-openembedded" https://github.com/openembedded/meta-openembedded.git \
    96c2c78e13ff1b954715ff3c6d26bddd50a02509
checkout_source "$work_dir/meta-virtualization" https://git.yoctoproject.org/meta-virtualization \
    aba8c0f4e1a7251e80aabeac261cc5825de9a760

cache_dir=${YOCTO_CACHE_DIR:-"$work_dir/cache"}
mkdir -p "$cache_dir"
export QNX_DOCKER_PROJECT_DIR="$project_dir"
export QNX_DOCKER_CACHE_DIR
QNX_DOCKER_CACHE_DIR=$(cd "$cache_dir" && pwd -P)
export BB_ENV_PASSTHROUGH_ADDITIONS="${BB_ENV_PASSTHROUGH_ADDITIONS:-} QNX_DOCKER_PROJECT_DIR QNX_DOCKER_CACHE_DIR"
export TEMPLATECONF="$project_dir/meta-docker-guest/conf/templates/qvmaarch64"
export LANG=en_US.UTF-8

cd "$work_dir/poky"
source oe-init-build-env "$work_dir/build"

case "$action" in
    build) exec bitbake docker-guest-image ;;
    check) exec bitbake -g docker-guest-image ;;
    smoke)
        boot_config=tmp/deploy/images/qvmaarch64/docker-guest-image-qvmaarch64.rootfs.qemuboot.conf
        if [[ ! -s "$boot_config" ]]; then
            printf 'Run the build first to generate %s.\n' "$boot_config" >&2
            exit 1
        fi
        exec python3 "$project_dir/smoke-test.py" "$boot_config"
        ;;
esac
