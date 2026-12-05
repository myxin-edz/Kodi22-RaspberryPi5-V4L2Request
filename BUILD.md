# Build Instructions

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
