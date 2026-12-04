#!/usr/bin/env bash
set -euo pipefail

JOBS="${JOBS:-3}"
SOURCE_DIR="$HOME/src/kodi22"
BUILD_DIR="$HOME/src/kodi22-wayland-gles-build"
PREFIX="/opt/kodi22-wayland-gles"
REPOSITORY="https://github.com/xbmc/xbmc.git"
BRANCH="Piers"
COMMIT="cbe6334ad59832ad2eecdb07906763cd16691509"
FFMPEG_PREFIX="/opt/ffmpeg-rpi-v4l2request"

if [[ $EUID -eq 0 ]]; then
    echo "Bitte ohne sudo starten."
    exit 1
fi

if [[ ! -x "$FFMPEG_PREFIX/bin/ffmpeg" ]]; then
    echo "Custom FFmpeg wurde nicht gefunden."
    echo "Bitte zuerst build-ffmpeg.sh ausführen."
    exit 1
fi

mkdir -p "$HOME/src"

if [[ ! -d "$SOURCE_DIR/.git" ]]; then
    git clone --branch "$BRANCH" "$REPOSITORY" "$SOURCE_DIR"
fi

cd "$SOURCE_DIR"
git checkout "$COMMIT"

export PKG_CONFIG_PATH="$FFMPEG_PREFIX/lib/pkgconfig:${PKG_CONFIG_PATH:-}"

cmake -S "$SOURCE_DIR" -B "$BUILD_DIR" \
    -G Ninja \
    -DCMAKE_BUILD_TYPE=Release \
    -DCMAKE_INSTALL_PREFIX="$PREFIX" \
    -DCORE_PLATFORM_NAME=wayland \
    -DAPP_RENDER_SYSTEM=gles \
    -DENABLE_INTERNAL_SWIG=ON \
    -DENABLE_INTERNAL_FFMPEG=OFF \
    -DENABLE_INTERNAL_FLATBUFFERS=ON \
    -DFFMPEG_PATH="$FFMPEG_PREFIX"

cmake --build "$BUILD_DIR" --parallel "$JOBS"
sudo cmake --install "$BUILD_DIR"

echo "Kodi 22 wurde installiert."
