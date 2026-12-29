#!/usr/bin/env bash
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
  -h, --help     Display this help and exit.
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
    VERSION=$(cat GSC_VERSION.txt | head -1)
else
    VERSION=$(cat crates/zed/Cargo.toml | grep '^version' | head -1 | cut -d'"' -f2)
fi

# Create the tarball name
tarball_name="gscode-${VERSION}-linux-x86_64.tar.gz"

# Create staging directory
staging="${target_dir}/gscode-staging"
rm -rf "${staging}"
mkdir -p "${staging}"

# Copy the binary
cp "${target_dir}/release/gscode" "${staging}/"

# Copy assets and resources
if [ -d "assets" ]; then
    cp -r assets "${staging}/"
fi

# Create desktop entry
cat > "${staging}/gscode.desktop" <<DESKTOP_EOF
[Desktop Entry]
Name=GSCode
Comment=Golang Studio Code - Go-focused IDE
Exec=${staging}/gscode
Terminal=false
Icon=${staging}/assets/app-icon.png
Type=Application
Categories=Development;IDE;
DESKTOP_EOF

# Create the tarball
cd "${target_dir}"
tar czf "${tarball_name}" -C "${staging}" .

echo "Built ${tarball_name}"