# Claude Code 启动器 PRD

## 1. 产品定位

Claude Code 启动器是一个本地效率工具，让用户可以从当前项目目录一键启动 `claude`。

核心价值不是替代 Claude Code，而是减少启动前的重复动作：打开终端、进入目录、输入命令。

## 2. 平台范围

| 平台 | 架构 | 状态 | 入口 |
| --- | --- | --- | --- |
| macOS | Intel + Apple Silicon | V0.1 已支持 | `.app`、Finder 工具栏、Dock |
| Windows | x64 | V0.2 已支持 | 资源管理器右键菜单 |

macOS 版本使用 shell、AppleScript 和 `.app` 包装，不包含原生二进制，因此不区分 Intel 与 Apple Silicon。Windows 版本只支持 x64，右键菜单写入 HKCU，不需要管理员权限。

## 3. 目标用户

- 已经安装 Claude Code 的开发者
- 高频在多个项目目录之间切换的用户
- 希望从 Finder、Dock 或 Windows 资源管理器快速启动 AI 编程助手的用户
- 团队内部想降低 Claude Code 使用门槛的人

## 4. 用户问题

当前路径：

```text
打开终端 -> cd 到项目目录 -> 输入 claude -> 启动
```

目标路径：

```text
macOS: Finder 当前目录点击图标 -> 自动打开 Terminal -> 自动执行 claude
Windows: 资源管理器右键当前目录 -> 自动打开终端 -> 自动执行 claude
```

## 5. 产品边界

### 要做

- 本地启动器
- macOS `.app` 包装
- macOS Finder 当前目录识别
- Windows 资源管理器右键菜单
- Claude Code 路径检测
- 终端启动
- 错误提示
- 安装、卸载、打包文档

### 不做

- 不内置 Claude Code
- 不代替 Claude Code 登录
- 不管理 Anthropic token
- 不调用 Anthropic API
- 不自动开启危险权限参数
- 不做复杂 GUI

## 6. macOS 核心流程

```mermaid
flowchart TD
    A["用户点击 Claude Code Now.app"] --> B["启动入口"]
    B --> C["读取 Finder 当前目录"]
    C --> D{"是否读取成功"}
    D -->|是| E["使用 Finder 目录"]
    D -->|否| F["使用默认目录"]
    E --> G["检测 claude 命令"]
    F --> G
    G --> H{"是否找到 claude"}
    H -->|否| I["显示安装提示"]
    H -->|是| J["打开 Terminal.app"]
    J --> K["cd 到目标目录"]
    K --> L["执行 claude"]
```

## 7. Windows 核心流程

```mermaid
flowchart TD
    A["用户右键文件夹或空白处"] --> B["点击 以此路径开启 Claude Code"]
    B --> C["PowerShell 启动器接收路径"]
    C --> D{"路径是否为目录"}
    D -->|是| E["使用该目录"]
    D -->|否| F["使用文件所在目录或当前目录"]
    E --> G["检测 claude.cmd / claude.exe / claude"]
    F --> G
    G --> H{"是否找到 claude"}
    H -->|否| I["显示安装提示"]
    H -->|是| J["优先打开 Windows Terminal"]
    J --> K["回退 cmd.exe"]
    K --> L["在目标目录执行 claude"]
```

## 8. 模块架构

```text
mac/
  Claude Code Now.app
    -> Contents/MacOS/ClaudeCodeNowLauncher
    -> Contents/Resources/macos/*.sh
  scripts/
    -> launcher.sh
    -> detect_finder_path.sh
    -> detect_claude.sh
    -> terminal_adapters.sh
    -> alerts.sh
  tools/
    -> sync-app-resources.sh

win/
  -> claude-code-now.ps1
  -> install-context-menu.ps1
  -> uninstall-context-menu.ps1
  -> release/build-windows-zip.sh
```

## 9. Claude Code 检测策略

### macOS

1. 用户配置的 `CLAUDE_BIN`
2. login shell 中的 `command -v claude`
3. Homebrew 常见路径
4. npm 常见路径

### Windows

1. 用户配置的 `CLAUDE_BIN`
2. `Get-Command claude.cmd, claude.exe, claude`
3. `%APPDATA%\npm`
4. `%LOCALAPPDATA%`、`%ProgramFiles%` 中的常见 Node.js 路径

## 10. 功能需求

| ID | 功能 | 优先级 | 说明 |
| --- | --- | --- | --- |
| F001 | macOS App 启动 | P0 | 支持双击、Dock、Finder 工具栏 |
| F002 | Finder 当前目录启动 | P0 | macOS 核心体验 |
| F003 | 默认目录回退 | P0 | Finder 不可用时仍可启动 |
| F004 | Claude Code 自动检测 | P0 | 找不到时显示安装引导 |
| F005 | macOS Terminal.app 启动 | P0 | macOS MVP 终端适配 |
| F006 | 中文和空格路径支持 | P0 | 避免路径转义失败 |
| F007 | macOS 安装和卸载脚本 | P1 | 方便分发 |
| F008 | Windows 右键菜单 | P1 | 文件夹背景、文件夹、盘符入口 |
| F009 | Windows Terminal 优先启动 | P1 | 没有 `wt.exe` 时回退 `cmd.exe` |
| F010 | iTerm2 / Warp 支持 | P2 | 后续兼容 |

## 11. 风险

| 风险 | 影响 | 应对 |
| --- | --- | --- |
| Finder 路径读取失败 | 用户无法在当前目录启动 | 多级 fallback |
| Claude Code 安装路径复杂 | 找不到命令 | login shell / PATH + 常见路径 + 手动配置 |
| macOS 自动化权限 | Terminal 或 Finder 控制失败 | 错误提示和 README 说明 |
| Windows 执行策略 | PowerShell 脚本不能启动 | 安装命令显式使用 `ExecutionPolicy Bypass` |
| 路径含中文或空格 | 启动失败 | 所有路径统一转义 |

## 12. 版本计划

### V0.1

- macOS `.app`
- Finder 当前目录启动
- Terminal.app 启动
- Claude Code 检测
- 基础错误提示

### V0.2

- `mac/` 与 `win/` 平台目录拆分
- Windows x64 右键菜单
- Windows Terminal / cmd.exe 启动
- README 中文/英文更新

### V1.0

- release zip
- 更多终端适配
- GitHub 发布文档
