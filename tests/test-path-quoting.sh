#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source "$ROOT_DIR/mac/scripts/terminal_adapters.sh"

sample="/Users/example/OneDrive-个人/Vibe Projects/Claude Code Cli启动器"
quoted="$(quote_for_shell "$sample")"

if [[ -z "$quoted" ]]; then
  echo "path quoting failed"
  exit 1
fi

echo "$quoted"
