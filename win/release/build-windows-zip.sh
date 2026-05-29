#!/usr/bin/env bash
set -euo pipefail

WIN_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
ROOT_DIR="$(cd "$WIN_DIR/.." && pwd)"
OUT_DIR="$ROOT_DIR/dist"
VERSION="${VERSION:-0.1.0}"
ZIP_NAME="claude-code-now-windows-x64-$VERSION.zip"

mkdir -p "$OUT_DIR"
cd "$ROOT_DIR"
/usr/bin/zip -r "$OUT_DIR/$ZIP_NAME" win README.md README.zh.md docs

echo "$OUT_DIR/$ZIP_NAME"
