FROM ubuntu:26.04

RUN apt-get update && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
    build-essential dpkg-dev gettext libfast-float-dev libgnutls28-dev libgtk-3-dev \
    libicu-dev liblz4-dev libpcre2-dev libsimdutf-dev libsystemd-dev libxml2-utils \
    meson ninja-build patch pkg-config zlib1g-dev \
    dbus-daemon desktop-file-utils gsettings-desktop-schemas libharfbuzz-gobject0 \
    python3-pil tilix x11-utils xauth xvfb \
    && rm -rf /var/lib/apt/lists/*
WORKDIR /src
