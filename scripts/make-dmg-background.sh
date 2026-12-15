#!/bin/bash
# Redraws Resources/DMGBackground.tiff (1x + 2x HiDPI) with the app's real leaf art.
#   scripts/make-dmg-background.sh [preview.png]
set -euo pipefail
cd "$(dirname "$0")/.."
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
swiftc -O -parse-as-library scripts/make-dmg-background.swift Sources/Rustle/LeafArt.swift -o "$TMP/render"
"$TMP/render" "$TMP" ${1:+"$1"}
tiffutil -cathidpicheck "$TMP/bg.tiff" "$TMP/bg@2x.tiff" -out Resources/DMGBackground.tiff
echo "Wrote Resources/DMGBackground.tiff"
