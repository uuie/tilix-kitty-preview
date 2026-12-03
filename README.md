# Tilix image preview

[简体中文](README.zh-CN.md) · [![CI](https://github.com/uuie/tilix-kitty-preview/actions/workflows/ci.yml/badge.svg)](https://github.com/uuie/tilix-kitty-preview/actions/workflows/ci.yml)

Open a local image link in the Codex CLI sidebar and see the picture inside Tilix. On Ubuntu **22.04, 24.04 and 26.04 LTS (amd64)**, the package adds a **Tilix (Image Preview)** launcher. It runs the distribution's Tilix with a private GTK 3 VTE that draws the static images Herdr sends through the Kitty graphics protocol.

![A photograph of red maple leaves rendered in the Codex CLI sidebar inside Tilix and Herdr](docs/images/preview.png)

The same PNG link in stock Tilix shows the file dimensions above an empty pane. The two screenshots were captured on Wayland using Tilix 1.9.6, Herdr 0.9.5 and Codex CLI 0.173.0. [Stock Tilix screenshot](docs/images/stock.png) · [Photo credit and license](docs/images/README.md)

## Install and pin to the GNOME Dock

Download the package for your Ubuntu version and the checksum file from the same release. [Latest release](https://github.com/uuie/tilix-kitty-preview/releases/latest) · [SHA256SUMS](https://github.com/uuie/tilix-kitty-preview/releases/latest/download/SHA256SUMS)

| Ubuntu (amd64) | Base VTE source | Download |
| --- | --- | --- |
| 22.04 LTS (Jammy) | `0.68.0-1ubuntu0.1` | [22.04 .deb](https://github.com/uuie/tilix-kitty-preview/releases/latest/download/tilix-kitty-preview-ubuntu-22.04-amd64.deb) |
| 24.04 LTS (Noble) | `0.76.0-1ubuntu0.1` | [24.04 .deb](https://github.com/uuie/tilix-kitty-preview/releases/latest/download/tilix-kitty-preview-ubuntu-24.04-amd64.deb) |
| 26.04 LTS (Resolute) | `0.84.0-2` | [26.04 .deb](https://github.com/uuie/tilix-kitty-preview/releases/latest/download/tilix-kitty-preview-ubuntu-26.04-amd64.deb) |

In the directory containing both downloaded files, run

```sh
. /etc/os-release
sha256sum --ignore-missing -c SHA256SUMS &&
  sudo apt install "./tilix-kitty-preview-ubuntu-${VERSION_ID}-amd64.deb"
```

In **Show Apps**, search for **Tilix (Image Preview)**, open its context menu and choose **Pin to Dash**. Both launchers use the Tilix icon. If an older pin opens stock Tilix, remove that pin and pin the preview entry from Show Apps. Open it from the Dock, start `herdr`, run `codex` inside it, then open a local PNG link in a Codex response. Herdr and Codex CLI are installed separately.

To open a fresh preview window from a shell already inside Herdr, use a named session.

```sh
env -u HERDR_ENV tilix-kitty-preview -e herdr --session tilix-image-preview
```

## What the package changes

The launcher starts a separate `/usr/bin/tilix` process. The dynamic loader finds its VTE in `/opt/tilix-kitty-preview/lib` for that process only. Shells and programs started inside the terminal use their usual library lookup. Both Tilix launchers read your existing Tilix preferences. The preview window and its desktop entry share the ID `com.gexperts.Tilix.ImagePreview`, so GNOME can associate a running window with the correct pin.

The renderer supports one static RGB or RGBA image and one placement per VTE widget, including Herdr's chunked transfers, placement and deletion. A Herdr split still shares the outer widget. Clients that send larger chunks, such as direct `kitten icat` with some photos, can exceed the 8,192-character limit per APC command. HTML and Markdown layout come from the application opening the file.

Each package uses its release's Ubuntu VTE source and needs a rebuild to pick up subsequent distribution fixes. After an Ubuntu release upgrade, install the package for the new release. [Jammy source](https://packages.ubuntu.com/source/jammy-updates/vte2.91) · [Noble source](https://packages.ubuntu.com/source/noble-updates/vte2.91) · [Resolute source](https://packages.ubuntu.com/source/resolute/vte2.91)

To uninstall, remove the preview pin and run `sudo apt remove tilix-kitty-preview`.

## Build and test

From this checkout on an amd64 Linux machine with Docker, set `ubuntu` to `22.04`, `24.04` or `26.04`.

```sh
ubuntu=22.04
image=tilix-kitty-preview-build:$ubuntu
docker build --build-arg UBUNTU_VERSION="$ubuntu" -t "$image" .
mkdir -p "dist/$ubuntu"
docker run --rm --user "$(id -u):$(id -g)" -e HOME=/tmp \
  -v "$PWD:/src:ro" -v "$PWD/dist/$ubuntu:/out" "$image" ./packaging/build-deb /out
docker run --rm -v "$PWD:/src:ro" -v "$PWD/dist/$ubuntu:/out:ro" \
  "$image" ./tests/check-package /out
```

The build verifies the Ubuntu source archives, applies the shared renderer and release-specific integration patches, and writes the package and checksum to `dist/$ubuntu/`. CI installs each package in a container of the same release and opens its actual desktop entry under Xvfb. A 64 × 48 test image produces exactly 768 pixels of each of four colors. CI also checks the X11 window identity, compares stock Tilix, clears the image, removes the package and verifies the stock files' checksums. Pushing a `v<version>` tag after CI passes publishes the three tested packages from that commit to GitHub Releases.

With the package installed on a GNOME 50 workstation, run `./tests/check-dock` to test pinning on Wayland. It starts a separate headless GNOME session, activates its pinned favorite and checks which desktop entry GNOME associates with the resulting window.

Project code is licensed under LGPL-3.0-or-later. The upstream archives retain their original notices. [License](LICENSE) · [Upstream sources and copyright by release](upstream/)
