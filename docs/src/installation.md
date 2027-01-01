# Installing GSCode

## Download GSCode

### Linux

GSCode v0.1.0 is available for Linux x86_64. Install it with the installation script:

```sh
curl -fsSL https://github.com/DevParsi/Golang-Studio-Code/releases/download/v0.1.0/install.sh | bash
```

Or download `gscode-0.1.0-linux-x86_64.tar.xz` from the [releases page](https://github.com/DevParsi/Golang-Studio-Code/releases). Run `./install.sh --uninstall` to uninstall it.

If the script is insufficient for your use case, see the [Linux-specific documentation](./linux.md).

### macOS and Windows

No pre-built packages yet. Build GSCode from source with `cargo build --release --package gscode`.

## System Requirements

### macOS

GSCode supports the follow macOS releases:

| Version       | Codename | Apple Status   | GSCode Status          |
| ------------- | -------- | -------------- | ------------------- |
| macOS 26.x    | Tahoe    | Supported      | Supported           |
| macOS 15.x    | Sequoia  | Supported      | Supported           |
| macOS 14.x    | Sonoma   | Supported      | Supported           |
| macOS 13.x    | Ventura  | Supported      | Supported           |
| macOS 12.x    | Monterey | EOL 2024-09-16 | Supported           |
| macOS 11.x    | Big Sur  | EOL 2023-09-26 | Partially Supported |
| macOS 10.15.x | Catalina | EOL 2022-09-12 | Partially Supported |

The macOS releases labelled "Partially Supported" (Big Sur and Catalina) do not support screen sharing via GSCode Collaboration. These features use the [LiveKit SDK](https://livekit.io) which relies upon [ScreenCaptureKit.framework](https://developer.apple.com/documentation/screencapturekit/) only available on macOS 12 (Monterey) and newer.

#### Mac Hardware

GSCode supports machines with Intel (x86_64) or Apple (aarch64) processors that meet the above macOS requirements:

- MacBook Pro (Early 2015 and newer)
- MacBook Air (Early 2015 and newer)
- MacBook (Early 2016 and newer)
- Mac Mini (Late 2014 and newer)
- Mac Pro (Late 2013 or newer)
- iMac (Late 2015 and newer)
- iMac Pro (all models)
- Mac Studio (all models)

### Linux

GSCode supports 64-bit Intel/AMD (x86_64) and 64-bit Arm (aarch64) processors.

GSCode requires a Vulkan 1.3 driver and the following desktop portals:

- `org.freedesktop.portal.FileChooser`
- `org.freedesktop.portal.OpenURI`
- `org.freedesktop.portal.Secret` or `org.freedesktop.Secrets`

### Windows

GSCode supports the following Windows releases:
| Version | GSCode Status |
| ------------------------- | ------------------- |
| Windows 11, version 22H2 and later | Supported |
| Windows 10, version 1903 and later | Supported |

A 64-bit operating system is required to run GSCode.

#### Windows Hardware

GSCode supports machines with x64 (Intel, AMD) or Arm64 (Qualcomm) processors that meet the following requirements:

- Graphics: A GPU that supports DirectX 11 (most PCs from 2012+).
- Driver: Current NVIDIA/AMD/Intel/Qualcomm driver (not the Microsoft Basic Display Adapter).

### FreeBSD

Not yet available as an official download. Can be built [from source](./development/freebsd.md).

### Web

Not supported at this time. See our [Platform Support issue](https://github.com/zed-industries/zed/issues/5391).
