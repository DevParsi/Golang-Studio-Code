#!/usr/bin/env bash
# Copyright © Argneshin · Just DevParsi & Coffee
set -euxo pipefail

# GSCode bundle script - builds a release .tar.gz for Linux.
# Forked from Zed's bundle-linux script with GSCode branding.

source script/lib/blob-store.sh

# Function for displaying help info
help_info() {
  echo "
Usage: ${0##*/} [options]
Build a release .tar.gz for Linux.

Options:
  -h, --help     Display this help and exit
  --flatpak      Set ZED_BUNDLE_TYPE=flatpak so that this can be included in system info
"
}

# Parse all arguments manually
while [[ $# -gt 0 ]]; do
    case $1 in
        -h|--help)
            help_info
            exit 0
            ;;
        --flatpak)
            export ZED_BUNDLE_TYPE=flatpak
            shift
            ;;
        --)
            shift
            break
            ;;
        -*)
            echo "Unknown option: $1" >&2
            help_info
            exit 1
            ;;
        *)
            echo "Error: Unexpected argument: $1" >&2
            help_info
            exit 1
            ;;
    esac
done

export ZED_BUNDLE=true

# Override package name for GSCode
export CARGO_PKG_NAME=gscode

channel=$(<crates/zed/RELEASE_CHANNEL)
target_dir="${CARGO_TARGET_DIR:-target}"

# Build the GSCode binary
cargo build --release --package gscode

# Get the version from GSC_VERSION.txt
if [ -f "GSC_VERSION.txt" ]; then
    VERSION=$(grep '^gscode-version:' GSC_VERSION.txt | sed 's/^gscode-version:[[:space:]]*v//')
else
    VERSION=$(cat crates/gscode_meta/Cargo.toml | grep '^version' | head -1 | cut -d'"' -f2)
fi

# Create the tarball name
tarball_name="gscode-${VERSION}-linux-x86_64.tar.gz"

# Create staging directory
staging="${target_dir}/gscode-staging"
rm -rf "${staging}"
mkdir -p "${staging}/icons"

# Copy the binary
cp "${target_dir}/release/gscode" "${staging}/"

# Strip debug info from the bundled binary so the tarball stays small
if command -v strip >/dev/null 2>&1; then
    strip --strip-all "${staging}/gscode"
fi

# Copy generated icons (run scripts/generate-icons.sh first if they are missing)
if [ ! -f assets/gscode/icons/gscode-512.png ]; then
    echo "Error: icon variants are missing. Run scripts/generate-icons.sh first." >&2
    exit 1
fi
cp assets/gscode/icons/gscode-16.png \
   assets/gscode/icons/gscode-24.png \
   assets/gscode/icons/gscode-32.png \
   assets/gscode/icons/gscode-48.png \
   assets/gscode/icons/gscode-64.png \
   assets/gscode/icons/gscode-128.png \
   assets/gscode/icons/gscode-256.png \
   assets/gscode/icons/gscode-512.png \
   "${staging}/icons/"
if [ -f assets/gscode/logo.svg ]; then
    cp assets/gscode/logo.svg "${staging}/gscode.svg"
fi

# Create desktop entry
cat > "${staging}/gscode.desktop" <<DESKTOP_EOF
[Desktop Entry]
Type=Application
Name=Golang Studio Code
Name[en]=Golang Studio Code
Comment=Native IDE for Go
Exec=gscode %F
Icon=gscode
Terminal=false
Categories=Development;IDE;
StartupWMClass=GSCode
DESKTOP_EOF

# Create the tarball
cd "${target_dir}"
tar czf "${tarball_name}" -C "${staging}" .

echo "Built ${tarball_name}"
