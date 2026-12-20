# Vibian

Vibian is a Debian Stable live system with the XFCE desktop, Turkish locale and keyboard, and an installer launcher. Debian supplies the Linux kernel, desktop and system packages.

## Build the ISO

ISO creation does not need hardware virtualization, but it does need a Linux build environment, administrator access, an internet connection, and several gigabytes of free disk space.

On Debian, install the tools and run the build script:

```sh
sudo apt update
sudo apt install live-build debootstrap squashfs-tools xorriso isolinux syslinux-common
sudo bash build.sh
```

The resulting hybrid image is `live-image-amd64.hybrid.iso`. The live session account is `vibian` and logs in automatically; the installer asks for account details during installation.

You can also build on a hosted Linux runner with the GitHub Actions workflow. It starts manually and does not need virtualization on your computer.

## Included

- Debian Stable, amd64
- XFCE desktop and Debian live system
- Firefox ESR, NetworkManager, Mousepad and a terminal
- Turkish locale and keyboard
- Debian installer launcher

The wallpaper and desktop theme are still the default Debian/XFCE ones. Those are good next steps to customize together.
