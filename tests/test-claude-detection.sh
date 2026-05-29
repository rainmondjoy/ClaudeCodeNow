#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source "$ROOT_DIR/mac/scripts/detect_claude.sh"

if detected="$(detect_claude_bin)"; then
  echo "claude found: $detected"
else
  echo "claude not found"
fi
