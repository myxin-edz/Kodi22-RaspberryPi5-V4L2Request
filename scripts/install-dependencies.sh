#!/usr/bin/env bash
set -euo pipefail

if [[ $EUID -eq 0 ]]; then
    echo "Bitte ohne sudo starten."
    exit 1
fi

echo "Aktualisiere Paketlisten..."
sudo apt update

PACKAGES=(
    build-essential
    cmake
    ninja-build
    git
    pkg-config
    meson
    python3
    python3-dev
    nasm
    yasm
    autoconf
    automake
    libtool
    gettext
    curl
    wget

    # Grafik und Wayland
    libdrm-dev
    libegl-dev
    libgles-dev
    libwayland-dev
    wayland-protocols
    waylandpp-dev
    libinput-dev
    libudev-dev
    libxkbcommon-dev

    # FFmpeg
    libavcodec-dev
    libavformat-dev
    libavutil-dev
    libswscale-dev
    libswresample-dev
    libavfilter-dev

    # Audio und Medien
    libasound2-dev
    libpulse-dev
    libass-dev
    libbluray-dev
    libcdio-dev
    libiso9660-dev
    libtinyxml-dev
    libva-dev
    libshairplay-dev
    libudfread-dev

    # Netzwerk und System
    libsmbclient-dev
    libnfs-dev
    libavahi-client-dev
    libavahi-common-dev
    libbluetooth-dev
    libdbus-1-dev
    libplist-dev
    libcap-dev
    libmicrohttpd-dev

    # Schrift, Datenbanken und weitere Bibliotheken
    libfreetype-dev
    libfribidi-dev
    libfstrcmp-dev
    liblcms2-dev
    libsqlite3-dev
    libmariadb-dev
    libcurl4-openssl-dev
    libssl-dev
    libxslt1-dev
    liblirc-dev
    liblzo2-dev
    libpcre2-dev
    uuid-dev
    zlib1g-dev
    libexiv2-dev
    libfmt-dev
    libgif-dev
    libjpeg-dev
    libpng-dev
    libspdlog-dev
    libtag1-dev
    libtinyxml2-dev
    libxml2-dev
)

echo "Installiere Build-Abhängigkeiten..."
sudo apt install -y "${PACKAGES[@]}"

echo
echo "Alle aufgeführten Build-Abhängigkeiten wurden installiert."
