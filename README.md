# Tilix image preview

[简体中文](README.zh-CN.md) · [![CI](https://github.com/uuie/tilix-kitty-preview/actions/workflows/ci.yml/badge.svg)](https://github.com/uuie/tilix-kitty-preview/actions/workflows/ci.yml)

Open a local image link in the Codex CLI sidebar and see the picture inside Tilix. This Ubuntu 26.04 **amd64** package adds a **Tilix (Image Preview)** launcher. It runs Ubuntu's Tilix with a private GTK 3 VTE that can draw the static images Herdr sends through the Kitty graphics protocol.

![A photograph of red maple leaves rendered in the Codex CLI sidebar inside Tilix and Herdr](docs/images/preview.png)

The same PNG link in stock Tilix shows the file dimensions above an empty pane. The two screenshots were captured on Wayland using Tilix 1.9.6, Herdr 0.9.5 and Codex CLI 0.173.0. [Stock Tilix screenshot](docs/images/stock.png) · [Photo credit and license](docs/images/README.md)

## Install and pin to the GNOME Dock

1. Open a successful CI run and download **tilix-kitty-preview-ubuntu-26.04-amd64** under **Artifacts**. GitHub requires signing in to download workflow artifacts. [CI runs](https://github.com/uuie/tilix-kitty-preview/actions/workflows/ci.yml)
2. Unzip the artifact, open a terminal in the extracted directory and run

   ```sh
   sha256sum -c ./*.deb.sha256
   sudo apt install ./tilix-kitty-preview_*_amd64.deb
   ```

3. In **Show Apps**, search for **Tilix (Image Preview)**, open its context menu and choose **Pin to Dash**. Both launchers use the Tilix icon. If an older pin opens stock Tilix, remove that pin and pin the preview entry from Show Apps.
4. Open the preview from the Dock, start `herdr`, run `codex` inside it, then open a local PNG link in a Codex response. Herdr and Codex CLI are installed separately.

To open a fresh preview window from a shell already inside Herdr, use a named session.

```sh
env -u HERDR_ENV tilix-kitty-preview -e herdr --session tilix-image-preview
```

## What the package changes

The launcher starts a separate `/usr/bin/tilix` process. The dynamic loader finds its VTE in `/opt/tilix-kitty-preview/lib` for that process only. Shells and programs started inside the terminal use their usual library lookup. Both Tilix launchers read your existing Tilix preferences. The preview window and its desktop entry share the ID `com.gexperts.Tilix.ImagePreview`, so GNOME can associate a running window with the correct pin.

The renderer supports one static RGB or RGBA image and one placement per VTE widget, including Herdr's chunked transfers, placement and deletion. A Herdr split still shares the outer widget. Clients that send larger chunks, such as direct `kitten icat` with some photos, can exceed the 8,192-character limit per APC command. HTML and Markdown layout come from the application opening the file. The private VTE is based on Ubuntu's `0.84.0-2` source and needs a rebuild to pick up future distribution fixes. [Ubuntu source package](https://packages.ubuntu.com/source/resolute/vte2.91)

To uninstall, remove the preview pin and run `sudo apt remove tilix-kitty-preview`.

## Build and test

From this checkout on an amd64 Linux machine with Docker, run

```sh
docker build -t tilix-kitty-preview-build .
mkdir -p dist
docker run --rm --user "$(id -u):$(id -g)" -e HOME=/tmp \
  -v "$PWD:/src:ro" -v "$PWD/dist:/out" \
  tilix-kitty-preview-build ./packaging/build-deb /out
docker run --rm -v "$PWD:/src:ro" -v "$PWD/dist:/out:ro" \
  tilix-kitty-preview-build ./tests/check-package /out
```

The build verifies the SHA-256 digests of the included Ubuntu source archives, applies the patch and compiles the library. CI installs the package in a disposable container and opens its actual desktop entry under Xvfb. A 64 × 48 image produces exactly 768 pixels of each of four colors in the preview. CI checks the X11 window identity, compares stock Tilix, clears the image, removes the package and verifies the stock files' checksums. The Debian package and its checksum are written to `dist/`.

With the package installed on a GNOME 50 workstation, run `./tests/check-dock` to test pinning on Wayland. It starts a separate headless GNOME session, activates its pinned favorite and checks which desktop entry GNOME associates with the resulting window.

Project code is licensed under LGPL-3.0-or-later. The upstream archives retain their original notices. [License](LICENSE) · [Upstream copyright](upstream/copyright)
