# Claude Code Now for macOS

The macOS version opens Claude Code from the current Finder folder through `Claude Code Now.app`. It supports both Intel and Apple Silicon Macs.

## Requirements

Install Claude Code first and confirm `claude` works in Terminal:

```sh
curl -fsSL https://claude.ai/install.sh | bash
```

You can also use Homebrew or npm:

```sh
brew install --cask claude-code
```

```sh
npm install -g @anthropic-ai/claude-code
```

## Install

From the project root:

```sh
./mac/install.sh
```

The app is copied to:

```text
~/Applications/Claude Code Now.app
```

The root `./install.sh` remains available as a compatibility wrapper.

## Usage

### Finder Toolbar

1. Open Finder.
2. Locate `~/Applications/Claude Code Now.app`.
3. Hold `Command` and drag `Claude Code Now.app` into the Finder toolbar.
4. Open any project folder and click the Claude Code Now icon in the toolbar.

Claude Code Now opens Terminal.app, changes to the current Finder folder, and runs `claude`.

### Dock

Drag `~/Applications/Claude Code Now.app` to the Dock. When clicked, it uses the current Finder window folder when possible and otherwise falls back to the default directory.

### Optional Config

Config file:

```text
~/.claude-code-now/config
```

Example:

```sh
DEFAULT_WORK_DIR="$HOME/Projects"
CLAUDE_BIN="/opt/homebrew/bin/claude"
```

Use `CLAUDE_BIN` when Claude Code is not discoverable from the normal shell PATH.

## Uninstall

```sh
./mac/uninstall.sh
```

or:

```sh
./uninstall.sh
```

This removes:

```text
~/Applications/Claude Code Now.app
```

## Troubleshooting

Log file:

```text
~/Library/Logs/ClaudeCodeNow.log
```

- Toolbar icon did not update: remove the old toolbar item and drag the app in again.
- Claude Code not found: confirm `claude` works in Terminal, or set `CLAUDE_BIN` in `~/.claude-code-now/config`.
- Finder folder cannot be read: check macOS automation permission for Finder and Terminal.
