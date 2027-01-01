# Golang Studio Code (GSCode)

Website: https://argneshin.ir

A native, fast IDE for Go development. Built by Argneshin.

## Branding

- **Product name:** Golang Studio Code
- **Short name:** GSCode
- **Built by team:** Argneshin
- **Website:** https://argneshin.ir
- **Telegram:** https://t.me/Argneshin
- **Contact email (About dialog only):** info@argneshin.ir

## Features (Initial Release)

- Version: v0.1.1
- Default Go configuration for gopls
- About dialog with Argneshin attribution
- Go run/test tasks
- Status bar showing Go version
- Go-specific settings enabled by default

## Building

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

## Installation

### Download for Windows

Download [setup-gscode-0.1.1.exe](https://github.com/DevParsi/Golang-Studio-Code/releases/download/v0.1.1/setup-gscode-0.1.1.exe) and run it. The installer adds Start Menu shortcuts, an optional desktop shortcut, an optional `gscode` PATH entry, and an optional `.go` file association. See [docs/windows-install.md](docs/windows-install.md) for details.

### Linux

One-line install (Linux x86_64):

```bash
curl -fsSL https://github.com/DevParsi/Golang-Studio-Code/releases/download/v0.1.1/install.sh | bash
```

Or download `gscode-0.1.1-linux-x86_64.tar.xz`, extract, and run `./gscode`.

Uninstall: `bash install.sh --uninstall`

## Screenshots

![GSCode About dialog](docs/gscode-shot.png)

## Roadmap

- Enhanced Go debugging support
- Additional Go-specific code actions
- Improved gopls integration
- Go module management tools

## License

GPL-3.0-or-later

The base editor is licensed under GPL-3.0 or later. GSCode maintains the GPL-3.0-or-later license and adds this fork notice.

## Based on

Based on Zed (https://zed.dev) under GPL-3.0.

---

Copyright © Argneshin · Just DevParsi & Coffee