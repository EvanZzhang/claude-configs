# claude-configs

**一个全面的 Claude Code 配置框架（Anthropic 的 Claude AI 命令行工具）。**

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![Claude Code](https://img.shields.io/badge/Claude_Code-Compatible-blueviolet)](https://docs.anthropic.com/en/docs/claude-code)

[English](README.md) | [中文](README_CN.md)

---

## 这是什么？

claude-configs 为 Claude Code 提供了一套经过实战检验、可用于生产环境的配置框架。包含专业化的 AI 代理、斜杠命令、可复用技能、编码规则、生命周期钩子和上下文模式 -- 全方位提升你的 AI 辅助开发工作流。

无论你是在开发新功能、修复 Bug、进行代码评审，还是管理复杂的重构任务，这个框架都能让 Claude Code 具备所需的结构和专业知识，成为高效的开发伙伴。

## 功能亮点

- **10 个 AI 代理** -- 涵盖规划、架构设计、TDD、代码评审、安全审查、构建排错、E2E 测试、重构、数据库审查和文档维护
- **16 个斜杠命令** -- 快捷命令如 `/plan`、`/tdd`、`/verify`、`/code-review`、`/build-fix`、`/e2e` 等
- **14 个技能模块** -- 可复用的知识模块，涵盖后端模式、前端模式、数据库优化（PostgreSQL 和 ClickHouse）、安全审查、TDD 工作流和持续学习
- **8 条规则** -- 编码规范覆盖代理编排、编码风格、Git 工作流、钩子、模式、性能、安全和测试
- **3 种上下文模式** -- 在 `dev`、`review` 和 `research` 模式之间切换，调整 Claude 的行为方式
- **生命周期钩子** -- 跨 6 种钩子类型的自动化检查：PreToolUse、PostToolUse、SessionStart、SessionEnd、PreCompact 和 Stop

## 快速开始

```bash
# 克隆仓库
git clone https://github.com/anthropics/claude-configs.git

# 将 .claude 目录复制到主目录
cp -r claude-configs/.claude ~/.claude

# 或复制到指定项目
cp -r claude-configs/.claude /path/to/your/project/.claude
```

详细安装说明请参见 [docs/guides/INSTALLATION.md](docs/guides/INSTALLATION.md)。

## 组件概览

| 类别 | 数量 | 位置 | 说明 |
|------|------|------|------|
| 代理 | 10 | `.claude/agents/` | 针对不同开发任务的专业 AI 代理 |
| 命令 | 16 | `.claude/commands/` | 快捷工作流操作的斜杠命令 |
| 技能 | 14 | `.claude/skills/` | 可复用的知识和模式模块 |
| 规则 | 8 | `.claude/rules/` | 编码标准和开发指南 |
| 钩子 | 6 种类型 | `.claude/hooks/hooks.json` | 生命周期自动化检查钩子 |
| 上下文 | 3 | `.claude/contexts/` | 开发模式（dev、review、research） |

### 代理

| 代理 | 用途 |
|------|------|
| `planner` | 复杂功能的实施规划 |
| `architect` | 系统设计和架构决策 |
| `tdd-guide` | 测试驱动开发指导 |
| `code-reviewer` | 自动化代码评审 |
| `security-reviewer` | 安全分析和漏洞检测 |
| `build-error-resolver` | 构建失败诊断和修复 |
| `e2e-runner` | 使用 Playwright 的端到端测试 |
| `refactor-cleaner` | 死代码清理和重构 |
| `database-reviewer` | 数据库查询和模式审查 |
| `doc-updater` | 文档维护 |

### 斜杠命令

| 命令 | 说明 |
|------|------|
| `/plan` | 创建实施计划 |
| `/tdd` | 运行 TDD 工作流（RED-GREEN-REFACTOR） |
| `/verify` | 运行验证检查 |
| `/checkpoint` | 创建检查点提交 |
| `/code-review` | 审查代码变更 |
| `/build-fix` | 诊断和修复构建错误 |
| `/refactor-clean` | 清理和重构代码 |
| `/e2e` | 运行端到端测试 |
| `/learn` | 提取可复用的模式 |
| `/orchestrate` | 编排多代理任务 |
| `/test-coverage` | 检查和提高测试覆盖率 |
| `/update-codemaps` | 更新代码地图文档 |
| `/update-docs` | 更新项目文档 |
| `/setup-pm` | 配置包管理器 |
| `/eval` | 运行评估框架 |
| `/analyze-project` | 分析项目结构 |

### 技能

| 技能 | 说明 |
|------|------|
| `backend-patterns` | 后端架构、API 设计、服务端最佳实践 |
| `frontend-patterns` | React、Next.js、状态管理、UI 模式 |
| `coding-standards` | TypeScript/JavaScript 通用编码标准 |
| `postgres-patterns` | PostgreSQL 查询优化、模式设计、索引 |
| `clickhouse-io` | ClickHouse 分析和数据工程模式 |
| `security-review` | 安全检查清单、漏洞模式、云基础设施安全 |
| `tdd-workflow` | 测试驱动开发执行和模式 |
| `eval-harness` | 开发会话的正式评估框架 |
| `verification-loop` | 迭代验证和校验模式 |
| `iterative-retrieval` | 渐进式上下文检索优化 |
| `strategic-compact` | 在逻辑间隔点进行上下文压缩 |
| `continuous-learning` | 从开发会话中提取模式 |
| `continuous-learning-v2` | 基于直觉的学习系统，带置信度评分 |
| `project-guidelines-example` | 项目指南模板示例 |

## 文档

- [使用指南（中文）](docs/guides/USAGE_GUIDE_CN.md) -- 详细的使用场景和工作流示例
- [安装指南](docs/guides/INSTALLATION.md) -- 分步安装说明
- [代码地图](docs/CODEMAPS/) -- 各组件的详细文档

## 项目结构

```
.claude/
  agents/           # 10 个专业 AI 代理
  commands/         # 16 个斜杠命令
  skills/           # 14 个可复用技能模块
  rules/            # 8 条编码和工作流规则
  hooks/            # 生命周期钩子配置
  contexts/         # 3 种开发上下文模式
  plugins/          # 插件系统
docs/
  guides/           # 使用和安装指南
  CODEMAPS/         # 组件文档
```

## 贡献

欢迎贡献！请参阅 [CONTRIBUTING.md](CONTRIBUTING.md) 了解如何添加新代理、命令、技能等的指南。

## 许可证

本项目采用 MIT 许可证。详见 [LICENSE](LICENSE)。
