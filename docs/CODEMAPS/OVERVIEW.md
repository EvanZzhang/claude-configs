# Claude Code 配置框架架构概览

**最后更新:** 2026-02-05
**项目路径:** `d:\Evan\AI Native Tools\claude-configs`

## 项目简介

本项目是一个完整的 Claude Code 配置框架，提供专业化的 AI 代理、斜杠命令、技能模块和生命周期钩子，用于增强 Claude Code 的开发工作流能力。

## 架构总览

```mermaid
graph TB
    subgraph "用户交互层"
        USER[用户] --> COMMANDS[斜杠命令 /commands]
        USER --> CONTEXTS[操作模式 /contexts]
    end

    subgraph "核心执行层"
        COMMANDS --> AGENTS[专业代理 /agents]
        COMMANDS --> SKILLS[技能模块 /skills]
        CONTEXTS --> AGENTS
    end

    subgraph "规则约束层"
        RULES[规则文件 /rules] --> AGENTS
        RULES --> SKILLS
    end

    subgraph "自动化层"
        HOOKS[生命周期钩子 /hooks] --> |PreToolUse| COMMANDS
        HOOKS --> |PostToolUse| SKILLS
        HOOKS --> |SessionStart/End| CONTEXTS
    end

    subgraph "扩展层"
        PLUGINS[插件市场 /plugins] --> SKILLS
    end
```

## 目录结构

```
.claude/
├── agents/          # 10 个专业代理定义
│   ├── architect.md
│   ├── build-error-resolver.md
│   ├── code-reviewer.md
│   ├── database-reviewer.md
│   ├── doc-updater.md
│   ├── e2e-runner.md
│   ├── planner.md
│   ├── refactor-cleaner.md
│   ├── security-reviewer.md
│   └── tdd-guide.md
│
├── commands/        # 17 个斜杠命令
│   ├── analyze-project.md
│   ├── build-fix.md
│   ├── checkpoint.md
│   ├── code-review.md
│   ├── e2e.md
│   ├── eval.md
│   ├── learn.md
│   ├── orchestrate.md
│   ├── plan.md
│   ├── refactor-clean.md
│   ├── setup-pm.md
│   ├── tdd.md
│   ├── test-coverage.md
│   ├── update-codemaps.md
│   ├── update-docs.md
│   └── verify.md
│
├── contexts/        # 3 种操作模式
│   ├── dev.md
│   ├── review.md
│   └── research.md
│
├── hooks/           # 生命周期钩子配置
│   └── hooks.json
│
├── plugins/         # 插件市场文档
│   └── README.md
│
├── rules/           # 7 个始终加载的规则
│   ├── agents.md
│   ├── coding-style.md
│   ├── git-workflow.md
│   ├── hooks.md
│   ├── patterns.md
│   ├── performance.md
│   ├── security.md
│   └── testing.md
│
└── skills/          # 14 个技能模块
    ├── backend-patterns/
    ├── clickhouse-io/
    ├── coding-standards/
    ├── continuous-learning/
    ├── continuous-learning-v2/
    ├── eval-harness/
    ├── frontend-patterns/
    ├── iterative-retrieval/
    ├── postgres-patterns/
    ├── project-guidelines-example/
    ├── security-review/
    ├── strategic-compact/
    ├── tdd-workflow/
    └── verification-loop/
```

## 组件关系图

```mermaid
flowchart LR
    subgraph "入口"
        CMD["/命令"] --> |触发| AGT[代理]
        CTX[模式] --> |配置| AGT
    end

    subgraph "执行"
        AGT --> |调用| SKL[技能]
        AGT --> |遵循| RUL[规则]
    end

    subgraph "自动化"
        HK[钩子] --> |Pre| CMD
        HK --> |Post| SKL
    end
```

## 核心组件说明

### 1. 代理 (Agents)
专业化的 AI 代理，每个代理专注于特定领域的任务执行。通过 Task 工具调用。

| 类别 | 代理 | 职责 |
|------|------|------|
| 规划类 | planner, architect | 任务规划、架构设计 |
| 开发类 | tdd-guide, e2e-runner | 测试驱动开发、E2E测试 |
| 质量类 | code-reviewer, security-reviewer | 代码评审、安全审计 |
| 维护类 | build-error-resolver, refactor-cleaner | 构建修复、重构清理 |
| 文档类 | doc-updater | 文档生成与更新 |
| 数据类 | database-reviewer | 数据库设计评审 |

### 2. 命令 (Commands)
用户可直接调用的斜杠命令，通常会委托给相应的代理执行。

| 类别 | 命令 | 用途 |
|------|------|------|
| 规划类 | /plan, /orchestrate | 任务规划、多代理编排 |
| 开发类 | /tdd, /e2e | 测试驱动开发、端到端测试 |
| 质量类 | /code-review, /verify | 代码评审、验证 |
| 维护类 | /build-fix, /refactor-clean | 构建修复、重构 |
| 项目类 | /setup-pm, /checkpoint | 包管理器配置、检查点 |
| 文档类 | /update-docs, /update-codemaps | 文档更新 |
| 学习类 | /learn, /eval | 模式提取、评估验证 |

### 3. 技能 (Skills)
可复用的知识模块，提供特定领域的最佳实践和工作流程。

| 类别 | 技能 | 用途 |
|------|------|------|
| 开发模式 | backend-patterns, frontend-patterns | 前后端开发模式 |
| 数据库 | postgres-patterns, clickhouse-io | 数据库最佳实践 |
| 测试 | tdd-workflow, verification-loop | 测试驱动开发流程 |
| 安全 | security-review | 安全检查清单 |
| 学习 | continuous-learning, continuous-learning-v2 | 会话学习系统 |
| 工具 | iterative-retrieval, strategic-compact | 上下文管理工具 |
| 评估 | eval-harness | 评估驱动开发框架 |

### 4. 规则 (Rules)
始终自动加载的指导文件，确保一致的开发标准。

| 规则 | 强制要求 |
|------|----------|
| coding-style | 不可变性、小文件、错误处理 |
| security | 无硬编码密钥、输入验证、SQL注入防护 |
| testing | 80%覆盖率、TDD工作流 |
| git-workflow | 提交消息格式、PR流程 |
| performance | 模型选择策略、上下文管理 |
| hooks | 钩子系统使用规范 |
| patterns | 通用代码模式 |
| agents | 代理调用规范 |

### 5. 模式 (Contexts)
定义不同操作场景下的行为模式。

| 模式 | 焦点 | 行为特征 |
|------|------|----------|
| dev | 实现 | 先写代码后解释，追求可用 |
| review | 质量 | 按严重程度排序问题，提供修复建议 |
| research | 理解 | 广泛阅读，不急于写代码 |

### 6. 钩子 (Hooks)
生命周期事件处理器，实现自动化工作流。

| 钩子类型 | 触发时机 | 用途 |
|----------|----------|------|
| PreToolUse | 工具调用前 | 验证、阻止、提醒 |
| PostToolUse | 工具调用后 | 格式化、检查、通知 |
| SessionStart | 会话开始 | 加载上下文、检测环境 |
| SessionEnd | 会话结束 | 持久化状态、提取模式 |
| PreCompact | 压缩前 | 保存重要状态 |
| Stop | 响应结束 | 最终验证 |

## 数据流图

```mermaid
sequenceDiagram
    participant U as 用户
    participant C as 命令
    participant H as 钩子
    participant A as 代理
    participant S as 技能
    participant R as 规则

    U->>C: /plan 实现新功能
    H->>C: PreToolUse 检查
    C->>A: 调用 planner 代理
    A->>R: 加载规则约束
    A->>S: 调用相关技能
    S-->>A: 返回最佳实践
    A-->>C: 返回执行计划
    H->>C: PostToolUse 处理
    C-->>U: 显示规划结果
```

## 典型工作流

### 新功能开发流程

```mermaid
graph LR
    A[/plan] --> B[architect 代理]
    B --> C[/checkpoint]
    C --> D[/tdd]
    D --> E[tdd-guide 代理]
    E --> F[/e2e]
    F --> G[/code-review]
    G --> H[/verify]
    H --> I[/update-docs]
```

### Bug 修复流程

```mermaid
graph LR
    A[/checkpoint] --> B[research 模式]
    B --> C[定位问题]
    C --> D[/tdd]
    D --> E[/verify]
    E --> F[/checkpoint verify]
```

## 相关文档

- [代理文档](./AGENTS.md) - 10个专业代理的详细说明
- [命令文档](./COMMANDS.md) - 17个斜杠命令的使用指南
- [技能文档](./SKILLS.md) - 14个技能模块的激活条件
- [钩子文档](./HOOKS.md) - 生命周期钩子配置详解
- [规则文档](./RULES.md) - 始终加载规则的执行机制
- [模式文档](./CONTEXTS.md) - 3种操作模式的切换指南
- [使用指南](../USAGE_GUIDE.md) - 完整的中文使用教程
