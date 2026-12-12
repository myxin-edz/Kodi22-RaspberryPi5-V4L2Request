# Kodi 22 Build Instructions

## Release v1.3.0 - GCC14 cross-build

The v1.3.0 release was cross-compiled for Raspberry Pi 5
using a Debian 13 amd64 chroot on a CachyOS x86_64 host.

### Build environment

| Component | Configuration |
| --- | --- |
| Build host | CachyOS x86_64 |
| Build environment | Debian 13 amd64 |
| Target | Raspberry Pi 5 ARM64 |
| GCC / G++ | 14.2.0-19 |
| CMake | 3.31.6 |
| Python | 3.13.5 |
| Binutils | 2.44 |
| Windowing | Wayland |
| Rendering | OpenGL ES |

### Source revisions

Kodi:

https://github.com/myxin-edz/xbmc/tree/myxin-piers-gcc14

    ec650fcc9f5d32976ffcc515ed328b23b1023a3b

FFmpeg:

https://code.ffmpeg.org/Kwiboo/FFmpeg.git

    a1c11a5bb298edd26ab1599f04186ab7414ea45f

See the [source manifest](docs/SOURCE-MANIFEST.md)
for additional source revisions and dependencies.

### Required build components

- Debian 13 amd64 build environment
- GCC 14 AArch64 cross-compiler
- Compatible Raspberry Pi 5 ARM64 sysroot
- Custom static FFmpeg libraries
- Native JsonSchemaBuilder
- Native TexturePacker
- Native FlatBuffers compiler 23.3.3
- Native SWIG 4.5.0
- Kodi and binary add-on sources

### Source archive

Download and extract:

    kodi22-v1.3.0-sources.tar.gz

Verify the extracted files:

    sha256sum -c SHA256SUMS

The archive includes:

- Original source archives
- Additional dependency sources
- Original build scripts
- Adapted public build scripts
- Cross-compilation toolchain configuration
- CMake configuration
- Build environment package inventories
- License notices
- Validation reports

### Public build scripts

The build-scripts-public directory contains:

| Script | Purpose |
| --- | --- |
| build-env.sh | Build environment configuration |
| enter-chroot.sh | Enter the Debian build environment |
| check-build-env.sh | Validate required build components |
| configure-wayland.sh | Configure Kodi |
| build-wayland.sh | Compile Kodi |
| check-dependencies.sh | Inspect package dependencies |
| package-wayland.sh | Create Kodi Debian packages |
| build-addons.sh | Compile binary add-ons |
| check-addons.sh | Validate binary add-ons |
| package-addons.sh | Create separate add-on packages |
| prepare-github-release.sh | Historical release repackaging |

The public scripts require an already prepared build
environment, sysroot, native tools and source directories.

Review build-env.sh and the recorded CMake configuration
before running any build commands.

The scripts are not a complete automated installer for
a fresh build host.

### Build sequence

After preparing the required environment, enter the
Debian chroot using enter-chroot.sh.

Run the following scripts from the public script directory:

    ./check-build-env.sh
    ./build-wayland.sh
    ./check-dependencies.sh
    ./package-wayland.sh
    ./build-addons.sh
    ./check-addons.sh

The separate add-on packaging script requires the path
to the generated kodi22-wayland-bin Debian package:

    ./package-addons.sh /path/to/kodi22-wayland-bin.deb

Review the original scripts and package metadata before
reproducing the final release packaging.

### Relinking

For relinking without recompiling Kodi, download:

    kodi22-v1.3.0-relinking-arm64.tar.gz

See [RELINKING.md](docs/RELINKING.md).

### Build limitations

The original build and relinking operations were
successfully validated.

A completely independent full rebuild using the
adapted public scripts has not been validated.

The complete sysroot and compiler installation are
not included in the release archives.

---

# Original native build instructions

The following historical instructions describe the
earlier native Raspberry Pi build.

They are retained for reference and do not reproduce
the v1.3.0 GCC14 cross-build.


Tested Kodi 22 build for Raspberry Pi 5 running Raspberry Pi OS Desktop,
based on Debian GNU/Linux 13 (Trixie).

## 1. Tested system

- Raspberry Pi 5 (8 GB RAM)
- Raspberry Pi OS Desktop
- Debian 13 (Trixie)
- ARM64 / AArch64
- Linux kernel 6.18.65+rpt-rpi-2712
- KDE Plasma Desktop
- Wayland
- OpenGL ES

## 2. Install build dependencies

Run:

    ./scripts/install-dependencies.sh

## 3. Build FFmpeg

Repository: https://code.ffmpeg.org/Kwiboo/FFmpeg.git

Branch: v4l2request-v3-pixfmts

Tested commit:
a1c11a5bb298edd26ab1599f04186ab7414ea45f

Run:

    ./scripts/build-ffmpeg.sh

Installation prefix: /opt/ffmpeg-rpi-v4l2request

Verify:

    /opt/ffmpeg-rpi-v4l2request/bin/ffmpeg -hwaccels

The output should include:

    v4l2request

## 4. Build Kodi 22

Repository: https://github.com/xbmc/xbmc.git

Branch: Piers

Tested commit:
cbe6334ad59832ad2eecdb07906763cd16691509

Run:

    ./scripts/build-kodi.sh

Installation prefix: /opt/kodi22-wayland-gles

## 5. Verify Kodi installation

Start Kodi:

    /opt/kodi22-wayland-gles/bin/kodi

Check the HEVC decoder device:

    ls -l /dev/video19

The corresponding media device observed during testing:

    /dev/media2

During HEVC playback, Kodi playback information should report:

    ff-hevc-drm_prime (HW)

## 6. Tested playback configuration

For tested 4K HEVC Main10 playback:

- Adjust display HDR mode: OFF
- Sync playback to display: OFF
- Allow using DRM PRIME Decoder: ON

Observed performance: approximately 29–30 FPS.

A Dolby Vision film was also tested and played at approximately 30 FPS.
This result applies to the tested video file and does not guarantee
support for every Dolby Vision profile.

Results depend on video material and system configuration.

## 7. Build scripts

- install-dependencies.sh: installs build dependencies
- build-ffmpeg.sh: builds and installs custom FFmpeg
- build-kodi.sh: builds and installs Kodi 22

The scripts use three parallel jobs by default.

Override the number of jobs:

    JOBS=2 ./scripts/build-ffmpeg.sh
    JOBS=2 ./scripts/build-kodi.sh

## 8. Important notes

- The build scripts use /opt installation prefixes.
- Installation requires sudo privileges.
- Source and build directories are kept under ~/src.
- This project documents a tested configuration.
- Results may vary on other Raspberry Pi OS installations.
