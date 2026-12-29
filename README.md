# Golang Studio Code (GSCode)

A native, fast Go IDE forked from Zed.

Golang Studio Code (GSCode) is a fork of the Zed editor, tailored for Go development. It is built by Argneshin.

## Branding

- **Product name:** Golang Studio Code
- **Short name:** GSCode
- **Built by team:** Argneshin
- **Website:** https://argneshin.ir
- **Telegram:** https://t.me/Argneshin
- **Contact email (About dialog only):** info@argneshin.ir

## Features (Initial Release)

- Forked from Zed v0.215.3
- Default Go configuration for gopls
- About dialog with Argneshin attribution
- Go run/test tasks
- Status bar showing Go version
- Go-specific settings enabled by default

## Install / Build

### Linux

```bash
scripts/setup-sysroot.sh
source /tmp/gsc-env.sh
cargo build --release --package gscode
```

`scripts/setup-sysroot.sh` downloads the needed Ubuntu packages and extracts
them into `/tmp/sysroot`, then writes the build environment to `/tmp/gsc-env.sh`.
This works without root.

Without the script, install these system packages instead:

```bash
sudo apt-get install -y libx11-dev libxkbcommon-dev libwayland-dev libvulkan-dev libssl-dev pkg-config
```

### macOS

```bash
cargo build --release --package gscode
```

### Windows

```bash
cargo build --release --package gscode
```

## Screenshots

![GSCode About dialog](docs/gscode-shot.png)

## Roadmap

- Enhanced Go debugging support
- Additional Go-specific code actions
- Improved gopls integration
- Go module management tools

## License

GPL-3.0-or-later

This project is a fork of Zed (https://zed.dev). The base Zed editor is licensed under GPL-3.0 or later. GSCode maintains the GPL-3.0-or-later license and adds this fork notice.

## Based on

Zed (https://zed.dev) under GPL-3.0.