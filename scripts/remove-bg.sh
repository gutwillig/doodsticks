#!/usr/bin/env bash
# Removes backgrounds from every photo in photos/originals/ and writes transparent PNGs to images/products/.
set -euo pipefail
cd "$(dirname "$0")/.."
command -v rembg >/dev/null || { echo "rembg not found. Install it with: pipx install \"rembg[cli]\""; exit 1; }
mkdir -p images/products
shopt -s nullglob nocaseglob
for f in photos/originals/*.{jpg,jpeg,png,heic,webp}; do
  name="$(basename "${f%.*}" | tr '[:upper:] ' '[:lower:]-')"
  out="images/products/$name.png"
  echo "→ $out"
  rembg i -m birefnet-general "$f" "$out"
done
