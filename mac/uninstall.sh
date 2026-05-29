#!/usr/bin/env bash
set -euo pipefail

APP_TARGET="$HOME/Applications/Claude Code Now.app"

if [[ -d "$APP_TARGET" ]]; then
  rm -rf "$APP_TARGET"
  echo "Removed: $APP_TARGET"
else
  echo "Claude Code Now.app was not found in $HOME/Applications"
fi

