# Claude Code Now for macOS

macOS 版本通过 `Claude Code Now.app` 在当前 Finder 目录启动 Claude Code。支持 Intel 与 Apple Silicon。

## 使用前提

先安装 Claude Code，并确认 `claude` 可以在终端中执行：

```sh
curl -fsSL https://claude.ai/install.sh | bash
```

也可以使用 Homebrew 或 npm：

```sh
brew install --cask claude-code
```

```sh
npm install -g @anthropic-ai/claude-code
```

## 安装

在项目根目录执行：

```sh
./mac/install.sh
```

安装后应用会复制到：

```text
~/Applications/Claude Code Now.app
```

根目录的 `./install.sh` 也可以使用，它会转发到 `./mac/install.sh`。

## 操作方式

### 从 Finder 工具栏启动

1. 打开 Finder。
2. 找到 `~/Applications/Claude Code Now.app`。
3. 按住 `Command`，把 `Claude Code Now.app` 拖到 Finder 工具栏。
4. 进入任意项目文件夹，点击工具栏里的 Claude Code Now 图标。

启动后会打开 Terminal.app，自动进入当前 Finder 文件夹并执行 `claude`。

### 从 Dock 启动

把 `~/Applications/Claude Code Now.app` 拖到 Dock。点击后会优先使用当前 Finder 窗口目录；如果无法读取 Finder 目录，会回退到默认目录。

### 配置默认目录或 Claude Code 路径

可选配置文件：

```text
~/.claude-code-now/config
```

示例：

```sh
DEFAULT_WORK_DIR="$HOME/Projects"
CLAUDE_BIN="/opt/homebrew/bin/claude"
```

`CLAUDE_BIN` 适合 Claude Code 不在常规 PATH 时使用。

## 卸载

```sh
./mac/uninstall.sh
```

或：

```sh
./uninstall.sh
```

卸载只会删除：

```text
~/Applications/Claude Code Now.app
```

## 日志与排查

日志文件：

```text
~/Library/Logs/ClaudeCodeNow.log
```

常见问题：

- 工具栏图标没更新：从 Finder 工具栏移除旧图标后重新拖入。
- 提示找不到 Claude Code：先确认终端里 `claude` 可执行，或在 `~/.claude-code-now/config` 设置 `CLAUDE_BIN`。
- 无法读取 Finder 当前目录：检查 macOS 是否允许 Claude Code Now 控制 Finder / Terminal。
