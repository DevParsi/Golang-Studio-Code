#!/usr/bin/env bash
# Copyright © Argneshin · Just DevParsi & Coffee
#
# Reproducible Linux release build for GSCode.
# Usage (from the repository root):
#   bash scripts/build-release-linux.sh
set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")/.."

# Release settings. codegen-units=16 keeps memory use low enough for small VMs.
# Cargo.toml [profile.release] uses codegen-units=1, which can be OOM-killed
# when gpui is built in constrained environments (see the note in Cargo.toml).
export CARGO_PROFILE_RELEASE_OPT_LEVEL=z
export CARGO_PROFILE_RELEASE_LTO=thin
export CARGO_PROFILE_RELEASE_STRIP=true
export CARGO_PROFILE_RELEASE_CODEGEN_UNITS=16
export CARGO_BUILD_JOBS="${CARGO_BUILD_JOBS:-2}"

TARGET_DIR="${CARGO_TARGET_DIR:-target}"
BINARY="${TARGET_DIR}/release/gscode"

VERSION=$(grep '^gscode-version:' GSC_VERSION.txt | sed 's/^gscode-version:[[:space:]]*v//')
if [ -z "${VERSION}" ]; then
    echo "Error: could not read gscode-version from GSC_VERSION.txt" >&2
    exit 1
fi

echo "==> Building gscode ${VERSION} (release)"
cargo build --release --package gscode

if [ ! -f "${BINARY}" ]; then
    echo "Error: ${BINARY} was not produced" >&2
    exit 1
fi

echo "==> Stripping ${BINARY}"
strip --strip-all "${BINARY}"

echo "==> Verifying version string in binary"
if command -v strings >/dev/null 2>&1; then
    COUNT=$(strings -a "${BINARY}" | grep -Fc "v${VERSION}" || true)
else
    COUNT=$(grep -aFc "v${VERSION}" "${BINARY}" || true)
fi
if [ "${COUNT}" -le 0 ]; then
    echo "Error: version string v${VERSION} was not found in ${BINARY}" >&2
    exit 1
fi
echo "Found v${VERSION} ${COUNT} time(s) in the binary."

echo "==> Packaging tarballs"
cd "${TARGET_DIR}/release"
XZ_TARBALL="gscode-${VERSION}-linux-x86_64.tar.xz"
GZ_TARBALL="gscode-${VERSION}-linux-x86_64.tar.gz"
tar -cJf "${XZ_TARBALL}" gscode
tar -czf "${GZ_TARBALL}" gscode

echo "==> Summary"
ls -lh gscode "${XZ_TARBALL}" "${GZ_TARBALL}"
sha256sum gscode "${XZ_TARBALL}" "${GZ_TARBALL}"
