#!/usr/bin/env bash
# Pulls every image the old WordPress site uses into ./images/ (flat names).
# Run from the repo root while the old site is still up: bash download-images.sh
set -e
cd "$(dirname "$0")"
mkdir -p images
BASE="https://www.electrificationcollaboration.com/wp-content/uploads"
while read -r p; do
  [ -z "$p" ] && continue
  f="images/$(basename "$p")"
  echo "-> $f"
  curl -fsSL "$BASE/$p" -o "$f"
done < images.txt
echo "Done: $(ls images | wc -l) files"
