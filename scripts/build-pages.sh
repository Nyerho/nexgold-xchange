#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
OUTPUT_DIR="$ROOT_DIR/dist"

rm -rf "$OUTPUT_DIR"
mkdir -p "$OUTPUT_DIR"

cp \
  "$ROOT_DIR/index.html" \
  "$ROOT_DIR/auth.html" \
  "$ROOT_DIR/admin.html" \
  "$ROOT_DIR/dashboard.html" \
  "$ROOT_DIR/style.css" \
  "$ROOT_DIR/app.js" \
  "$ROOT_DIR/admin.js" \
  "$ROOT_DIR/admin-extra.js" \
  "$ROOT_DIR/auth.js" \
  "$ROOT_DIR/dashboard.js" \
  "$ROOT_DIR/firebase-init.js" \
  "$ROOT_DIR/firebase-sync.js" \
  "$ROOT_DIR/home.js" \
  "$ROOT_DIR/investments.js" \
  "$OUTPUT_DIR/"

cp -R "$ROOT_DIR/assest" "$OUTPUT_DIR/assest"
cp "$ROOT_DIR/_headers" "$ROOT_DIR/_redirects" "$OUTPUT_DIR/"

echo "Cloudflare Pages assets staged in $OUTPUT_DIR"
