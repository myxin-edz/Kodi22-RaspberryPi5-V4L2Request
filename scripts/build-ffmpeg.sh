#!/usr/bin/env bash
set -euo pipefail

JOBS="${JOBS:-3}"
SOURCE_DIR="$HOME/src/ffmpeg-rpi-v4l2request"
PREFIX="/opt/ffmpeg-rpi-v4l2request"
REPOSITORY="https://code.ffmpeg.org/Kwiboo/FFmpeg.git"
BRANCH="v4l2request-v3-pixfmts"
COMMIT="a1c11a5bb298edd26ab1599f04186ab7414ea45f"

if [[ $EUID -eq 0 ]]; then
    echo "Bitte ohne sudo starten."
    exit 1
fi

mkdir -p "$HOME/src"

if [[ ! -d "$SOURCE_DIR/.git" ]]; then
    git clone --branch "$BRANCH" "$REPOSITORY" "$SOURCE_DIR"
fi

cd "$SOURCE_DIR"
git checkout "$COMMIT"

./configure \
    --prefix="$PREFIX" \
    --enable-v4l2-request \
    --enable-libdrm \
    --enable-static \
    --disable-shared \
    --enable-pic \
    --disable-ffplay \
    --disable-debug

make -j"$JOBS"
sudo make install

echo "FFmpeg V4L2 Request wurde installiert."
