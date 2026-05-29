# Claude Code 启动器

一个本地启动器，用来从当前项目目录一键启动 Anthropic Claude Code。

## 平台支持

| 平台 | 架构 | 状态 | 入口 |
| --- | --- | --- | --- |
| macOS | Intel + Apple Silicon | 已支持 | `mac/Claude Code Now.app`、Finder 工具栏、Dock |
| Windows | x64 | 已支持 | 资源管理器右键菜单 |

macOS 版本由 shell、AppleScript 和 `.app` 包组成，不绑定 CPU 架构；只要本机 macOS 和 Claude Code 可用，Intel 与 Apple Silicon 都能运行。Windows 版本当前只面向 x64，不做 ARM64 兼容。

## 目标体验

- macOS：从 Dock 或 Finder 工具栏点击，在当前 Finder 文件夹启动 `claude`
- Windows：在文件夹空白处或文件夹本身右键，选择“以此路径开启 Claude Code”
- 未检测到 Claude Code 时：给出安装提示

## 不做什么

- 不内置 Claude Code
- 不管理 Anthropic 登录或 token
- 不调用 Anthropic API
- 不绕过 Claude Code 的权限与安全机制

## 使用前提

本机需要先安装 Claude Code：

```sh
curl -fsSL https://claude.ai/install.sh | bash
```

也可以使用 npm：

```sh
npm install -g @anthropic-ai/claude-code
```

Windows 可使用 PowerShell 安装：

```powershell
irm https://claude.ai/install.ps1 | iex
```

## macOS 使用

```sh
./mac/install.sh
```

安装后可以把 `~/Applications/Claude Code Now.app` 拖到 Dock 或 Finder 工具栏。根目录的 `./install.sh` 仍然保留，会转发到 macOS 安装脚本。

卸载：

```sh
./mac/uninstall.sh
```

## Windows 使用

在 PowerShell 中进入 `win` 目录后执行：

```powershell
powershell.exe -ExecutionPolicy Bypass -File .\install-context-menu.ps1
```

卸载右键菜单：

```powershell
powershell.exe -ExecutionPolicy Bypass -File .\uninstall-context-menu.ps1
```

更多说明见 `win/README.zh.md`。

## 开发

```sh
./tests/test-claude-detection.sh
./tests/test-path-quoting.sh
```

## 项目结构

```text
mac/                    macOS 版本
  Claude Code Now.app/        macOS 可点击应用入口
  scripts/              Finder、Claude Code 检测、Terminal 启动脚本
  tools/                app 资源同步脚本
  release/              macOS 打包脚本
win/                    Windows x64 版本
  claude-code-now.ps1         Windows 启动器
  install-context-menu.ps1
  uninstall-context-menu.ps1
  release/              Windows 打包脚本
docs/PRD.md             产品需求和架构说明
tests/                  基础 shell 测试
install.sh              macOS 兼容安装入口
uninstall.sh            macOS 兼容卸载入口
```
