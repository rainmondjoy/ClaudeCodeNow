#!/usr/bin/env bash
set -euo pipefail

show_error() {
  local title="${1:-Claude Code Now}"
  local message="${2:-Unknown error}"

  /usr/bin/osascript - "$title" "$message" <<'APPLESCRIPT'
on run argv
  display dialog (item 2 of argv) buttons {"OK"} default button "OK" with title (item 1 of argv) with icon caution
end run
APPLESCRIPT
}
