#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

source "$SCRIPT_DIR/alerts.sh"
source "$SCRIPT_DIR/detect_claude.sh"
source "$SCRIPT_DIR/detect_finder_path.sh"
source "$SCRIPT_DIR/terminal_adapters.sh"

LOG_FILE="$HOME/Library/Logs/ClaudeCodeNow.log"
mkdir -p "$(dirname "$LOG_FILE")"
exec >> "$LOG_FILE" 2>&1

log() {
  printf '[%s] %s\n' "$(date '+%Y-%m-%d %H:%M:%S')" "$*"
}

handle_error() {
  local status=$?
  if [[ "$status" -ne 0 ]]; then
    log "launch failed with exit code $status"
    show_error "Claude Code Now" "启动失败。请查看日志：$LOG_FILE"
  fi
}

trap handle_error EXIT

CONFIG_FILE="$HOME/.claude-code-now/config"
if [[ -f "$CONFIG_FILE" ]]; then
  # shellcheck disable=SC1090
  source "$CONFIG_FILE"
fi

main() {
  local work_dir
  local claude_bin

  log "launch started"
  work_dir="$(resolve_work_dir)"
  log "work dir: $work_dir"

  if ! claude_bin="$(detect_claude_bin)"; then
    log "claude binary not found"
    show_error "Claude Code Now" "未检测到 Claude Code。请先安装：curl -fsSL https://claude.ai/install.sh | bash"
    exit 1
  fi
  log "claude binary: $claude_bin"

  open_terminal_with_claude "$work_dir" "$claude_bin"
  log "terminal open requested"
}

main "$@"
