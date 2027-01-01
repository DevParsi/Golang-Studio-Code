#!/usr/bin/env bash
# Copyright © Argneshin · Just DevParsi & Coffee
#
# Linux installer for Golang Studio Code (GSCode).
# On Windows, use the setup-gscode Windows installer instead
# (see docs/windows-install.md and windows/setup-gscode.iss).
set -euo pipefail

VERSION="0.1.0"
REPO="DevParsi/Golang-Studio-Code"
RELEASE_URL="https://github.com/${REPO}/releases/download/v${VERSION}"
TARBALL="gscode-${VERSION}-linux-x86_64.tar.xz"

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
NC='\033[0m'

# Check platform
if [ "$(uname -s)" != "Linux" ]; then
    echo -e "${RED}Error: This installer only supports Linux.${NC}"
    exit 1
fi

if [ "$(uname -m)" != "x86_64" ]; then
    echo -e "${RED}Error: This installer only supports x86_64. Detected: $(uname -m)${NC}"
    exit 1
fi

# Parse args
SYSTEM=false
UNINSTALL=false

for arg in "$@"; do
    case "$arg" in
        --system)
            SYSTEM=true
            ;;
        --uninstall)
            UNINSTALL=true
            ;;
        *)
            echo -e "${RED}Unknown option: $arg${NC}"
            exit 1
            ;;
    esac
done

# Set paths
if [ "$SYSTEM" = true ]; then
    INSTALL_DIR="/opt/gscode"
    BIN_DIR="/usr/local/bin"
    SHARE_DIR="/usr/local/share"
    SUDO="sudo"
else
    INSTALL_DIR="$HOME/.local/gscode"
    BIN_DIR="$HOME/.local/bin"
    SHARE_DIR="$HOME/.local/share"
    SUDO=""
fi

# Uninstall
if [ "$UNINSTALL" = true ]; then
    echo "Uninstalling GSCode..."
    $SUDO rm -rf "$INSTALL_DIR"
    $SUDO rm -f "$BIN_DIR/gscode"
    $SUDO rm -f "$SHARE_DIR/applications/gscode.desktop"
    $SUDO rm -f "$SHARE_DIR/icons/hicolor/scalable/apps/gscode.svg"
    for size in 16 24 32 48 64 128 256 512; do
        $SUDO rm -f "$SHARE_DIR/icons/hicolor/${size}x${size}/apps/gscode.png"
    done
    echo "GSCode uninstalled."
    exit 0
fi

# Install
echo "Installing Golang Studio Code (GSCode) v${VERSION}..."

# Create directories
$SUDO mkdir -p "$INSTALL_DIR" "$BIN_DIR" "$SHARE_DIR/applications" "$SHARE_DIR/icons/hicolor/scalable/apps"
for size in 16 24 32 48 64 128 256 512; do
    $SUDO mkdir -p "$SHARE_DIR/icons/hicolor/${size}x${size}/apps"
done

# Download tarball
TMP_DIR=$(mktemp -d)
cd "$TMP_DIR"

echo "Downloading ${TARBALL}..."
curl -fsSL "${RELEASE_URL}/${TARBALL}" -o "${TARBALL}"

# Extract
echo "Extracting..."
tar -xf "${TARBALL}" -C "$INSTALL_DIR"
if [ ! -f "$INSTALL_DIR/gscode" ]; then
    # Nested layout (a top-level directory): retry and strip that directory.
    tar -xf "${TARBALL}" -C "$INSTALL_DIR" --strip-components=1
fi
if [ ! -f "$INSTALL_DIR/gscode" ]; then
    echo -e "${RED}Error: gscode was not found after extracting ${TARBALL}.${NC}"
    exit 1
fi

# Create symlink
$SUDO ln -sf "$INSTALL_DIR/gscode" "$BIN_DIR/gscode"

# Install desktop entry
cat > /tmp/gscode.desktop << 'DESKTOP'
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
DESKTOP
$SUDO cp /tmp/gscode.desktop "$SHARE_DIR/applications/gscode.desktop"
rm -f /tmp/gscode.desktop

# Install icons (if present in tarball)
for size in 16 24 32 48 64 128 256 512; do
    icon_src="$INSTALL_DIR/icons/gscode-${size}.png"
    if [ -f "$icon_src" ]; then
        $SUDO cp "$icon_src" "$SHARE_DIR/icons/hicolor/${size}x${size}/apps/gscode.png"
    fi
done
if [ -f "$INSTALL_DIR/gscode.svg" ]; then
    $SUDO cp "$INSTALL_DIR/gscode.svg" "$SHARE_DIR/icons/hicolor/scalable/apps/gscode.svg"
elif [ -f "$INSTALL_DIR/icon.svg" ]; then
    $SUDO cp "$INSTALL_DIR/icon.svg" "$SHARE_DIR/icons/hicolor/scalable/apps/gscode.svg"
fi

# Cleanup
cd /
rm -rf "$TMP_DIR"

echo ""
echo "Golang Studio Code (GSCode) installed."
echo "Website: https://argneshin.ir"
echo "Copyright © Argneshin · Just DevParsi & Coffee"
echo ""
echo "Run 'gscode' to start."
