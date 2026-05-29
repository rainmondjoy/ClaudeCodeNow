#!/usr/bin/env bash
set -euo pipefail

MAC_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
ROOT_DIR="$(cd "$MAC_DIR/.." && pwd)"
OUT_DIR="$ROOT_DIR/dist"
VERSION="${VERSION:-0.1.0}"
ZIP_NAME="claude-code-now-macos-$VERSION.zip"

mkdir -p "$OUT_DIR"
"$MAC_DIR/tools/sync-app-resources.sh"
cd "$ROOT_DIR"
/usr/bin/zip -r "$OUT_DIR/$ZIP_NAME" mac README.md README.zh.md docs

echo "$OUT_DIR/$ZIP_NAME"
