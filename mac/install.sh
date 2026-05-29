#!/usr/bin/env bash
set -euo pipefail

MAC_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
APP_SOURCE="$MAC_DIR/Claude Code Now.app"
APP_TARGET="$HOME/Applications/Claude Code Now.app"

"$MAC_DIR/tools/sync-app-resources.sh"

mkdir -p "$HOME/Applications"
rm -rf "$APP_TARGET"
cp -R "$APP_SOURCE" "$APP_TARGET"

echo "Installed to: $APP_TARGET"
echo "You can drag it to Dock or Finder toolbar."
