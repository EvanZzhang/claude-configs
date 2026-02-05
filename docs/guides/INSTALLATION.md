# Installation Guide | 安装指南

This guide covers how to install the Claude Code configuration files to your system.

本指南介绍如何将 Claude Code 配置文件安装到您的系统中。

---

## Table of Contents | 目录

- [Prerequisites | 前置条件](#prerequisites--前置条件)
- [Quick Install | 快速安装](#quick-install--快速安装)
- [Manual Installation | 手动安装](#manual-installation--手动安装)
- [Verifying Installation | 验证安装](#verifying-installation--验证安装)
- [Updating | 更新配置](#updating--更新配置)
- [Uninstalling | 卸载](#uninstalling--卸载)
- [Troubleshooting | 故障排除](#troubleshooting--故障排除)

---

## Prerequisites | 前置条件

### Required | 必需

- **Node.js 18+** - Required to run Claude Code CLI
  - Download: https://nodejs.org/
  - 下载地址：https://nodejs.org/

- **Claude Code CLI** - The command-line interface for Claude
  - Install via npm: `npm install -g @anthropic-ai/claude-code`
  - 通过 npm 安装：`npm install -g @anthropic-ai/claude-code`

### Optional | 可选

- **Git** - For cloning the repository and receiving updates
  - 用于克隆仓库和接收更新

- **Bash 4.0+** (Unix/macOS) or **PowerShell 5.1+** (Windows) - For running installation scripts
  - macOS users: The default Bash is 3.x. Install Bash 4+ via Homebrew: `brew install bash`
  - macOS 用户：默认 Bash 版本是 3.x，请通过 Homebrew 安装：`brew install bash`

---

## Quick Install | 快速安装

### Unix/macOS/Linux

```bash
# Clone the repository
git clone https://github.com/your-org/claude-configs.git
cd claude-configs

# Run the installation script
./scripts/install.sh
```

**One-liner (if you have curl and trust the source):**

```bash
git clone https://github.com/your-org/claude-configs.git && cd claude-configs && ./scripts/install.sh
```

### Windows (PowerShell)

```powershell
# Clone the repository
git clone https://github.com/your-org/claude-configs.git
cd claude-configs

# Run the installation script
.\scripts\install.ps1
```

### Development Mode | 开发模式

If you plan to modify the configuration files, use symlink mode so changes reflect immediately:

如果您打算修改配置文件，请使用符号链接模式，这样修改会立即生效：

```bash
# Unix/macOS/Linux
./scripts/install.sh --link

# Windows (PowerShell)
.\scripts\install.ps1 -Link
```

---

## Manual Installation | 手动安装

If you prefer not to use the installation scripts, follow these steps:

如果您不想使用安装脚本，请按以下步骤操作：

### Step 1: Clone or download the repository | 克隆或下载仓库

```bash
git clone https://github.com/your-org/claude-configs.git
cd claude-configs
```

Or download and extract the ZIP file from the repository.

或者从仓库下载并解压 ZIP 文件。

### Step 2: Backup existing configuration | 备份现有配置

```bash
# Unix/macOS/Linux
if [ -d ~/.claude ]; then
  cp -a ~/.claude ~/.claude.backup.$(date +%Y%m%d)
fi

# Windows (PowerShell)
if (Test-Path "$env:USERPROFILE\.claude") {
  Copy-Item -Recurse "$env:USERPROFILE\.claude" "$env:USERPROFILE\.claude.backup.$(Get-Date -Format 'yyyyMMdd')"
}
```

### Step 3: Copy configuration files | 复制配置文件

```bash
# Unix/macOS/Linux
mkdir -p ~/.claude
cp -a .claude/* ~/.claude/

# Windows (PowerShell)
if (!(Test-Path "$env:USERPROFILE\.claude")) { New-Item -ItemType Directory -Path "$env:USERPROFILE\.claude" }
Copy-Item -Recurse ".claude\*" "$env:USERPROFILE\.claude\"
```

### Step 4: Verify | 验证

```bash
# Check that directories exist
ls ~/.claude/          # Unix/macOS/Linux
dir $env:USERPROFILE\.claude\  # Windows PowerShell
```

---

## Verifying Installation | 验证安装

After installation, verify that everything is in place:

安装完成后，验证所有内容是否就绪：

### Check directory structure | 检查目录结构

```bash
# Expected structure | 预期结构：
~/.claude/
  agents/        # Agent definitions | 代理定义
  commands/      # Slash commands | 斜杠命令
  contexts/      # Context modes | 上下文模式
  hooks/         # Hook configurations | 钩子配置
  plugins/       # Plugin references | 插件引用
  rules/         # Coding rules (auto-loaded) | 编码规则（自动加载）
  skills/        # Skill definitions | 技能定义
```

### Test with Claude Code | 使用 Claude Code 测试

```bash
# Start Claude Code
claude

# Try listing available commands (type this in the Claude Code session)
/help

# Try a command
/plan Create a simple hello world application
```

### Verify agents are loaded | 验证代理已加载

In a Claude Code session, you can reference agents by name. For example:

在 Claude Code 会话中，您可以通过名称引用代理。例如：

```
Use the planner agent to create an implementation plan for [task].
使用 planner 代理为 [任务] 创建实施计划。
```

### Verify rules are loaded | 验证规则已加载

Rules in `~/.claude/rules/` are automatically loaded into every session. You can confirm by checking Claude Code's behavior matches the rules defined (e.g., immutability patterns, security checks).

`~/.claude/rules/` 中的规则会自动加载到每个会话中。您可以通过检查 Claude Code 的行为是否符合定义的规则（如不可变模式、安全检查）来确认。

---

## Updating | 更新配置

### If installed with copy mode | 如果使用复制模式安装

```bash
cd claude-configs
git pull origin main
./scripts/install.sh        # Unix/macOS/Linux
.\scripts\install.ps1       # Windows
```

### If installed with symlink mode | 如果使用符号链接模式安装

```bash
cd claude-configs
git pull origin main
# Changes are automatically reflected | 更改会自动反映
```

---

## Uninstalling | 卸载

### Remove configuration | 删除配置

```bash
# Unix/macOS/Linux
rm -rf ~/.claude

# Windows (PowerShell)
Remove-Item -Recurse -Force "$env:USERPROFILE\.claude"
```

### Restore from backup | 从备份恢复

```bash
# Unix/macOS/Linux
rm -rf ~/.claude
mv ~/.claude.backup.YYYYMMDD ~/.claude

# Windows (PowerShell)
Remove-Item -Recurse -Force "$env:USERPROFILE\.claude"
Move-Item "$env:USERPROFILE\.claude.backup.YYYYMMDD" "$env:USERPROFILE\.claude"
```

---

## Troubleshooting | 故障排除

### Q: "Permission denied" when running install.sh
### Q: 运行 install.sh 时出现 "Permission denied"

**Solution | 解决方案:**

```bash
chmod +x ./scripts/install.sh
./scripts/install.sh
```

---

### Q: Symlink mode fails on Windows
### Q: Windows 上符号链接模式失败

**Cause:** Creating symlinks requires administrator privileges or Developer Mode enabled.

**原因:** 创建符号链接需要管理员权限或启用开发者模式。

**Solutions | 解决方案:**

1. Run PowerShell as Administrator
   以管理员身份运行 PowerShell

2. Or enable Developer Mode:
   或启用开发者模式：
   - Settings > Update & Security > For developers > Developer Mode
   - 设置 > 更新和安全 > 开发人员 > 开发人员模式

3. Or use copy mode (default):
   或使用复制模式（默认）：
   ```powershell
   .\scripts\install.ps1
   ```

---

### Q: Claude Code CLI not found
### Q: 找不到 Claude Code CLI

**Solution | 解决方案:**

```bash
# Install globally
npm install -g @anthropic-ai/claude-code

# Verify installation
claude --version
```

If still not found, ensure npm global bin directory is in your PATH:

如果仍然找不到，请确保 npm 全局 bin 目录在您的 PATH 中：

```bash
# Check npm global prefix
npm config get prefix

# Add to PATH if needed (add to .bashrc, .zshrc, or profile)
export PATH="$(npm config get prefix)/bin:$PATH"
```

---

### Q: "Source directory not found" error
### Q: "Source directory not found" 错误

**Cause:** The script is not being run from the cloned repository directory.

**原因:** 脚本没有从克隆的仓库目录运行。

**Solution | 解决方案:**

```bash
cd /path/to/claude-configs
./scripts/install.sh
```

---

### Q: Commands like /plan don't work
### Q: /plan 等命令不起作用

**Possible causes | 可能的原因:**

1. Commands directory not installed correctly
   commands 目录安装不正确

2. Claude Code version doesn't support custom commands
   Claude Code 版本不支持自定义命令

**Solution | 解决方案:**

1. Verify the commands directory exists:
   验证 commands 目录存在：
   ```bash
   ls ~/.claude/commands/
   ```

2. Update Claude Code to the latest version:
   将 Claude Code 更新到最新版本：
   ```bash
   npm update -g @anthropic-ai/claude-code
   ```

---

### Q: Rules seem to not be applied
### Q: 规则似乎没有被应用

**Possible causes | 可能的原因:**

1. Rules files are not in the correct location
   规则文件不在正确位置

2. Rules have syntax errors
   规则有语法错误

**Solution | 解决方案:**

1. Verify rules directory:
   验证规则目录：
   ```bash
   ls ~/.claude/rules/
   ```

2. Each rule file should be a valid Markdown file with clear instructions.
   每个规则文件应该是一个包含清晰指令的有效 Markdown 文件。

---

### Q: How do I check what's installed?
### Q: 如何检查已安装的内容？

Run the installation script again - it will display all installed components:

再次运行安装脚本 - 它会显示所有已安装的组件：

```bash
./scripts/install.sh        # Unix/macOS/Linux
.\scripts\install.ps1       # Windows
```

Or manually list the directories:

或手动列出目录：

```bash
# List agents
ls ~/.claude/agents/

# List commands
ls ~/.claude/commands/

# List skills
ls ~/.claude/skills/

# List rules
ls ~/.claude/rules/
```

---

### Need more help? | 需要更多帮助？

- Check the [Customization Guide](./CUSTOMIZATION.md) for how to modify configurations
  查看[自定义指南](./CUSTOMIZATION.md)了解如何修改配置

- Check the [Usage Guide (Chinese)](./USAGE_GUIDE_CN.md) for workflow examples
  查看[使用指南（中文）](./USAGE_GUIDE_CN.md)了解工作流示例

- Open an issue on the GitHub repository
  在 GitHub 仓库中提交 issue
