## Kodi 22 on Raspberry Pi 5 – V4L2 Request

*A custom Kodi 22 build for Raspberry Pi 5 with HEVC hardware decoding using FFmpeg V4L2 Request.*

*Project goal*

This project documents how to build, install and run Kodi 22 on Raspberry Pi 5 with hardware-accelerated HEVC decoding under Debian GNU/Linux 13.

**Tested hardware and software:**
- Raspberry Pi 5 (8 GB RAM)
- Raspberry Pi OS Desktop (based on Debian 13 Trixie)
- ARM64 / AArch64
- Linux kernel 6.18.65+rpt-rpi-2712
- Kodi 22 (Piers)
- Custom FFmpeg with V4L2 Request support
- KDE Plasma Desktop
- Wayland
- OpenGL ES

***The custom FFmpeg build enables:***
- V4L2 Request
- HEVC V4L2 Request hardware acceleration
- DRM PRIME support

***The Kodi playback information reports:***
- `ff-hevc-drm_prime (HW)`

***The Raspberry Pi 5 HEVC decoder device used during testing is:***

- `/dev/video19`

## Screenshots

**The following screenshots document the working Kodi 22 installation and HEVC hardware decoding on Raspberry Pi 5.**

**1. Media information – 4K HEVC**

![Media information – 4K HEVC](docs/screenshots/01-media-information.png)

**2. Hardware decoding – DRM PRIME**

![Hardware decoding – DRM PRIME](docs/screenshots/02-hardware-decoding.png)

**3. System information**

![System information](docs/screenshots/03-system-information.png)

**4. Kodi DRM PRIME settings**

![Kodi DRM PRIME settings](docs/screenshots/04-kodi-settings.png)

*The Kodi player information confirms hardware decoding with `ff-hevc-drm_prime (HW)`. *

## Build directories

***The original build used these locations:***
- FFmpeg source: `~/src/ffmpeg-rpi-v4l2request`
- Kodi source: `~/kodi22`
- Kodi build: `~/src/kodi22-wayland-gles-build`

## Installation

See [docs/INSTALL.md](docs/INSTALL.md) for installation using the prebuilt Debian packages.

See [BUILD.md](BUILD.md) for build and installation instructions when building from source.

## Status

- Kodi 22 starts successfully.
- Waipu.tv playback was tested.
- HEVC hardware decoding was verified on the Raspberry Pi 5.
- Tested 4K HEVC playback achieved approximately 29–30 FPS.
- A Dolby Vision film was also tested and played at approximately 30 FPS.

*The Dolby Vision result applies only to the tested video file and does not guarantee support for every Dolby Vision profile.*

*Results depend on video material and system configuration.*

## Licenses

See [licenses/README.md](licenses/README.md) for Kodi, FFmpeg and third-party license information.

## Disclaimer

*This project is provided for educational and documentation purposes. Kodi, FFmpeg and third-party add-ons remain the property of their respective authors and are subject to their own licenses.*
