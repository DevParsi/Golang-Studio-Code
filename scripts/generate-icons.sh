#!/usr/bin/env bash
# Copyright © Argneshin · Just DevParsi & Coffee
set -euo pipefail

# Generates every GSCode icon variant from assets/gscode/logo.png (preferred)
# or assets/gscode/logo.svg.
#
# Outputs:
#   assets/gscode/icons/gscode-{16,24,32,48,64,128,256,512,1024}.png
#   assets/gscode/icons/gscode.ico
#   assets/gscode/icons/gscode.icns
#   crates/zed/resources/app-icon*.png
#   crates/zed/resources/windows/app-icon*.ico
#   crates/auto_update_helper/app-icon.ico
#   docs/theme/favicon.png
#   docs/theme/logo.png
#
# Requires one of: ffmpeg (raster input), rsvg-convert, inkscape, imagemagick,
# or python3 with Pillow/cairosvg. ICO and ICNS files are written by python3
# with the standard library only.

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

if [ -f assets/gscode/logo.png ]; then
    SOURCE="assets/gscode/logo.png"
elif [ -f assets/gscode/logo.svg ]; then
    SOURCE="assets/gscode/logo.svg"
else
    echo "Error: no logo found. Put the logo at assets/gscode/logo.png or assets/gscode/logo.svg." >&2
    exit 1
fi

OUTPUT_DIR="assets/gscode/icons"
SIZES=(16 24 32 48 64 128 256 512 1024)

mkdir -p "$OUTPUT_DIR"

is_svg=false
case "$SOURCE" in
    *.svg) is_svg=true ;;
esac

render_icon() {
    local size="$1"
    local out="$OUTPUT_DIR/gscode-${size}.png"

    if [ "$is_svg" = true ]; then
        if command -v rsvg-convert &>/dev/null; then
            rsvg-convert -w "$size" -h "$size" "$SOURCE" -o "$out"
        elif command -v inkscape &>/dev/null; then
            inkscape "$SOURCE" -w "$size" -h "$size" -o "$out" 2>/dev/null
        elif command -v convert &>/dev/null; then
            convert -background none -resize "${size}x${size}" -gravity center -extent "${size}x${size}" "$SOURCE" "$out"
        elif python3 -c "import cairosvg" &>/dev/null; then
            python3 - "$SOURCE" "$out" "$size" <<'PY'
import sys
import cairosvg
cairosvg.svg2png(url=sys.argv[1], write_to=sys.argv[2], output_width=int(sys.argv[3]), output_height=int(sys.argv[3]))
PY
        else
            echo "Error: no SVG renderer found. Install rsvg-convert, inkscape, imagemagick, or python3-cairosvg." >&2
            exit 1
        fi
    else
        if command -v ffmpeg &>/dev/null; then
            ffmpeg -hide_banner -loglevel error -y -i "$SOURCE" \
                -vf "scale=${size}:${size}:force_original_aspect_ratio=decrease:flags=lanczos,pad=${size}:${size}:(ow-iw)/2:(oh-ih)/2:color=0x00000000,format=rgba" \
                -frames:v 1 -update 1 "$out"
        elif command -v convert &>/dev/null; then
            convert "$SOURCE" -background none -resize "${size}x${size}" -gravity center -extent "${size}x${size}" "$out"
        elif python3 -c "import PIL" &>/dev/null; then
            python3 - "$SOURCE" "$out" "$size" <<'PY'
import sys
from PIL import Image
src, dst, size = sys.argv[1], sys.argv[2], int(sys.argv[3])
image = Image.open(src).convert("RGBA")
image.thumbnail((size, size), Image.Resampling.LANCZOS)
canvas = Image.new("RGBA", (size, size), (0, 0, 0, 0))
canvas.paste(image, ((size - image.width) // 2, (size - image.height) // 2))
canvas.save(dst)
PY
        else
            echo "Error: no raster image tool found. Install ffmpeg, imagemagick, or python3-pillow." >&2
            exit 1
        fi
    fi
    echo "Generated: $out"
}

for size in "${SIZES[@]}"; do
    render_icon "$size"
done

# Build multi-size Windows ICO and macOS ICNS from the generated PNG files.
python3 - "$OUTPUT_DIR" <<'PY'
import os
import struct
import sys

out_dir = sys.argv[1]


def png(size):
    with open(os.path.join(out_dir, f"gscode-{size}.png"), "rb") as f:
        return f.read()


ico_sizes = [16, 24, 32, 48, 64, 128, 256]
offset = 6 + 16 * len(ico_sizes)
entries = []
for size in ico_sizes:
    data = png(size)
    dim = 0 if size >= 256 else size
    entries.append(struct.pack("<BBBBHHII", dim, dim, 0, 0, 1, 32, len(data), offset))
    offset += len(data)
with open(os.path.join(out_dir, "gscode.ico"), "wb") as f:
    f.write(struct.pack("<HHH", 0, 1, len(ico_sizes)))
    for entry in entries:
        f.write(entry)
    for size in ico_sizes:
        f.write(png(size))

icns_types = {
    16: b"icp4",
    32: b"icp5",
    64: b"icp6",
    128: b"ic07",
    256: b"ic08",
    512: b"ic09",
    1024: b"ic10",
}
chunks = []
for size in sorted(icns_types):
    data = png(size)
    chunks.append(icns_types[size] + struct.pack(">I", len(data) + 8) + data)
body = b"".join(chunks)
with open(os.path.join(out_dir, "gscode.icns"), "wb") as f:
    f.write(b"icns" + struct.pack(">I", len(body) + 8) + body)
PY
echo "Generated: $OUTPUT_DIR/gscode.ico"
echo "Generated: $OUTPUT_DIR/gscode.icns"

# Copy variants into every packaging location.
install -d crates/zed/resources/windows crates/auto_update_helper docs/theme

cp "$OUTPUT_DIR/gscode-512.png" crates/zed/resources/app-icon.png
cp "$OUTPUT_DIR/gscode-1024.png" crates/zed/resources/app-icon@2x.png
cp "$OUTPUT_DIR/gscode.ico" crates/zed/resources/windows/app-icon.ico
cp "$OUTPUT_DIR/gscode.ico" crates/auto_update_helper/app-icon.ico

for channel in dev nightly preview; do
    cp "$OUTPUT_DIR/gscode-512.png" "crates/zed/resources/app-icon-${channel}.png"
    cp "$OUTPUT_DIR/gscode-1024.png" "crates/zed/resources/app-icon-${channel}@2x.png"
    cp "$OUTPUT_DIR/gscode.ico" "crates/zed/resources/windows/app-icon-${channel}.ico"
done

cp "$OUTPUT_DIR/gscode-64.png" docs/theme/favicon.png
cp "$OUTPUT_DIR/gscode-256.png" docs/theme/logo.png

echo "Icon generation complete from: $SOURCE"
