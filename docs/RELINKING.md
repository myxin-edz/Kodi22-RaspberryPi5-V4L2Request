# Kodi 22 Raspberry Pi 5 - Relinking Guide

## Release information

- Project release: v1.3.0
- Kodi version: 22.0-RC2 (Piers)
- Kodi commit: ec650fcc9f5d32976ffcc515ed328b23b1023a3b
- Architecture: ARM64 / AArch64
- Windowing: Wayland
- Rendering: OpenGL ES
- Build environment: Debian 13 amd64
- Cross-compiler: GCC 14.2.0-19

## Purpose

This archive provides the explicitly referenced object files,
static libraries and linker command used to link Kodi.

It allows compatible alternative static FFmpeg libraries
to be used without recompiling the Kodi object files.

## Archive contents

- build/: Kodi object files and static libraries
- sysroot/: archived FFmpeg and LCMS2 static libraries
- original-link.txt: original CMake linker command
- relink-kodi.sh: automated relinking script
- EXPECTED-BINARY-SHA256: reference binary checksum
- SHA256SUMS: archive checksums
- tests/: FFmpeg marker test source
- licenses/: license notices
- validation/: relinking validation reports

The archive contains 225 unique explicit linker input files:
one object file and 224 static libraries.

## Requirements

- Debian 13 amd64
- GCC/G++ 14 AArch64 cross-toolchain
- AArch64 binutils
- Python 3.13
- Bash
- GNU coreutils
- file
- Compatible Raspberry Pi 5 ARM64 sysroot

The archive does not include a complete sysroot or compiler.
Matching system libraries and development files are required.

## Verify archive integrity

    sha256sum -c SHA256SUMS

## Relink Kodi

    export RPI_SYSROOT=/opt/rpi5-sysroot
    ./relink-kodi.sh "$PWD/kodi-wayland-relinked"

The output file must not already exist.

Expected SHA256 with the original build environment:

    99c20974929d792aa9c3905b6f76c8265ded8fe5ae6d6e16b2a09f324db43df7

## Alternative FFmpeg libraries

Provide compatible ARM64 static libraries:

- libavcodec.a
- libavfilter.a
- libavformat.a
- libavutil.a
- libswresample.a
- libswscale.a

    FFMPEG_LIB_DIR=/path/to/ffmpeg/lib \
        ./relink-kodi.sh "$PWD/kodi-wayland-custom"

The libraries must be compatible with the FFmpeg API and ABI
expected by the compiled Kodi objects.

Additional trusted linker arguments can be supplied through
EXTRA_LINKER_FLAGS.

## Reproduce the marker test

    ALT="$(mktemp -d)"

    cp sysroot/opt/ffmpeg-rpi-v4l2request/lib/*.a "$ALT/"

    aarch64-linux-gnu-gcc-14 -O2 -fPIC \
        -c tests/relink-marker.c \
        -o "$ALT/relink-marker.o"

    aarch64-linux-gnu-ar rcs \
        "$ALT/libavutil.a" "$ALT/relink-marker.o"

    FFMPEG_LIB_DIR="$ALT" \
    EXTRA_LINKER_FLAGS="-Wl,--undefined=myxin_ffmpeg_relink_marker" \
        ./relink-kodi.sh "$PWD/kodi-wayland-marker-test"

    aarch64-linux-gnu-nm --defined-only \
        kodi-wayland-marker-test \
        | grep myxin_ffmpeg_relink_marker

    strings kodi-wayland-marker-test \
        | grep -F 'MyXiN FFmpeg relinking validation v1.3.0'

## Validation

The following tests passed on December 12, 2026:

- Manual byte-identical relinking.
- Manual relinking with a modified FFmpeg archive.
- Automated byte-identical relinking from archived files.
- Automated relinking with alternative FFmpeg libraries.
- Marker symbol and marker string verification.
- Manual and automated modified binaries were byte-identical.

The original Kodi binary remained unchanged.

## Source code

Kodi:

https://github.com/myxin-edz/xbmc/tree/ec650fcc9f5d32976ffcc515ed328b23b1023a3b

FFmpeg:

https://code.ffmpeg.org/Kwiboo/FFmpeg.git

FFmpeg commit:

    a1c11a5bb298edd26ab1599f04186ab7414ea45f

Corresponding source archives, build configuration,
dependency sources and license notices are intended to
accompany release v1.3.0.

## Limitations

Validation used the original Debian 13 cross-toolchain
and Raspberry Pi 5 sysroot.

A completely independent build environment has not
been validated.

The marker test demonstrates static library replacement,
not a complete rebuild of FFmpeg from modified source.

The generated test binaries were not installed or
runtime-tested on the Raspberry Pi 5.

The original release packages remained unchanged.

This software is provided without warranty.
