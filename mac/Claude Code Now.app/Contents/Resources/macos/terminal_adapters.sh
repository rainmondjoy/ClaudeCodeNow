#!/usr/bin/env bash
set -euo pipefail

quote_for_shell() {
  local value="$1"
  local escaped
  escaped="$(printf '%s' "$value" | /usr/bin/sed "s/'/'\\\\''/g")"
  printf "'%s'" "$escaped"
}

open_terminal_with_claude() {
  local work_dir="$1"
  local claude_bin="$2"
  local quoted_dir
  local quoted_claude
  local command_file

  quoted_dir="$(quote_for_shell "$work_dir")"
  quoted_claude="$(quote_for_shell "$claude_bin")"
  command_file="$(/usr/bin/mktemp "${TMPDIR:-/tmp}/claude-code-now.XXXXXX.command")"

  {
    printf '#!/usr/bin/env zsh\n'
    printf 'rm -f "$0" 2>/dev/null || true\n'
    printf 'cd %s || exit 1\n' "$quoted_dir"
    printf 'exec %s\n' "$quoted_claude"
  } > "$command_file"

  /bin/chmod +x "$command_file"

  if ! /usr/bin/open -a Terminal "$command_file"; then
    /usr/bin/open "$command_file"
  fi
}
