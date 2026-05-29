# Claude Code Now for Windows

Windows 版本通过资源管理器右键菜单在当前目录启动 Claude Code。当前只支持 Windows x64，不内置 Claude Code。

## 使用前提

先安装 Claude Code，并确认 `claude` 可以在 PowerShell 或 cmd 中执行：

```powershell
irm https://claude.ai/install.ps1 | iex
```

也可以使用 WinGet 或 npm：

```powershell
winget install Anthropic.ClaudeCode
```

```powershell
npm install -g @anthropic-ai/claude-code
```

如果 `claude` 不在 PATH 中，可以设置用户环境变量 `CLAUDE_BIN` 指向 `claude.cmd` 或 `claude.exe`。

## 安装右键菜单

在 PowerShell 中进入本目录：

```powershell
cd win
powershell.exe -ExecutionPolicy Bypass -File .\install-context-menu.ps1
```

安装脚本会把右键菜单写入当前用户注册表：

```text
HKCU\Software\Classes
```

不需要管理员权限。

注意：当前版本的右键菜单会指向本目录里的 `claude-code-now.ps1`。如果移动了项目文件夹，需要重新执行安装脚本。

## 操作方式

安装后可以在以下位置右键：

- 文件夹空白处
- 文件夹本身
- 磁盘盘符

点击：

```text
以此路径开启 Claude Code
```

启动后会优先打开 Windows Terminal；如果没有 `wt.exe`，会回退到 `cmd.exe`。终端会进入右键选择的目录并执行 `claude`。

## 手动启动

也可以直接调用启动器：

```powershell
powershell.exe -ExecutionPolicy Bypass -File .\claude-code-now.ps1 "C:\path\to\project"
```

不传路径时，会使用当前 PowerShell 所在目录。

## 卸载右键菜单

```powershell
powershell.exe -ExecutionPolicy Bypass -File .\uninstall-context-menu.ps1
```

卸载只会移除 Claude Code Now 的右键菜单注册表项，不会删除 Claude Code。

## 启动逻辑

- 优先使用右键传入的路径
- 如果右键目标是文件，则使用文件所在目录
- 优先打开 Windows Terminal；没有 `wt.exe` 时回退到 `cmd.exe`
- 优先检测 `CLAUDE_BIN`，然后检测 `claude.cmd` / `claude.exe` / `claude`

## 排查

- 右键菜单没出现：关闭并重新打开资源管理器窗口；仍无效时重新执行安装脚本。
- 点击后提示找不到 Claude Code：确认 `claude` 可在 PowerShell 中执行，或设置 `CLAUDE_BIN`。
- 移动了项目目录：重新运行 `install-context-menu.ps1`。
