## Kodi 22 on Raspberry Pi 5 – V4L2 Request

*A custom Kodi 22 build for Raspberry Pi 5 with HEVC hardware decoding using FFmpeg V4L2 Request.*

*Project goal*

This project documents how to build and run Kodi 22 on Raspberry Pi 5 with hardware-accelerated HEVC decoding under Debian GNU/Linux 13.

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
- Hardware decoding

***The custom FFmpeg build enables***:
- V4L2 Request
- HEVC V4L2 Request hardware acceleration
- DRM PRIME support

***The Kodi playback information reports***:
- ff-hevc-drm_prime (HW)

***The Raspberry Pi 5 HEVC decoder device used during testing is:***

 - /dev/video19

**Screenshots**

**The following screenshots document the working Kodi 22 installation and HEVC hardware decoding on Raspberry Pi 5.**

1. Media information – 4K HEVC

2. Hardware decoding – DRM PRIME

*The Kodi player information confirms:*

3. ff-hevc-drm_prime (HW)

*System information*

4. Kodi DRM PRIME settings

**Build directories**

***The original build used these locations***:
- FFmpeg source: ~/src/ffmpeg-rpi-v4l2request
- Kodi source: ~/src/kodi22
- Kodi build: ~/src/kodi22-wayland-gles-build

**Installation**

*See ****BUILD.md**** for build and installation instructions.*

***Status***

- Kodi 22 starts successfully. 
- Waipu.tv playback was tested.
- HEVC hardware decoding was verified on the Raspberry Pi 5.

**Disclaimer**

*This project is provided for educational and documentation purposes. Kodi, FFmpeg and third-party add-ons remain the property of their respective authors and are subject to their own licenses.*
