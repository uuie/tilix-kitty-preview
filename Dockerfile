ARG UBUNTU_VERSION=26.04
FROM ubuntu:${UBUNTU_VERSION}
ARG UBUNTU_VERSION

RUN set -eu; set --; \
    if [ "$UBUNTU_VERSION" = 26.04 ]; then set -- libfast-float-dev libsimdutf-dev; fi; \
    apt-get update && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
    build-essential dpkg-dev gettext libgnutls28-dev libgtk-3-dev \
    libicu-dev liblz4-dev libpcre2-dev libsystemd-dev libxml2-utils "$@" \
    meson ninja-build patch pkg-config zlib1g-dev \
    dbus-daemon desktop-file-utils gsettings-desktop-schemas libharfbuzz-gobject0 \
    python3-pil tilix x11-utils xauth xvfb \
    && rm -rf /var/lib/apt/lists/*
WORKDIR /src
