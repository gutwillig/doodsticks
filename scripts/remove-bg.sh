#!/usr/bin/env bash
# Removes backgrounds from every photo in photos/originals/ using macOS's built-in subject cutout.
# Full-size cutouts go to photos/cutouts/ (for sending out); 720px web copies go to images/products/.
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p photos/cutouts images/products
shopt -s nullglob nocaseglob
for f in photos/originals/*.{jpg,jpeg,png,heic,cr2}; do
  name="$(basename "${f%.*}" | tr '[:upper:] ' '[:lower:]-')"
  swift scripts/cutout.swift "$f" "photos/cutouts/$name.png"
  sips -Z 720 "photos/cutouts/$name.png" --out "images/products/$name.png" >/dev/null
done
