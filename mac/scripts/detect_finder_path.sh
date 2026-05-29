#!/usr/bin/env bash
set -euo pipefail

detect_finder_path() {
  /usr/bin/osascript <<'APPLESCRIPT' 2>/dev/null || true
tell application "Finder"
  if (count of Finder windows) is greater than 0 then
    set targetPath to POSIX path of (target of front Finder window as alias)
    return targetPath
  end if
end tell
APPLESCRIPT
}

resolve_work_dir() {
  local finder_path
  finder_path="$(detect_finder_path)"

  if [[ -n "$finder_path" && -d "$finder_path" ]]; then
    printf '%s\n' "$finder_path"
    return 0
  fi

  if [[ -n "${DEFAULT_WORK_DIR:-}" && -d "${DEFAULT_WORK_DIR:-}" ]]; then
    printf '%s\n' "$DEFAULT_WORK_DIR"
    return 0
  fi

  printf '%s\n' "$HOME"
}

