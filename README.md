# Kodi 22 on Raspberry Pi 5 - V4L2 Request

![Platform](https://img.shields.io/badge/Platform-Raspberry%20Pi%205-red)
![Architecture](https://img.shields.io/badge/Architecture-ARM64-blue)
![Debian](https://img.shields.io/badge/Debian-13%20Trixie-A80030)
![Kodi](https://img.shields.io/badge/Kodi-22.0%20RC2-17B2E7)
![Compiler](https://img.shields.io/badge/GCC-14.2-green)
![Windowing](https://img.shields.io/badge/Windowing-Wayland-blue)

A custom Kodi 22 Piers build for Raspberry Pi 5,
using FFmpeg with V4L2 Request support.

## Release v1.3.0 - Wayland GLES GCC14

The v1.3.0 project release provides a custom ARM64 build
of Kodi 22.0-RC2 for Debian 13.

### Highlights

- Raspberry Pi 5 ARM64 support
- Wayland windowing
- OpenGL ES rendering
- KDE Plasma desktop integration
- GCC 14 cross-compilation
- Custom statically linked FFmpeg
- V4L2 Request support
- Separate Debian packages for binary add-ons
- Binary add-on loading bugfix
- Source archives and build configuration
- Tested FFmpeg relinking support

### Included add-ons

| Add-on | Version |
| --- | --- |
| pvr.waipu | 22.10.5 |
| inputstream.adaptive | 22.3.24 |
| inputstream.ffmpegdirect | 22.2.12 |

### Binary add-on bugfix

An empty alternative binary add-on path could incorrectly
be accepted during binary add-on loading.

This could result in a permanent failure when loading
inputstream.adaptive during repeated Waipu.tv playback.

The custom Kodi build prevents empty alternative binary
paths from being accepted.

The fix was successfully tested with repeated recording
playback and live TV playback.

## Downloads

[GitHub Releases](https://github.com/myxin-edz/Kodi22-RaspberryPi5-V4L2Request/releases)

Release v1.3.0 includes:

### Runtime packages

- kodi22-wayland
- kodi22-wayland-bin
- kodi22-wayland-pvr-waipu
- kodi22-wayland-inputstream-adaptive
- kodi22-wayland-inputstream-ffmpegdirect

### Optional development packages

- kodi22-wayland-addon-dev
- kodi22-wayland-tools-texturepacker

### Source and relinking archives

- kodi22-v1.3.0-sources.tar.gz
- kodi22-v1.3.0-relinking-arm64.tar.gz
- SHA256SUMS

## Installation

See [Installation guide for v1.3.0](docs/INSTALL-v1.3.0.md).

The new packages use the following installation prefix:

    /opt/kodi22-wayland-gles-gcc14

A separate Kodi profile is recommended.

The custom FFmpeg libraries are statically linked into
the Kodi executable. The separately distributed custom
FFmpeg packages are not required as direct runtime
dependencies of this build.

System libpostproc remains dynamically linked.

## Validation

The v1.3.0 packages were tested on Raspberry Pi 5.

Successfully tested:

- Kodi startup
- Wayland and OpenGL ES rendering
- Binary add-on loading
- Waipu.tv live TV playback
- Channel switching
- Repeated recording playback
- Live TV after recording playback
- Clean Kodi shutdown
- Debian package dependency checks

No permanent binary add-on loading failures were found
in the final validation log.

See [Release validation](docs/RELEASE-VALIDATION-v1.3.0.txt).

## Source code and build information

Kodi source repository:

https://github.com/myxin-edz/xbmc/tree/myxin-piers-gcc14

Exact Kodi commit:

    ec650fcc9f5d32976ffcc515ed328b23b1023a3b

FFmpeg repository:

https://code.ffmpeg.org/Kwiboo/FFmpeg.git

Exact FFmpeg commit:

    a1c11a5bb298edd26ab1599f04186ab7414ea45f

Additional documentation:

- [Build instructions](BUILD.md)
- [Source manifest](docs/SOURCE-MANIFEST.md)
- [Relinking guide](docs/RELINKING.md)

## FFmpeg relinking

The separate relinking archive contains 225 unique
explicit linker input files, the original linker command,
an automated relinking script and validation reports.

Both byte-identical relinking and relinking with a
modified static FFmpeg library were successfully tested.

A compatible ARM64 sysroot and GCC 14 cross-toolchain
are required.

## Earlier hardware decoding tests

The following results document the earlier project build,
not a new hardware decoding validation of release v1.3.0.

Tested hardware and software:

- Raspberry Pi 5 (8 GB RAM)
- Raspberry Pi OS Desktop based on Debian 13
- ARM64 / AArch64
- Linux kernel 6.18.65+rpt-rpi-2712
- KDE Plasma
- Wayland
- OpenGL ES

The earlier Kodi playback information reported:

    ff-hevc-drm_prime (HW)

The HEVC decoder device observed during testing was:

    /dev/video19

Tested 4K HEVC playback achieved approximately 29-30 FPS.

A Dolby Vision film was also tested at approximately
30 FPS. This result applies only to the tested file.

### Screenshots from the earlier build

#### Media information - 4K HEVC

![Media information](docs/screenshots/01-media-information.png)

#### Hardware decoding - DRM PRIME

![Hardware decoding](docs/screenshots/02-hardware-decoding.png)

#### System information

![System information](docs/screenshots/03-system-information.png)

#### Kodi DRM PRIME settings

![Kodi settings](docs/screenshots/04-kodi-settings.png)

## Previous releases

Previous release assets and the original native build
instructions remain available for reference.

See [Original installation guide](docs/INSTALL.md).

## Limitations

Kodi 22.0-RC2 is an upstream release candidate.

Hardware video decoding was verified in earlier project
testing but has not been conclusively revalidated for
the final v1.3.0 Wayland build.

A completely independent full rebuild has not been
validated.

Results depend on video material, drivers and system
configuration.

## Licenses

See [License information](licenses/README.md).

Additional source code, license notices and build
information accompany the release archives.

Kodi, FFmpeg and third-party add-ons are subject to
their respective licenses.

This project is provided without warranty.

## Maintainer

MyXiN / myxin-edz
