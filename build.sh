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

lb config noauto \
    --mode debian \
    --distribution stable \
    --architectures amd64 \
    --binary-images iso-hybrid \
    --debian-installer live \
    --archive-areas "main contrib non-free non-free-firmware" \
    --security false \
    --bootappend-live "boot=live components username=vibian locales=tr_TR.UTF-8 keyboard-layouts=tr timezone=Europe/Istanbul" \
    --iso-application "Vibian" \
    --iso-publisher "Vibian Project" \
    --iso-volume "Vibian" \
    "$@"

lb build 2>&1 | tee build.log
