# Claude Code Launcher

A local launcher for opening Anthropic Claude Code directly from the current project folder.

## Platform Support

| Platform | Architecture | Status | Entry |
| --- | --- | --- | --- |
| macOS | Intel + Apple Silicon | Supported | `mac/Claude Code Now.app`, Finder toolbar, Dock |
| Windows | x64 | Supported | File Explorer context menu |

The macOS version uses shell scripts, AppleScript, and a `.app` bundle, so it is not tied to a specific CPU architecture. The Windows version targets x64 only.

## What It Does

- macOS: opens `claude` from the current Finder folder when available
- Windows: opens `claude` from a right-clicked folder, folder background, or drive
- Falls back to a default working directory when needed
- Shows a helpful error when Claude Code is not installed

## Scope

This project is only a local launcher. It does not bundle Claude Code, call Anthropic APIs, manage tokens, or change Claude Code security behavior.

## Requirements

Install Claude Code first:

```sh
curl -fsSL https://claude.ai/install.sh | bash
```

You can also use npm:

```sh
npm install -g @anthropic-ai/claude-code
```

On Windows PowerShell:

```powershell
irm https://claude.ai/install.ps1 | iex
```

## macOS

```sh
./mac/install.sh
```

The root `./install.sh` remains as a compatibility wrapper for the macOS installer.

## Windows

Run this from the `win` directory in PowerShell:

```powershell
powershell.exe -ExecutionPolicy Bypass -File .\install-context-menu.ps1
```

Then right-click a folder background, folder, or drive and choose "以此路径开启 Claude Code".

## Development

```sh
./tests/test-claude-detection.sh
./tests/test-path-quoting.sh
```
