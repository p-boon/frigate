#!/bin/bash

set -euxo pipefail

apt-get -qq update

apt-get -qq install --no-install-recommends -y \
    apt-transport-https \
    gnupg \
    wget \
    procps vainfo \
    unzip locales tzdata libxml2 xz-utils \
    python3-pip \
    curl \
    jq \
    nethogs

mkdir -p -m 600 /root/.gnupg

# enable non-free repo
echo "deb http://deb.debian.org/debian bookworm main contrib non-free non-free-firmware" | tee -a /etc/apt/sources.list
apt update

install_ffmpeg() {
    local dir="$1" url="$2" checksum="$3"
    mkdir -p "/usr/lib/ffmpeg/${dir}"
    mkdir -p "/usr/lib/ffmpeg/rpi/bin"
    wget -qO ffmpeg.tar.xz "${url}"
    echo "${checksum} ffmpeg.tar.xz" | sha256sum -c -
    tar -xf ffmpeg.tar.xz -C "/usr/lib/ffmpeg/${dir}" --strip-components 1 "ffmpeg-7.1.5-linuxarm64-gpl-7.1-rpi/bin/ffmpeg" "ffmpeg-7.1.5-linuxarm64-gpl-7.1-rpi/bin/ffprobe"
    rm -f ffmpeg.tar.xz
    ln -svf /usr/lib/ffmpeg/${dir}/bin/ffmpeg /usr/lib/ffmpeg/rpi/bin/ffmpeg
    ln -svf /usr/lib/ffmpeg/${dir}/bin/ffprobe /usr/lib/ffmpeg/rpi/bin/ffprobe
}

install_ffmpeg 7.1-rpi "https://github.com/p-boon/FFmpeg-Builds/releases/download/2026-11-24-19-11/ffmpeg-7.1.5-linuxarm64-gpl-7.1-rpi.tar.xz" "07ed089fac605d30704e4f67f64c4b7a5ce93249374c3489721adb90955eabd0"