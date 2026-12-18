<div align="center">

<img src="assets/logo.png" alt="Anatol-X logo" width="180">

# Anatol-X Linux

**A desktop Linux experience built on Debian.**

[Website](https://anatolialabs.github.io/Anatol-X/) ·
[Wiki](https://github.com/AnatoliaLabs/Anatol-X/wiki) ·
[Anatolia Labs](https://anatolialabs.github.io/) ·
[Report an issue](https://github.com/AnatoliaLabs/Anatol-X/issues)

</div>

---

## About

**Anatol-X** is a Linux distribution in development by Anatolia Labs.
It brings together a Debian foundation, the KDE Plasma desktop, and
applications for everyday computing.

The current development version is **Anatol-X 1.0 Pre-Release**.

> **Development notice:** Anatol-X is still under development.
> Features and packages may change, and development images may contain
> bugs. A public stable release is not yet available.

## Current development configuration

The current amd64 image configuration includes:

- **Debian 13 Trixie** as the distribution base.
- **KDE Plasma 6**, with Wayland as the default session and X11 available.
- The **Liquorix kernel** and matching headers.
- **Calamares** for graphical installation.
- **APT**, **Nala**, and **Flatpak**, with Flathub configured.
- **ONLYOFFICE Desktop Editors**, installed as a system Flatpak.
- **Wine**, including 32-bit and 64-bit support.
- A custom **Anatol-X GRUB theme**.
- Anatolia Labs applications and system packages through the
  Anatol-X APT repository.

The current image configuration does **not** include KDE Discover,
htop, or the experimental Anatol-X Updater by default. Flatpak and
Flathub remain available.

These features describe the development configuration. They may change
and should not be considered fully verified on all hardware or in every
installation scenario.

## Download

A public stable release is **not available yet**.

Download information will be shared on the
[Anatol-X website](https://anatolialabs.github.io/Anatol-X/) when
a release is ready.

## Compatibility notes

- **Architecture:** The current development image targets
  **amd64 / x86-64**.
- **Secure Boot:** Liquorix kernels are not signed for standard Secure
  Boot. Disabling Secure Boot may be necessary unless you use a suitable
  custom signing and enrollment setup.
- **Hardware:** Graphics, Wi-Fi, audio, and other hardware should be
  tested in the live environment before installation.
- **Wine:** Compatibility varies by application. Some Windows software,
  games, and anti-cheat systems may not work.

Always back up important data before installing or testing an operating
system.

## Packages and updates

Anatol-X uses **APT** for Debian and Anatolia Labs packages. The Anatol-X
APT repository is signed, and APT verifies repository metadata.

**Flatpak** and **Flathub** are also configured for application
installation. ONLYOFFICE Desktop Editors is included in the current
development image as a system Flatpak.

- [Browse the Anatol-X package repository](https://anatolialabs.github.io/anatol-x-apt/)
- [Package repository source](https://github.com/AnatoliaLabs/anatol-x-apt)

## Documentation

The [Anatol-X Wiki](https://github.com/AnatoliaLabs/Anatol-X/wiki)
is being developed to provide installation, package management, and
troubleshooting information.

## Development

Anatol-X uses Debian's
[live-build](https://live-team.pages.debian.net/live-manual/) tools to
produce development images.

Development builds are intended for testing. Their contents may change,
and a successful build alone does not guarantee that booting, hardware
support, or installation has been verified.

## Developers & core team

- **Yusuf Baran Kolsuzoğlu** — [@yusufbaran11](https://github.com/yusufbaran11)
- **Kağan Kırıktaş** — [@C-Stone-Labs](https://github.com/C-Stone-Labs)
- **Cuma Turan Yenilmez** — [@cumaturanyenilmez-rgb](https://github.com/cumaturanyenilmez-rgb)
- **Ali Turan Dal** — [@ATDNexus](https://github.com/ATDNexus)

## Feedback and contact

Found a problem or have an idea? Open an issue:

[GitHub Issues →](https://github.com/AnatoliaLabs/Anatol-X/issues)

For direct contact:

- **Primary email:** [anatoliaosf@proton.me](mailto:anatoliaosf@proton.me)
- **Secondary email:** [anatoliaosf@gmail.com](mailto:anatoliaosf@gmail.com)

Please remove passwords, private keys, and other sensitive information
before sharing logs or screenshots.

## License and acknowledgments

This repository is licensed under the
[GNU General Public License v3.0](LICENSE). Individual packages and
third-party components may use their own licenses.

Thanks to the projects and communities that make Anatol-X possible:

- [Debian](https://www.debian.org/)
- [KDE Plasma](https://kde.org/plasma-desktop/)
- [Liquorix](https://liquorix.net/)
- [Debian Live](https://live-team.pages.debian.net/)
- [Calamares](https://calamares.io/)

---

<div align="center">

**Anatol-X** · Made by Anatolia Labs

</div>
