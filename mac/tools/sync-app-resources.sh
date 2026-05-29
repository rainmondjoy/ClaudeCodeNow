#!/usr/bin/env bash
set -euo pipefail

MAC_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
APP_RESOURCES="$MAC_DIR/Claude Code Now.app/Contents/Resources"
BUNDLED_MACOS="$APP_RESOURCES/macos"

rm -rf "$BUNDLED_MACOS"
mkdir -p "$BUNDLED_MACOS"
cp "$MAC_DIR"/scripts/*.sh "$BUNDLED_MACOS"/
chmod +x "$BUNDLED_MACOS"/*.sh

echo "Synced app resources: $BUNDLED_MACOS"
