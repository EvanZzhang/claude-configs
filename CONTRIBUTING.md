# Contributing to claude-configs | 贡献指南

[English](#english) | [中文](#中文)

---

<a name="english"></a>

## English

Thank you for your interest in contributing to claude-configs! This guide explains how to add new components and submit changes.

### Getting Started

1. Fork the repository
2. Clone your fork locally
3. Create a feature branch: `git checkout -b feat/my-new-agent`
4. Make your changes
5. Test your changes with Claude Code
6. Commit following conventional commits: `git commit -m "feat: add new agent for X"`
7. Push and open a Pull Request

### Adding New Agents

Agents live in `.claude/agents/` as Markdown files with YAML frontmatter.

**File format:**

```markdown
---
name: my-agent
description: Brief description of what the agent does
model: sonnet  # or opus, haiku
tools:
  - Read
  - Write
  - Bash
  - Grep
  - Glob
---

# Agent Name

## Role

Describe the agent's role and expertise.

## Instructions

Step-by-step instructions for the agent to follow.

## Output Format

Describe the expected output format.
```

**Guidelines:**
- Keep agent instructions focused and specific
- Define a clear role and scope
- Specify the appropriate model (haiku for lightweight tasks, sonnet for coding, opus for deep reasoning)
- List only the tools the agent needs
- Include example outputs when possible

### Adding New Commands

Commands live in `.claude/commands/` as Markdown files. The filename (without `.md`) becomes the slash command name.

**File format:**

```markdown
# /command-name

Description of what the command does.

## Usage

How to invoke: `/command-name [arguments]`

## Workflow

1. Step one
2. Step two
3. Step three

## Example

Example invocation and expected behavior.
```

**Guidelines:**
- Command names should be kebab-case
- Keep the workflow clear and sequential
- Reference agents when the command delegates to one
- Document any required arguments

### Adding New Skills

Skills live in `.claude/skills/<skill-name>/` directories, each containing a `SKILL.md` file.

**File format for SKILL.md:**

```markdown
---
name: my-skill
description: What this skill provides
version: 1.0.0
tags:
  - category
  - subcategory
---

# Skill Name

## Overview

What this skill covers and when to use it.

## Patterns

### Pattern 1: Name

Description and code examples.

### Pattern 2: Name

Description and code examples.

## Best Practices

- Practice one
- Practice two
```

**Guidelines:**
- Each skill should focus on a specific domain
- Include practical code examples
- Reference authoritative sources when applicable
- Keep patterns actionable and copy-paste ready

### Adding New Rules

Rules live in `.claude/rules/` as Markdown files.

**Guidelines:**
- Rules should be prescriptive and unambiguous
- Include both correct and incorrect examples
- Use checklists for verification steps
- Keep rules concise -- link to skills for detailed patterns

### Adding New Hooks

Hooks are defined in `.claude/hooks/hooks.json`. Each hook has:

- `matcher`: Condition expression for when the hook triggers
- `hooks`: Array of hook actions (type: "command")
- `description`: Human-readable description

**Supported hook types:**
- `PreToolUse` -- Before a tool is executed
- `PostToolUse` -- After a tool is executed
- `SessionStart` -- When a new session begins
- `SessionEnd` -- When a session ends
- `PreCompact` -- Before context compaction
- `Stop` -- When Claude stops responding

**Guidelines:**
- Keep hook scripts lightweight (they run on every invocation)
- Use `async: true` for non-blocking operations
- Always include a description
- Test hooks thoroughly -- broken hooks can disrupt workflows

### Adding New Contexts

Contexts live in `.claude/contexts/` as Markdown files that define behavioral modes.

**Guidelines:**
- Contexts should modify behavior, not add new capabilities
- Keep context switching lightweight
- Document what changes between contexts

### Code Style

- Use Markdown for all configuration files
- Follow YAML frontmatter conventions
- Keep files focused and under 800 lines
- Use consistent formatting across similar components
- No hardcoded secrets or API keys

### Pull Request Process

1. Ensure your branch is up to date with `main`
2. Verify your changes work with Claude Code
3. Write a clear PR description explaining what you added and why
4. Reference any related issues
5. Wait for review -- maintainers may request changes

### Commit Message Format

```
<type>: <description>

<optional body>
```

Types: `feat`, `fix`, `refactor`, `docs`, `test`, `chore`, `perf`, `ci`

### Reporting Issues

When reporting issues, please include:

- Which component is affected (agent, command, skill, rule, hook, context)
- Steps to reproduce the issue
- Expected vs. actual behavior
- Your Claude Code version
- Your operating system

---

<a name="中文"></a>

## 中文

感谢你有兴趣为 claude-configs 做出贡献！本指南介绍如何添加新组件和提交变更。

### 开始之前

1. Fork 本仓库
2. 在本地克隆你的 Fork
3. 创建功能分支：`git checkout -b feat/my-new-agent`
4. 进行修改
5. 使用 Claude Code 测试你的修改
6. 按约定式提交规范提交：`git commit -m "feat: add new agent for X"`
7. 推送并创建 Pull Request

### 添加新代理

代理存放在 `.claude/agents/` 目录下，使用带 YAML frontmatter 的 Markdown 文件。

**文件格式：**

```markdown
---
name: my-agent
description: 代理功能的简要描述
model: sonnet  # 或 opus, haiku
tools:
  - Read
  - Write
  - Bash
  - Grep
  - Glob
---

# 代理名称

## 角色

描述代理的角色和专业领域。

## 指令

代理需要遵循的分步指令。

## 输出格式

描述预期的输出格式。
```

**指导原则：**
- 代理指令应聚焦且具体
- 定义清晰的角色和范围
- 选择合适的模型（haiku 用于轻量任务，sonnet 用于编码，opus 用于深度推理）
- 仅列出代理需要的工具
- 尽可能包含输出示例

### 添加新命令

命令存放在 `.claude/commands/` 目录下，使用 Markdown 文件。文件名（不含 `.md`）即为斜杠命令名称。

**文件格式：**

```markdown
# /command-name

描述命令的功能。

## 用法

调用方式：`/command-name [参数]`

## 工作流

1. 第一步
2. 第二步
3. 第三步

## 示例

调用示例和预期行为。
```

**指导原则：**
- 命令名使用 kebab-case（短横线命名）
- 工作流清晰有序
- 当命令委托给代理时，引用相应代理
- 记录所有必需参数

### 添加新技能

技能存放在 `.claude/skills/<skill-name>/` 目录下，每个目录包含一个 `SKILL.md` 文件。

**SKILL.md 文件格式：**

```markdown
---
name: my-skill
description: 该技能提供的内容
version: 1.0.0
tags:
  - 类别
  - 子类别
---

# 技能名称

## 概述

该技能涵盖的内容及使用场景。

## 模式

### 模式 1：名称

描述和代码示例。

### 模式 2：名称

描述和代码示例。

## 最佳实践

- 实践一
- 实践二
```

**指导原则：**
- 每个技能应聚焦特定领域
- 包含实用的代码示例
- 适当引用权威来源
- 保持模式可操作且可直接复制使用

### 添加新规则

规则存放在 `.claude/rules/` 目录下，使用 Markdown 文件。

**指导原则：**
- 规则应明确且无歧义
- 同时包含正确和错误示例
- 使用检查清单进行验证
- 保持简洁 -- 详细模式链接到技能

### 添加新钩子

钩子定义在 `.claude/hooks/hooks.json` 中。每个钩子包含：

- `matcher`：触发条件表达式
- `hooks`：钩子动作数组（type: "command"）
- `description`：人类可读的描述

**支持的钩子类型：**
- `PreToolUse` -- 工具执行前
- `PostToolUse` -- 工具执行后
- `SessionStart` -- 新会话开始时
- `SessionEnd` -- 会话结束时
- `PreCompact` -- 上下文压缩前
- `Stop` -- Claude 停止响应时

**指导原则：**
- 钩子脚本应轻量（每次调用都会运行）
- 非阻塞操作使用 `async: true`
- 始终包含描述
- 充分测试钩子 -- 损坏的钩子会影响工作流

### 添加新上下文

上下文存放在 `.claude/contexts/` 目录下，使用 Markdown 文件定义行为模式。

**指导原则：**
- 上下文应修改行为，而非添加新能力
- 保持上下文切换轻量
- 记录不同上下文之间的差异

### 代码风格

- 所有配置文件使用 Markdown 格式
- 遵循 YAML frontmatter 约定
- 文件保持聚焦，不超过 800 行
- 同类组件使用一致的格式
- 不包含硬编码的密钥或 API Key

### Pull Request 流程

1. 确保分支与 `main` 保持同步
2. 验证修改可以在 Claude Code 中正常工作
3. 编写清晰的 PR 描述，说明添加了什么以及原因
4. 引用相关 Issue
5. 等待审核 -- 维护者可能会要求修改

### 提交信息格式

```
<类型>: <描述>

<可选正文>
```

类型：`feat`（功能）、`fix`（修复）、`refactor`（重构）、`docs`（文档）、`test`（测试）、`chore`（杂项）、`perf`（性能）、`ci`（CI）

### 报告问题

报告问题时，请包含：

- 受影响的组件（代理、命令、技能、规则、钩子、上下文）
- 复现步骤
- 预期行为与实际行为
- Claude Code 版本
- 操作系统
