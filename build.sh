#!/usr/bin/env bash
set -Eeuo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")"

if [[ "$(id -u)" -ne 0 ]]; then
    echo "Run this script with administrator privileges, for example: sudo bash build.sh" >&2
    exit 1
fi

if ! command -v lb >/dev/null 2>&1; then
    echo "live-build is missing. Install the packages listed in README.md first." >&2
    exit 1
fi

LB_LINUX_IMAGE_SCRIPT="/usr/lib/live/build/lb_chroot_linux-image"
if [[ -f "$LB_LINUX_IMAGE_SCRIPT" ]]; then
    sed -i \
        -e 's|${LB_PARENT_MIRROR_CHROOT}/dists/${LB_PARENT_DISTRIBUTION}/Contents-|${LB_PARENT_MIRROR_CHROOT}/dists/${LB_PARENT_DISTRIBUTION}/main/Contents-|g' \
        -e 's|${LB_MIRROR_CHROOT}/dists/${LB_DISTRIBUTION}/Contents-|${LB_MIRROR_CHROOT}/dists/${LB_DISTRIBUTION}/main/Contents-|g' \
        "$LB_LINUX_IMAGE_SCRIPT"
fi

lb config noauto \
    --mode debian \
    --distribution stable \
    --architectures amd64 \
    --binary-images iso-hybrid \
    --debian-installer live \
    --initsystem systemd \
    --archive-areas "main contrib non-free non-free-firmware" \
    --security false \
    --bootappend-live "boot=live components username=vibian locales=tr_TR.UTF-8 keyboard-layouts=tr timezone=Europe/Istanbul" \
    --iso-application "Vibian" \
    --iso-publisher "Vibian Project" \
    --iso-volume "Vibian" \
    "$@"

lb build 2>&1 | tee build.log
