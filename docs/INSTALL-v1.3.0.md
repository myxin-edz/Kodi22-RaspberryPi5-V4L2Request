# Kodi 22 Raspberry Pi 5 - Installation v1.3.0

## Requirements

- Raspberry Pi 5
- Debian 13 / Raspberry Pi OS based on Trixie
- ARM64 operating system
- Wayland desktop session
- Compatible graphics drivers

Kodi 22.0-RC2 is an upstream release candidate.

## 1. Check architecture

    dpkg --print-architecture

Expected result:

    arm64

## 2. Download release packages

Download the five runtime Debian packages and SHA256SUMS
from the project GitHub Releases page.

https://github.com/myxin-edz/Kodi22-RaspberryPi5-V4L2Request/releases

Store the five runtime packages in a separate directory.

The two development packages are optional.

Source and relinking archives are not required for
normal Kodi operation.

## 3. Verify downloads

Compare the SHA256 checksums of the downloaded packages
against the release SHA256SUMS file.

    sha256sum ./*.deb

## 4. Back up existing Kodi data

Close Kodi before installation.

Back up any existing Kodi profiles and configuration
directories before upgrading or replacing packages.

## 5. Simulate installation

From the directory containing only the new runtime packages:

    sudo apt update
    sudo apt-get -s install ./*.deb

Review the proposed package changes.

Do not continue if unexpected package removals or
dependency conflicts are reported.

## 6. Install Kodi

    sudo apt install ./*.deb

## 7. Start Kodi

Use a separate profile:

    env KODI_DATA="$HOME/.kodi22-wayland-gcc14" \
        /opt/kodi22-wayland-gles-gcc14/bin/kodi \
        --windowing=wayland

## 8. Verify installation

    dpkg --audit
    sudo apt-get check

List installed packages:

    dpkg -l 'kodi22-wayland*'

## 9. Kodi log

The separate profile uses:

    ~/.kodi22-wayland-gcc14/temp/kodi.log

Check the Kodi version:

    grep 'Starting Kodi' \
        ~/.kodi22-wayland-gcc14/temp/kodi.log

Check for permanent add-on loading failures:

    grep -i 'Permanent failure' \
        ~/.kodi22-wayland-gcc14/temp/kodi.log

## Notes

The custom FFmpeg libraries are statically linked into
the Kodi executable.

The original custom FFmpeg Debian packages are not
direct runtime dependencies of this Kodi build.

Installation and upgrade were validated on the
project Raspberry Pi 5 test system.

A completely clean independent installation has not
been validated.

Hardware decoding performance depends on the system,
drivers and video material.
