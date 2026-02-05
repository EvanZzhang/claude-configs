# Customization Guide | 自定义指南

This guide explains how to create and customize Claude Code configurations including Agents, Commands, Skills, Hooks, and Rules.

本指南介绍如何创建和自定义 Claude Code 配置，包括代理（Agents）、命令（Commands）、技能（Skills）、钩子（Hooks）和规则（Rules）。

---

## Table of Contents | 目录

- [Overview | 概述](#overview--概述)
- [Creating Agents | 创建代理](#creating-agents--创建代理)
- [Creating Commands | 创建命令](#creating-commands--创建命令)
- [Creating Skills | 创建技能](#creating-skills--创建技能)
- [Configuring Hooks | 配置钩子](#configuring-hooks--配置钩子)
- [Adding Rules | 添加规则](#adding-rules--添加规则)
- [Best Practices | 最佳实践](#best-practices--最佳实践)

---

## Overview | 概述

Claude Code configuration files are stored in `~/.claude/` and organized into these directories:

Claude Code 配置文件存储在 `~/.claude/` 中，按以下目录组织：

| Directory | Purpose | Format |
|-----------|---------|--------|
| `agents/` | Specialized AI personas | Markdown with YAML frontmatter |
| `commands/` | Slash commands (e.g., `/plan`) | Markdown with YAML frontmatter |
| `skills/` | Reusable knowledge modules | Directory with SKILL.md |
| `hooks/` | Pre/post tool execution logic | JSON configuration |
| `rules/` | Always-active guidelines | Markdown |
| `contexts/` | Session context modes | Markdown |

| 目录 | 用途 | 格式 |
|------|------|------|
| `agents/` | 专业化 AI 角色 | 带 YAML 前置数据的 Markdown |
| `commands/` | 斜杠命令（如 `/plan`） | 带 YAML 前置数据的 Markdown |
| `skills/` | 可复用知识模块 | 包含 SKILL.md 的目录 |
| `hooks/` | 工具执行前/后的逻辑 | JSON 配置 |
| `rules/` | 始终生效的指南 | Markdown |
| `contexts/` | 会话上下文模式 | Markdown |

---

## Creating Agents | 创建代理

Agents are specialized AI personas with specific roles, tools, and behaviors.

代理是具有特定角色、工具和行为的专业化 AI 角色。

### File Location | 文件位置

```
~/.claude/agents/<agent-name>.md
```

### Format | 格式

```markdown
---
name: agent-name
description: Brief description of what this agent does
tools: ["Read", "Grep", "Glob", "Bash", "Edit", "Write"]
model: opus | sonnet | haiku
---

# Agent Instructions

## Your Role
[Describe the agent's expertise and responsibilities]

## Guidelines
- [Guideline 1]
- [Guideline 2]

## Workflow
1. [Step 1]
2. [Step 2]

## Output Format
[Describe expected output format]
```

### YAML Frontmatter Fields | YAML 前置数据字段

| Field | Required | Description |
|-------|----------|-------------|
| `name` | Yes | Agent identifier (matches filename) |
| `description` | Yes | Brief description for agent selection |
| `tools` | No | List of allowed tools (default: all) |
| `model` | No | Preferred model: `opus`, `sonnet`, `haiku` |

| 字段 | 必填 | 描述 |
|------|------|------|
| `name` | 是 | 代理标识符（与文件名匹配） |
| `description` | 是 | 用于代理选择的简短描述 |
| `tools` | 否 | 允许的工具列表（默认：全部） |
| `model` | 否 | 首选模型：`opus`、`sonnet`、`haiku` |

### Available Tools | 可用工具

- `Read` - Read files
- `Write` - Write files
- `Edit` - Edit existing files
- `Glob` - Find files by pattern
- `Grep` - Search file contents
- `Bash` - Execute shell commands
- `WebFetch` - Fetch web content
- `WebSearch` - Search the web

### Model Selection Guide | 模型选择指南

| Model | Use Case |
|-------|----------|
| `opus` | Complex reasoning, architecture decisions, research |
| `sonnet` | General coding, orchestration, most development tasks |
| `haiku` | Simple tasks, frequent invocations, worker agents |

| 模型 | 适用场景 |
|------|----------|
| `opus` | 复杂推理、架构决策、研究 |
| `sonnet` | 通用编码、编排、大多数开发任务 |
| `haiku` | 简单任务、频繁调用、工作代理 |

### Example: Custom Agent | 示例：自定义代理

```markdown
---
name: api-designer
description: Expert in REST API design and documentation
tools: ["Read", "Grep", "Glob", "Write"]
model: sonnet
---

# API Designer Agent

You are an expert API designer specializing in RESTful API design, OpenAPI specifications, and API documentation.

## Your Role

- Design clean, consistent REST APIs
- Write OpenAPI/Swagger specifications
- Review existing APIs for best practices
- Document API endpoints comprehensively

## Guidelines

1. **Resource Naming**: Use plural nouns (e.g., `/users`, `/markets`)
2. **HTTP Methods**: Use standard methods (GET, POST, PUT, PATCH, DELETE)
3. **Status Codes**: Return appropriate HTTP status codes
4. **Versioning**: Include version in URL path (e.g., `/v1/users`)
5. **Pagination**: Use limit/offset or cursor-based pagination

## Output Format

When designing an API, provide:
1. Resource hierarchy
2. Endpoint definitions with methods
3. Request/response schemas
4. Example requests and responses
5. Error handling patterns

## Best Practices

- Keep endpoints RESTful and predictable
- Use consistent naming conventions
- Document all endpoints thoroughly
- Include authentication requirements
- Specify rate limiting policies
```

---

## Creating Commands | 创建命令

Commands are slash-invoked workflows (e.g., `/plan`, `/tdd`).

命令是通过斜杠调用的工作流（如 `/plan`、`/tdd`）。

### File Location | 文件位置

```
~/.claude/commands/<command-name>.md
```

### Format | 格式

```markdown
---
description: Brief description shown in command help
---

# Command Name

## What This Command Does
[Explain the command's purpose]

## When to Use
- [Scenario 1]
- [Scenario 2]

## Workflow
1. [Step 1]
2. [Step 2]
3. [Step 3]

## Example Usage

```
User: /<command-name> [arguments]
Claude: [Expected response pattern]
```

## Notes
- [Important note 1]
- [Important note 2]
```

### YAML Frontmatter Fields | YAML 前置数据字段

| Field | Required | Description |
|-------|----------|-------------|
| `description` | Yes | Brief description for `/help` |

| 字段 | 必填 | 描述 |
|------|------|------|
| `description` | 是 | 用于 `/help` 的简短描述 |

### Example: Custom Command | 示例：自定义命令

```markdown
---
description: Generate database migration for schema changes
---

# Database Migration Command

This command helps generate safe database migrations for schema changes.

## What This Command Does

1. Analyzes proposed schema changes
2. Generates migration files (up and down)
3. Validates migration safety (data preservation)
4. Creates rollback procedures

## When to Use

- Adding new tables or columns
- Modifying existing columns
- Creating indexes
- Renaming tables or columns

## Workflow

1. **Analyze Current Schema**
   - Read existing migrations
   - Understand current database state

2. **Plan Migration**
   - Identify changes needed
   - Check for data loss risks
   - Plan rollback strategy

3. **Generate Migration**
   - Create migration file with timestamp
   - Write `up` function (apply changes)
   - Write `down` function (rollback)

4. **Validate**
   - Check syntax
   - Verify rollback works
   - Test on sample data if possible

## Example Usage

```
User: /db-migrate Add a "status" column to the users table with default 'active'

Claude: I'll generate a migration for adding a status column to users.

## Migration Plan
- Add column: users.status (varchar, default: 'active')
- Risk level: LOW (additive change, no data modification)

## Generated Migration
[migration code here]

## Rollback
[rollback code here]
```

## Safety Notes

- Always test migrations on a copy of production data
- Ensure rollback scripts are tested
- Consider migration time for large tables
- Never delete columns without data backup
```

---

## Creating Skills | 创建技能

Skills are knowledge modules that can be activated on demand.

技能是可以按需激活的知识模块。

### File Location | 文件位置

```
~/.claude/skills/<skill-name>/SKILL.md
```

Skills are directories containing a `SKILL.md` file and optionally supporting files.

技能是包含 `SKILL.md` 文件和可选支持文件的目录。

### Format | 格式

```markdown
---
name: skill-name
description: Brief description of the skill
---

# Skill Name

[Comprehensive knowledge and patterns for this domain]

## Overview
[What this skill provides]

## Key Concepts
- [Concept 1]
- [Concept 2]

## Patterns

### Pattern 1: [Name]
```code
[Example code]
```

### Pattern 2: [Name]
```code
[Example code]
```

## Best Practices
- [Practice 1]
- [Practice 2]

## Anti-Patterns (Avoid)
- [What not to do]

## Related
- [Links to related resources]
```

### YAML Frontmatter Fields | YAML 前置数据字段

| Field | Required | Description |
|-------|----------|-------------|
| `name` | Yes | Skill identifier |
| `description` | Yes | Brief description for skill discovery |

| 字段 | 必填 | 描述 |
|------|------|------|
| `name` | 是 | 技能标识符 |
| `description` | 是 | 用于技能发现的简短描述 |

### Example: Custom Skill | 示例：自定义技能

```markdown
---
name: redis-caching
description: Redis caching patterns and best practices for Node.js applications
---

# Redis Caching Patterns

Comprehensive guide for implementing Redis caching in Node.js applications.

## Overview

This skill provides patterns for:
- Cache-aside (lazy loading)
- Write-through caching
- Cache invalidation strategies
- Session management
- Rate limiting

## Key Concepts

### Cache Keys
- Use consistent naming: `{service}:{entity}:{id}`
- Example: `users:profile:12345`

### TTL (Time to Live)
- Set appropriate expiration times
- Balance freshness vs. cache hit rate

## Patterns

### Pattern 1: Cache-Aside (Lazy Loading)

```typescript
async function getUser(userId: string): Promise<User> {
  const cacheKey = `users:${userId}`

  // Try cache first
  const cached = await redis.get(cacheKey)
  if (cached) {
    return JSON.parse(cached)
  }

  // Cache miss - fetch from database
  const user = await db.users.findById(userId)

  // Store in cache with TTL
  await redis.set(cacheKey, JSON.stringify(user), 'EX', 3600)

  return user
}
```

### Pattern 2: Write-Through Cache

```typescript
async function updateUser(userId: string, data: UpdateUserDto): Promise<User> {
  // Update database
  const user = await db.users.update(userId, data)

  // Update cache immediately
  const cacheKey = `users:${userId}`
  await redis.set(cacheKey, JSON.stringify(user), 'EX', 3600)

  return user
}
```

### Pattern 3: Cache Invalidation

```typescript
async function invalidateUserCache(userId: string): Promise<void> {
  // Delete specific key
  await redis.del(`users:${userId}`)

  // Delete related patterns
  const keys = await redis.keys(`users:${userId}:*`)
  if (keys.length > 0) {
    await redis.del(...keys)
  }
}
```

## Best Practices

1. **Always set TTL** - Prevent stale data and memory leaks
2. **Use pipeline for bulk operations** - Reduce network round trips
3. **Handle cache failures gracefully** - Fall back to database
4. **Monitor cache hit rate** - Aim for >80% hit rate
5. **Use consistent serialization** - JSON for simplicity, MessagePack for performance

## Anti-Patterns (Avoid)

- Caching without TTL (memory leaks)
- Caching sensitive data without encryption
- Over-caching (everything doesn't need caching)
- Ignoring cache stampede (use locking for expensive queries)

## Related

- [Redis Official Documentation](https://redis.io/documentation)
- [Node Redis Client](https://github.com/redis/node-redis)
```

---

## Configuring Hooks | 配置钩子

Hooks execute code before or after Claude Code tools run.

钩子在 Claude Code 工具运行前后执行代码。

### File Location | 文件位置

```
~/.claude/hooks/hooks.json
```

### Format | 格式

```json
{
  "$schema": "https://json.schemastore.org/claude-code-settings.json",
  "hooks": {
    "PreToolUse": [
      {
        "matcher": "<matcher expression>",
        "hooks": [
          {
            "type": "command",
            "command": "<shell command>"
          }
        ],
        "description": "Description of what this hook does"
      }
    ],
    "PostToolUse": [
      // Similar structure
    ],
    "SessionStart": [
      // Runs when session starts
    ],
    "SessionEnd": [
      // Runs when session ends
    ],
    "Stop": [
      // Runs after each Claude response
    ]
  }
}
```

### Hook Types | 钩子类型

| Hook | Trigger |
|------|---------|
| `PreToolUse` | Before a tool is executed |
| `PostToolUse` | After a tool is executed |
| `SessionStart` | When a new session starts |
| `SessionEnd` | When a session ends |
| `Stop` | After each Claude response |
| `PreCompact` | Before context compaction |

| 钩子 | 触发时机 |
|------|----------|
| `PreToolUse` | 工具执行前 |
| `PostToolUse` | 工具执行后 |
| `SessionStart` | 新会话开始时 |
| `SessionEnd` | 会话结束时 |
| `Stop` | 每次 Claude 响应后 |
| `PreCompact` | 上下文压缩前 |

### Matcher Expressions | 匹配器表达式

Matchers determine when a hook runs:

匹配器决定钩子何时运行：

```
# Match all
"*"

# Match specific tool
"tool == \"Bash\""

# Match tool with command pattern
"tool == \"Bash\" && tool_input.command matches \"git push\""

# Match file patterns
"tool == \"Edit\" && tool_input.file_path matches \"\\.(ts|tsx)$\""
```

### Hook Command Structure | 钩子命令结构

```json
{
  "type": "command",
  "command": "node -e \"console.log('Hook executed')\"",
  "async": false,
  "timeout": 30
}
```

| Field | Description |
|-------|-------------|
| `type` | Always "command" |
| `command` | Shell command to execute |
| `async` | If true, runs in background (optional) |
| `timeout` | Timeout in seconds (optional) |

| 字段 | 描述 |
|------|------|
| `type` | 始终为 "command" |
| `command` | 要执行的 shell 命令 |
| `async` | 如果为 true，在后台运行（可选） |
| `timeout` | 超时秒数（可选） |

### Example: Custom Hooks | 示例：自定义钩子

```json
{
  "$schema": "https://json.schemastore.org/claude-code-settings.json",
  "hooks": {
    "PreToolUse": [
      {
        "matcher": "tool == \"Bash\" && tool_input.command matches \"rm -rf\"",
        "hooks": [
          {
            "type": "command",
            "command": "node -e \"console.error('[BLOCKED] Dangerous rm -rf command detected'); process.exit(1)\""
          }
        ],
        "description": "Block dangerous rm -rf commands"
      },
      {
        "matcher": "tool == \"Write\" && tool_input.file_path matches \"\\.env\"",
        "hooks": [
          {
            "type": "command",
            "command": "node -e \"console.error('[WARN] Writing to .env file - ensure no secrets are hardcoded')\""
          }
        ],
        "description": "Warn when writing to .env files"
      }
    ],
    "PostToolUse": [
      {
        "matcher": "tool == \"Edit\" && tool_input.file_path matches \"\\.(ts|tsx|js|jsx)$\"",
        "hooks": [
          {
            "type": "command",
            "command": "npx prettier --write \"$TOOL_INPUT_FILE_PATH\" 2>/dev/null || true"
          }
        ],
        "description": "Auto-format JS/TS files after editing"
      }
    ],
    "SessionStart": [
      {
        "matcher": "*",
        "hooks": [
          {
            "type": "command",
            "command": "node -e \"console.log('Session started at ' + new Date().toISOString())\""
          }
        ],
        "description": "Log session start time"
      }
    ]
  }
}
```

---

## Adding Rules | 添加规则

Rules are always-active guidelines loaded into every session.

规则是加载到每个会话中的始终生效的指南。

### File Location | 文件位置

```
~/.claude/rules/<rule-name>.md
```

### Format | 格式

Rules are plain Markdown files with guidelines Claude should follow:

规则是包含 Claude 应遵循的指南的纯 Markdown 文件：

```markdown
# Rule Name

## Overview
[Brief description of what this rule covers]

## Guidelines

### Guideline 1
[Description]

```code
// Example
```

### Guideline 2
[Description]

## Checklist
- [ ] Check 1
- [ ] Check 2

## Examples

### Good Example
```code
// Correct way
```

### Bad Example
```code
// Incorrect way
```
```

### Example: Custom Rule | 示例：自定义规则

```markdown
# Logging Standards

## Overview
Standards for logging in our applications to ensure consistent, useful logs.

## Log Levels

Use appropriate log levels:

| Level | Use Case |
|-------|----------|
| `error` | Errors that need immediate attention |
| `warn` | Potential issues that don't stop execution |
| `info` | Important business events |
| `debug` | Detailed debugging information |

## Guidelines

### 1. Structure Logs as JSON

```typescript
// GOOD
logger.info({
  event: 'user_login',
  userId: user.id,
  ip: request.ip,
  timestamp: new Date().toISOString()
})

// BAD
logger.info(`User ${user.id} logged in from ${request.ip}`)
```

### 2. Include Context

Always include relevant context:
- Request ID
- User ID (if authenticated)
- Operation being performed

### 3. Don't Log Sensitive Data

Never log:
- Passwords
- API keys
- Credit card numbers
- Personal identification numbers

```typescript
// BAD
logger.info({ password: user.password })

// GOOD
logger.info({ userId: user.id, action: 'password_changed' })
```

### 4. Use Consistent Field Names

| Field | Description |
|-------|-------------|
| `event` | What happened |
| `userId` | User identifier |
| `requestId` | Request trace ID |
| `duration` | Operation duration (ms) |
| `error` | Error message (if applicable) |

## Checklist

Before committing:
- [ ] No console.log statements (use logger)
- [ ] No sensitive data in logs
- [ ] Appropriate log level used
- [ ] Logs are structured (JSON)
- [ ] Context fields included
```

---

## Best Practices | 最佳实践

### General Guidelines | 通用指南

1. **Keep files focused** - One agent/command/skill per file
   **保持文件专注** - 每个文件一个代理/命令/技能

2. **Use clear naming** - Names should indicate purpose
   **使用清晰的命名** - 名称应表明用途

3. **Provide examples** - Show expected usage and output
   **提供示例** - 展示预期用法和输出

4. **Document thoroughly** - Future you will thank you
   **详细文档** - 未来的你会感谢你

5. **Test before deploying** - Try new configs in a test session
   **部署前测试** - 在测试会话中尝试新配置

### Agent Best Practices | 代理最佳实践

- **Be specific about the role** - Vague instructions lead to vague results
  **明确角色** - 模糊的指令会导致模糊的结果

- **Limit tools when appropriate** - Reduce errors by restricting capabilities
  **适当时限制工具** - 通过限制能力减少错误

- **Choose the right model** - Use haiku for simple, frequent tasks; opus for complex reasoning
  **选择正确的模型** - 简单频繁的任务用 haiku；复杂推理用 opus

### Command Best Practices | 命令最佳实践

- **Show workflow clearly** - Step-by-step processes are easier to follow
  **清晰展示工作流** - 逐步流程更容易遵循

- **Include "when to use"** - Help users choose the right command
  **包含"何时使用"** - 帮助用户选择正确的命令

- **Provide example dialogues** - Show realistic usage patterns
  **提供示例对话** - 展示真实的使用模式

### Skill Best Practices | 技能最佳实践

- **Include code examples** - Practical patterns are more useful than theory
  **包含代码示例** - 实用模式比理论更有用

- **Cover anti-patterns** - What NOT to do is often as important as what to do
  **涵盖反模式** - 不该做什么通常和该做什么一样重要

- **Keep up to date** - Outdated patterns can cause problems
  **保持更新** - 过时的模式可能会导致问题

### Hook Best Practices | 钩子最佳实践

- **Use narrow matchers** - Broad matchers can cause unexpected behavior
  **使用窄匹配器** - 广泛的匹配器可能导致意外行为

- **Keep hooks fast** - Slow hooks degrade user experience
  **保持钩子快速** - 慢钩子会降低用户体验

- **Handle errors gracefully** - Don't let hook failures break the workflow
  **优雅处理错误** - 不要让钩子失败破坏工作流

- **Test thoroughly** - Hooks run automatically, so bugs are painful
  **彻底测试** - 钩子自动运行，所以 bug 很痛苦

### Rule Best Practices | 规则最佳实践

- **Be concise** - Long rules may not be fully absorbed
  **简洁明了** - 长规则可能不会被完全吸收

- **Prioritize important rules** - Put critical guidelines first
  **优先考虑重要规则** - 将关键指南放在前面

- **Use checklists** - Easy to verify compliance
  **使用检查清单** - 易于验证合规性

- **Include rationale** - Explain WHY, not just WHAT
  **包含理由** - 解释为什么，而不仅仅是什么

---

## Additional Resources | 其他资源

- [Installation Guide | 安装指南](./INSTALLATION.md)
- [Usage Guide (Chinese) | 使用指南（中文）](./USAGE_GUIDE_CN.md)
- [Claude Code Documentation](https://docs.anthropic.com/en/docs/claude-code)
