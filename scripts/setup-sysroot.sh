#!/usr/bin/env bash
# Copyright © Argneshin · Just DevParsi & Coffee
# Recreate the local sysroot used to build and run GSCode on Linux without root.
# It downloads the needed Ubuntu (noble) packages and extracts them into a
# directory (default: /tmp/sysroot), then writes /tmp/gsc-env.sh with the
# environment variables that point pkg-config, the linker, and the loader there.

set -euo pipefail

SYSROOT="${GSC_SYSROOT:-/tmp/sysroot}"
APT_DIR="${GSC_APT_DIR:-/tmp/apt}"
ENV_FILE="${GSC_ENV_FILE:-/tmp/gsc-env.sh}"

SOURCES_LIST="$APT_DIR/sources.list"
LISTS_DIR="$APT_DIR/lists"
CACHE_DIR="$APT_DIR/cache"
ARCHIVES_DIR="$CACHE_DIR/archives"
STATUS_FILE="$APT_DIR/status"

PACKAGES=(
    # Build dependencies
    pkg-config
    libx11-dev
    libx11-xcb-dev
    libxkbcommon-dev
    libxkbcommon-x11-dev
    libwayland-dev
    libvulkan-dev
    libssl-dev
    libasound2-dev
    libfontconfig-dev
    libfreetype-dev
    libxrandr-dev
    libxcursor-dev
    libxi-dev
    libegl-dev
    libgl1-mesa-dev
    libzstd-dev
    libxcb-shape0-dev
    libxcb-xfixes0-dev
    libxcb-render0-dev
    libxcb-shm0-dev
    libxcb-randr0-dev
    libxcb-dri3-dev
    libxcb-present-dev
    libxcb-sync-dev
    libxcb-xkb-dev
    cmake
    ninja-build
    clang
    libclang-dev
    # Runtime libraries
    libx11-6
    libx11-xcb1
    libxkbcommon0
    libxkbcommon-x11-0
    libwayland-client0
    libwayland-cursor0
    libwayland-egl1
    libvulkan1
    libssl3t64
    libasound2t64
    libfontconfig1
    libfreetype6
    libxcursor1
    libxi6
    libxrandr2
    libxext6
    libxcb-xkb1
    libxcb-shape0
    libxcb-xfixes0
    libxcb-render0
    libxcb-shm0
    libxcb-randr0
    libxcb-dri3-0
    libxcb-present0
    libxcb-sync1
    libxshmfence1
    libgl1
    libegl1
    # Software Vulkan driver (lavapipe)
    mesa-vulkan-drivers
    # Virtual display and input tools for headless checks
    xvfb
    xserver-common
    x11-xkb-utils
    xkb-data
    xauth
    xdotool
    libxdo3
    libfontenc1
    libpng16-16t64
    libxtst6
    libxinerama1
    libxkbfile1
    strace
)

mkdir -p "$LISTS_DIR/partial" "$ARCHIVES_DIR/partial" "$SYSROOT"
: > "$STATUS_FILE"

cat > "$SOURCES_LIST" <<'EOF'
deb https://archive.ubuntu.com/ubuntu noble main universe
deb https://archive.ubuntu.com/ubuntu noble-updates main universe
deb https://security.ubuntu.com/ubuntu noble-security main universe
EOF

APT_OPTS=(
    -o "Dir::Etc::sourcelist=$SOURCES_LIST"
    -o "Dir::Etc::sourceparts=/dev/null"
    -o "Dir::State::lists=$LISTS_DIR"
    -o "Dir::State::status=$STATUS_FILE"
    -o "Dir::Cache=$CACHE_DIR"
    -o "Dir::Cache::archives=$ARCHIVES_DIR"
    -o "APT::Get::Download-Only=true"
    -o "APT::Install-Recommends=false"
    -o "APT::Install-Suggests=false"
)

echo "Updating package lists in $LISTS_DIR"
apt-get "${APT_OPTS[@]}" update

echo "Downloading packages into $ARCHIVES_DIR"
apt-get "${APT_OPTS[@]}" install -y "${PACKAGES[@]}"

echo "Extracting packages into $SYSROOT"
shopt -s nullglob
for deb in "$ARCHIVES_DIR"/*.deb; do
    dpkg-deb -x "$deb" "$SYSROOT"
done
shopt -u nullglob

cat > "$ENV_FILE" <<EOF
export PATH="$SYSROOT/usr/bin:\$HOME/.cargo/bin:\$PATH"
export PKG_CONFIG_SYSROOT_DIR="$SYSROOT"
export PKG_CONFIG_LIBDIR="$SYSROOT/usr/lib/x86_64-linux-gnu/pkgconfig:$SYSROOT/usr/lib/pkgconfig:$SYSROOT/usr/share/pkgconfig"
export LIBRARY_PATH="$SYSROOT/usr/lib/x86_64-linux-gnu"
export LD_LIBRARY_PATH="$SYSROOT/usr/lib/x86_64-linux-gnu:$SYSROOT/usr/lib/llvm-18/lib"
export LIBCLANG_PATH="$SYSROOT/usr/lib/llvm-18/lib"
export XKB_CONFIG_ROOT="$SYSROOT/usr/share/X11/xkb"
export VK_ICD_FILENAMES="$SYSROOT/usr/share/vulkan/icd.d/lvp_icd.json"
export VK_DRIVER_FILES="$SYSROOT/usr/share/vulkan/icd.d/lvp_icd.json"
EOF

echo "Done. Run: source $ENV_FILE"
