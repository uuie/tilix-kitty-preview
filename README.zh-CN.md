# Tilix 图像预览

[English](README.md) · [![CI](https://github.com/uuie/tilix-kitty-preview/actions/workflows/ci.yml/badge.svg)](https://github.com/uuie/tilix-kitty-preview/actions/workflows/ci.yml)

在 Tilix 里用 Herdr 运行 Codex CLI，点开回答中的本地图片链接，右侧栏就能显示图片。项目支持 **Ubuntu 22.04、24.04 和 26.04 LTS（amd64）**。安装后会多一个 **Tilix 图像预览** 启动项。它沿用当前发行版的 Tilix，给这个进程单独加载支持 Herdr 静态图片传输的 GTK 3 VTE。

![在 Tilix 和 Herdr 中，Codex CLI 右侧栏显示了红枫叶照片](docs/images/preview.png)

用普通版 Tilix 打开同一个 PNG，只能看到尺寸，下面的区域是空白的。这组截图来自 Wayland 下实际运行的 Tilix 1.9.6、Herdr 0.9.5 和 Codex CLI 0.173.0。[普通版对照截图](docs/images/stock.png) · [照片署名与许可](docs/images/README.md)

## 安装并固定到 GNOME Dock

下载与当前 Ubuntu 版本对应的安装包，以及同一次发布的校验文件。[最新 Release](https://github.com/uuie/tilix-kitty-preview/releases/latest) · [SHA256SUMS 校验文件](https://github.com/uuie/tilix-kitty-preview/releases/latest/download/SHA256SUMS)

| Ubuntu（amd64） | VTE 源码版本 | 安装包 |
| --- | --- | --- |
| 22.04 LTS（Jammy） | `0.68.0-1ubuntu0.1` | [下载 22.04 .deb](https://github.com/uuie/tilix-kitty-preview/releases/latest/download/tilix-kitty-preview-ubuntu-22.04-amd64.deb) |
| 24.04 LTS（Noble） | `0.76.0-1ubuntu0.1` | [下载 24.04 .deb](https://github.com/uuie/tilix-kitty-preview/releases/latest/download/tilix-kitty-preview-ubuntu-24.04-amd64.deb) |
| 26.04 LTS（Resolute） | `0.84.0-2` | [下载 26.04 .deb](https://github.com/uuie/tilix-kitty-preview/releases/latest/download/tilix-kitty-preview-ubuntu-26.04-amd64.deb) |

把两个文件放在同一目录，在该目录打开终端后运行

```sh
. /etc/os-release
sha256sum --ignore-missing -c SHA256SUMS &&
  sudo apt install "./tilix-kitty-preview-ubuntu-${VERSION_ID}-amd64.deb"
```

在 GNOME 的「显示应用程序」里搜索 **Tilix 图像预览**（英文桌面显示 **Tilix (Image Preview)**），右键固定到 Dock。两个启动项沿用同一个图标。如果旧图标打开的是普通版，可取消固定，再从应用列表固定预览版。从 Dock 打开预览版，启动 `herdr`，在其中运行 `codex`，然后打开 Codex 回答里的本地 PNG 链接。Herdr 和 Codex CLI 需要另外安装。

如果已经在 Herdr 里，可以直接用下面的命令打开一个新的预览窗口和具名会话。

```sh
env -u HERDR_ENV tilix-kitty-preview -e herdr --session tilix-image-preview
```

## 安装范围和显示能力

启动器单独启动一个 `/usr/bin/tilix` 进程，让动态加载器从 `/opt/tilix-kitty-preview/lib` 加载该进程所需的 VTE。终端内启动的 shell 和其他程序按各自原有的路径查找库。两个 Tilix 入口共用已有偏好设置。预览窗口和桌面启动项使用同一个 ID `com.gexperts.Tilix.ImagePreview`，GNOME 可以据此把窗口归到预览版图标。

每个 VTE 控件可显示一张静态 RGB 或 RGBA 位图，支持 Herdr 的分块传输、定位和清除。Herdr 的多个分栏仍共用外层终端控件。每条 APC 控制序列最多 8,192 个字符，直接用 `kitten icat` 发送某些照片会超过这个上限。HTML 和 Markdown 的排版由打开文件的应用负责。

每个安装包的私有 VTE 都基于对应 Ubuntu 版本的源码。跟进发行版的后续修复需要重新构建。升级 Ubuntu 大版本后，请安装新系统对应的包。[Jammy 源码](https://packages.ubuntu.com/source/jammy-updates/vte2.91) · [Noble 源码](https://packages.ubuntu.com/source/noble-updates/vte2.91) · [Resolute 源码](https://packages.ubuntu.com/source/resolute/vte2.91)

卸载时，先取消固定预览版图标，再运行 `sudo apt remove tilix-kitty-preview`。

## 本地构建和测试

在有 Docker 的 amd64 Linux 机器上，进入仓库目录，把 `ubuntu` 设为 `22.04`、`24.04` 或 `26.04`。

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

构建脚本先校验 Ubuntu 源码包，再应用共用的绘图补丁和对应发行版的适配补丁。生成的 Debian 包和校验文件在 `dist/$ubuntu/` 中。CI 在对应版本的容器内安装软件包，通过实际桌面启动项打开 Tilix，在 Xvfb 中检查窗口身份和像素。一张 64 × 48 的测试图有四种颜色，预览版必须每种恰好显示 768 个像素。测试还会与普通版对照、检查清除效果、卸载预览版，并核对系统文件校验值。提交通过 CI 后，推送指向该提交的 `v<版本号>` 标签，就会把三个已测的软件包发布到 GitHub Releases。

在已经安装软件包的 GNOME 50 工作站上，可以运行 `./tests/check-dock` 验证 Wayland 的固定图标。脚本启动一个独立的无显示器 GNOME 会话，从该会话的固定项打开窗口，并检查 GNOME 实际将窗口归到了哪个桌面启动项。

项目代码采用 LGPL-3.0-or-later 许可，上游源码保留各自的版权声明。[项目许可](LICENSE) · [各发行版的上游源码和版权说明](upstream/)
