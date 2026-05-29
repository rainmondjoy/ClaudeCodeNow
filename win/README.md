# Claude Code Now for Windows

The Windows version opens Claude Code from File Explorer's context menu. It supports Windows x64 only and does not bundle Claude Code.

## Requirements

Install Claude Code first and confirm `claude` works in PowerShell or cmd:

```powershell
irm https://claude.ai/install.ps1 | iex
```

You can also use WinGet or npm:

```powershell
winget install Anthropic.ClaudeCode
```

```powershell
npm install -g @anthropic-ai/claude-code
```

If `claude` is not on PATH, set the user environment variable `CLAUDE_BIN` to the full path of `claude.cmd` or `claude.exe`.

## Install Context Menu

From this directory in PowerShell:

```powershell
cd win
powershell.exe -ExecutionPolicy Bypass -File .\install-context-menu.ps1
```

The installer writes per-user registry keys under:

```text
HKCU\Software\Classes
```

Administrator permission is not required.

The current version points the context menu at `claude-code-now.ps1` in this directory. If you move the project folder, run the installer again.

## Usage

After installation, right-click:

- a folder background
- a folder
- a drive

Then choose:

```text
以此路径开启 Claude Code
```

Claude Code Now opens Windows Terminal first when `wt.exe` is available. Otherwise it falls back to `cmd.exe`. The terminal starts in the selected directory and runs `claude`.

## Manual Launch

You can also run the launcher directly:

```powershell
powershell.exe -ExecutionPolicy Bypass -File .\claude-code-now.ps1 "C:\path\to\project"
```

When no path is provided, the current PowerShell directory is used.

## Uninstall Context Menu

```powershell
powershell.exe -ExecutionPolicy Bypass -File .\uninstall-context-menu.ps1
```

This only removes Claude Code Now context menu entries. It does not uninstall Claude Code.

## Troubleshooting

- Context menu does not appear: close and reopen File Explorer, then rerun the installer if needed.
- Claude Code is not found: confirm `claude` works in PowerShell, or set `CLAUDE_BIN`.
- Project folder was moved: rerun `install-context-menu.ps1`.
