# Installation – Kodi 22 for Raspberry Pi 5

This guide describes how to install the prebuilt Debian packages
for Kodi 22 and FFmpeg with V4L2 Request support.

## 1. Supported system

Tested configuration:

- Raspberry Pi 5 (8 GB RAM)
- Raspberry Pi OS Desktop
- Debian GNU/Linux 13 (Trixie)
- ARM64 / AArch64
- KDE Plasma
- Wayland
- OpenGL ES

## 2. Debian packages

The installation consists of three packages:

| Package | Description |
|---|---|
| `kodi22-rpi5` | Kodi 22 for Raspberry Pi 5 |
| `ffmpeg-rpi-v4l2request` | Custom FFmpeg with V4L2 Request support |
| `ffmpeg-rpi-v4l2request-dev` | FFmpeg development headers and static libraries |

All packages are version `1.0.0` and built for `arm64`.

## 3. Installation

Copy all three `.deb` files into the same directory.

Example using a USB drive:

```bash
cd /media/kodi/Kodi22
```

Install all packages together:

```bash
sudo apt install ./ffmpeg-rpi-v4l2request.deb \
                 ./ffmpeg-rpi-v4l2request-dev.deb \
                 ./kodi22-rpi5.deb
```

APT resolves and installs the required system dependencies.

Installation prefixes:

- Kodi: `/opt/kodi22-wayland-gles`
- FFmpeg: `/opt/ffmpeg-rpi-v4l2request`

The system FFmpeg at `/usr/bin/ffmpeg` is not replaced.

## 4. Verify FFmpeg

Check the installed FFmpeg version:

```bash
/opt/ffmpeg-rpi-v4l2request/bin/ffmpeg -version
```

Check hardware acceleration support:

```bash
/opt/ffmpeg-rpi-v4l2request/bin/ffmpeg -hwaccels
```

The output should include:

```text
v4l2request
```

## 5. Start Kodi

Start Kodi from the terminal:

```bash
/opt/kodi22-wayland-gles/bin/kodi
```

A desktop menu entry named `Kodi 22` is also installed.

## 6. Kodi playback settings

For the tested Raspberry Pi 5 HEVC configuration, use:

| Setting | Value |
|---|---|
| Allow using DRM PRIME Decoder | ON |
| Adjust display HDR mode | OFF |
| Sync playback to display | OFF |

During HEVC playback, Kodi playback information should report:

```text
ff-hevc-drm_prime (HW)
```

For additional build and playback details, see [BUILD.md](../BUILD.md).

## 7. Uninstallation

Remove the three packages:

```bash
sudo apt remove kodi22-rpi5 \
                ffmpeg-rpi-v4l2request \
                ffmpeg-rpi-v4l2request-dev
```

This removes the installed package files.

APT may report other packages as no longer required.
Review the list before considering `apt autoremove`.

## 8. Backup and recovery

Before replacing an existing installation, create a backup of:

- `/opt/kodi22-wayland-gles`
- `/opt/ffmpeg-rpi-v4l2request`
- `/usr/share/applications/kodi22-rpi5.desktop`

The tested installation workflow stores backups on an external USB drive.

To restore a backup, first remove the installed packages and then restore the saved directories and desktop file.

Example restore commands (adjust the backup directory as needed):

```bash
sudo cp -a /media/kodi/Kodi22/backup/before-install-TIMESTAMP/kodi22-wayland-gles /opt/
sudo cp -a /media/kodi/Kodi22/backup/before-install-TIMESTAMP/ffmpeg-rpi-v4l2request /opt/
```

Restore the desktop entry if it was included in the backup:

```bash
sudo cp -a /media/kodi/Kodi22/backup/before-install-TIMESTAMP/kodi22-rpi5.desktop /usr/share/applications/
```

Replace `TIMESTAMP` with the actual backup directory name.

## 9. Important notes

- These packages are built for Raspberry Pi OS / Debian 13 ARM64.
- Custom FFmpeg is installed separately under `/opt`.
- The system FFmpeg remains available at `/usr/bin/ffmpeg`.
- The Kodi build uses Wayland and OpenGL ES.
- Hardware decoding depends on the Raspberry Pi 5 video driver stack and Kodi playback settings.
- Results may vary with different displays, video files and system configurations.
