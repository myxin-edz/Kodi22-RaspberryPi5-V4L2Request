# Kodi 22 Raspberry Pi 5 - Source Manifest

## Release information

- Project: Kodi22-RaspberryPi5-V4L2Request
- Release: v1.3.0
- Maintainer: myxin-edz
- Kodi version: 22.0-RC2 (Piers)
- Target: Raspberry Pi 5
- Architecture: ARM64 / AArch64
- Operating system: Debian 13 (trixie)
- Windowing: Wayland
- Rendering: OpenGL ES
- Compiler: GCC 14.2.0-19

## Kodi

Repository:
https://github.com/myxin-edz/xbmc

Branch:
myxin-piers-gcc14

Commit:
ec650fcc9f5d32976ffcc515ed328b23b1023a3b

Archive:
kodi22-ec650fcc9f-source.tar.gz

Includes Raspberry Pi 5 GCC14 cross-build fixes and
a fix preventing empty alternative binary addon paths
from being accepted.

## FFmpeg

Repository:
https://code.ffmpeg.org/Kwiboo/FFmpeg.git

Branch:
v4l2request-v3-pixfmts

Commit:
a1c11a5bb298edd26ab1599f04186ab7414ea45f

Archive:
ffmpeg-v4l2request-a1c11a5-source.tar.gz

Configuration:

    --prefix=/opt/ffmpeg-rpi-v4l2request
    --enable-v4l2-request
    --enable-libdrm
    --enable-static
    --disable-shared
    --enable-pic
    --disable-ffplay
    --disable-debug

License:
LGPL 2.1 or later.

FFmpeg is statically linked into the Kodi executable.
System libpostproc is dynamically linked.

Original FFmpeg build configuration and version
information are included in ffmpeg-build-info/.

## pvr.waipu

Version: 22.10.5

Repository:
https://github.com/flubshi/pvr.waipu.git

Branch: Piers

Commit:
18cacf3f02a13465cc662cc25585b74528ebcef3

Archive:
pvr.waipu-18cacf3f02-source.tar.gz

## inputstream.adaptive

Version: 22.3.24

Repository:
https://github.com/xbmc/inputstream.adaptive.git

Branch: Piers

Commit:
ba7c48115cbb913e10681a4a0eafe653b7f15319

Archive:
inputstream.adaptive-ba7c48115c-source.tar.gz

## inputstream.ffmpegdirect

Version: 22.2.12

Repository:
https://github.com/xbmc/inputstream.ffmpegdirect.git

Branch: Piers

Commit:
0a5d6d8516c1b6eb06d22964ede2c2ebd3be9665

Archive:
inputstream.ffmpegdirect-0a5d6d8516-source.tar.gz

## Additional dependency sources

Included in dependencies/:

- CrossGuid: ca1bf4b810e2d188d04cb6286f957008ee1b7681
- CrossGuid: three Kodi build patches
- Bento4: 1.6.0-641-6-Piers
- FlatBuffers: 23.3.3
- nlohmann JSON: 3.12.0
- SWIG: 4.5.0
- LCMS2: Debian source version 2.16-2+deb13u2

Kodi and addon archives also contain their bundled
source components.

## Build scripts

build-scripts/ contains the original project scripts.

build-scripts-public/ contains adapted scripts with
configurable build paths and environment variables.

build-support/ contains additional packaging support files.

ffmpeg-build-info/ contains the original FFmpeg
configuration and build script.

build-info/ contains compiler information, package
inventories, CMake configuration, linker commands
and validation reports.

## Licenses

License notices are included in licenses/.

The original source archives also contain their
respective upstream license files.

## Relinking

A separate release asset is provided:

kodi22-v1.3.0-relinking-arm64.tar.gz

It contains 225 unique explicit linker input files,
the original linker command, relinking scripts,
license notices and validation reports.

Byte-identical relinking and replacement of a
modified static FFmpeg library were successfully tested.

Reference Kodi executable SHA256:

99c20974929d792aa9c3905b6f76c8265ded8fe5ae6d6e16b2a09f324db43df7

## Limitations

The original build used a Debian 13 amd64 chroot
on a CachyOS x86_64 host.

A complete compiler installation and Raspberry Pi
ARM64 sysroot are not included.

A clean independent full rebuild has not been validated.

The FFmpeg replacement test demonstrates relinking,
not a complete modified FFmpeg source rebuild.

This software is provided without warranty.
