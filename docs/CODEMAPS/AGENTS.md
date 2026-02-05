# 代理系统文档

**最后更新:** 2026-02-05
**文件位置:** `.claude/agents/`

## 概述

代理是专业化的 AI 助手，每个代理专注于特定领域的任务。通过 Task 工具调用，代理可以独立执行复杂任务或作为多代理工作流的一部分协同工作。

## 代理架构

```mermaid
graph TB
    subgraph "规划层"
        P[planner<br/>任务规划]
        A[architect<br/>架构设计]
    end

    subgraph "开发层"
        TDD[tdd-guide<br/>测试驱动开发]
        E2E[e2e-runner<br/>端到端测试]
    end

    subgraph "质量层"
        CR[code-reviewer<br/>代码评审]
        SR[security-reviewer<br/>安全审计]
        DB[database-reviewer<br/>数据库评审]
    end

    subgraph "维护层"
        BER[build-error-resolver<br/>构建修复]
        RC[refactor-cleaner<br/>重构清理]
    end

    subgraph "文档层"
        DU[doc-updater<br/>文档更新]
    end

    P --> TDD
    A --> TDD
    TDD --> E2E
    TDD --> CR
    CR --> SR
    BER --> TDD
```

## 代理详情

### 1. planner (规划代理)

**文件:** `.claude/agents/planner.md`

**职责:** 将复杂任务分解为可执行的步骤和阶段

**适用场景:**
- 复杂功能开发
- 大规模重构
- 多阶段项目规划

**输出格式:**
```markdown
## 实现计划: [功能名]

### 阶段 1: [阶段名]
- [ ] 任务 1
- [ ] 任务 2

### 阶段 2: [阶段名]
- [ ] 任务 3
- [ ] 任务 4

### 风险评估
- 风险 1: [描述] - 缓解措施: [措施]

### 依赖项
- [依赖列表]
```

**调用方式:**
```
请用 planner 代理规划这个功能的实现方案
```

---

### 2. architect (架构代理)

**文件:** `.claude/agents/architect.md`

**职责:** 系统架构设计和技术决策

**适用场景:**
- 新系统设计
- 架构评审
- 技术选型
- 性能瓶颈分析

**能力:**
- 设计系统架构图
- 分析模块依赖关系
- 评估技术方案权衡
- 识别架构反模式

**调用方式:**
```
请用 architect 代理设计 [系统/模块] 的架构
```

---

### 3. tdd-guide (TDD 指导代理)

**文件:** `.claude/agents/tdd-guide.md`

**职责:** 强制执行测试驱动开发工作流

**工作流程:**
```mermaid
graph LR
    A[用户故事] --> B[测试用例]
    B --> C[运行测试<br/>RED]
    C --> D[最小实现]
    D --> E[运行测试<br/>GREEN]
    E --> F[重构<br/>IMPROVE]
    F --> G[覆盖率检查]
```

**强制要求:**
- 先写测试，后写实现
- 测试必须先失败
- 实现通过后才能重构
- 最低 80% 覆盖率

**调用方式:**
```
/tdd 实现 [功能描述]
```

---

### 4. code-reviewer (代码评审代理)

**文件:** `.claude/agents/code-reviewer.md`

**职责:** 代码质量审查和改进建议

**检查维度:**
- 逻辑错误
- 边界情况
- 错误处理
- 安全漏洞
- 性能问题
- 可读性
- 测试覆盖

**输出格式:**
```markdown
## 代码评审报告

### CRITICAL (必须修复)
- [问题描述] - [修复建议]

### HIGH (强烈建议修复)
- [问题描述] - [修复建议]

### MEDIUM (建议修复)
- [问题描述] - [修复建议]

### LOW (可选优化)
- [问题描述] - [修复建议]
```

**调用方式:**
```
/code-review
```

---

### 5. security-reviewer (安全审计代理)

**文件:** `.claude/agents/security-reviewer.md`

**职责:** 安全漏洞检测和修复建议

**检查清单:**
- [ ] 硬编码密钥/密码
- [ ] SQL 注入漏洞
- [ ] XSS 攻击向量
- [ ] CSRF 保护
- [ ] 认证/授权问题
- [ ] 敏感数据暴露
- [ ] 输入验证缺失
- [ ] 错误信息泄露

**调用方式:**
```
请用 security-reviewer 代理进行安全审计
```

---

### 6. build-error-resolver (构建错误解决代理)

**文件:** `.claude/agents/build-error-resolver.md`

**职责:** 诊断和修复构建错误

**处理流程:**
1. 解析错误信息
2. 定位问题文件
3. 分析根本原因
4. 提供修复方案
5. 验证修复结果

**支持的错误类型:**
- TypeScript 类型错误
- 模块导入错误
- 依赖版本冲突
- 配置文件错误
- 环境变量缺失

**调用方式:**
```
/build-fix
```

---

### 7. e2e-runner (E2E 测试代理)

**文件:** `.claude/agents/e2e-runner.md`

**职责:** 端到端测试设计和执行

**工具:** Playwright

**测试模式:**
```typescript
test('用户完整流程', async ({ page }) => {
  // 1. 导航
  await page.goto('/')

  // 2. 交互
  await page.click('button')

  // 3. 断言
  await expect(page.locator('h1')).toContainText('预期内容')
})
```

**调用方式:**
```
/e2e 为 [功能] 添加端到端测试
```

---

### 8. refactor-cleaner (重构清理代理)

**文件:** `.claude/agents/refactor-cleaner.md`

**职责:** 代码重构和死代码清理

**清理目标:**
- 未使用的导入
- 未调用的函数
- 重复代码
- 过长函数
- 深度嵌套
- 魔法数字

**重构原则:**
- 小步重构
- 保持测试通过
- 不改变外部行为

**调用方式:**
```
/refactor-clean
```

---

### 9. database-reviewer (数据库评审代理)

**文件:** `.claude/agents/database-reviewer.md`

**职责:** 数据库设计评审和查询优化

**评审维度:**
- 表结构设计
- 索引策略
- 查询性能
- 数据完整性
- 安全性(RLS)

**支持的数据库:**
- PostgreSQL (Supabase)
- ClickHouse

**调用方式:**
```
请用 database-reviewer 代理评审数据库设计
```

---

### 10. doc-updater (文档更新代理)

**文件:** `.claude/agents/doc-updater.md`

**职责:** 技术文档生成和维护

**文档类型:**
- 架构文档
- API 文档
- 用户手册
- 代码注释
- README

**调用方式:**
```
请用 doc-updater 代理生成/更新 [文档类型]
```

---

## 代理调用规范

### 自动调用场景

根据 `rules/agents.md` 的规定，以下场景应自动调用相应代理：

| 场景 | 自动调用代理 |
|------|--------------|
| 复杂功能请求 | planner |
| 代码刚写完/修改 | code-reviewer |
| Bug 修复或新功能 | tdd-guide |
| 架构决策 | architect |

### 并行执行

对于独立操作，应并行调用多个代理：

```markdown
# 推荐: 并行执行
同时启动 3 个代理:
1. security-reviewer: 分析 auth.ts
2. code-reviewer: 检查 utils.ts
3. database-reviewer: 评审 schema.sql

# 不推荐: 顺序执行
先代理1，然后代理2，最后代理3
```

### 多视角分析

对于复杂问题，使用多个子代理从不同角度分析：

- 事实核查员
- 高级工程师
- 安全专家
- 一致性审查员
- 冗余检查员

## 代理协作模式

### 功能开发流程

```mermaid
sequenceDiagram
    participant U as 用户
    participant P as planner
    participant A as architect
    participant T as tdd-guide
    participant C as code-reviewer
    participant S as security-reviewer

    U->>P: 功能需求
    P->>A: 架构设计请求
    A-->>P: 架构方案
    P-->>U: 实现计划
    U->>T: 开始开发
    T-->>U: 测试和代码
    U->>C: 代码评审
    C-->>U: 评审报告
    U->>S: 安全检查
    S-->>U: 安全报告
```

### 问题修复流程

```mermaid
sequenceDiagram
    participant U as 用户
    participant B as build-error-resolver
    participant T as tdd-guide
    participant C as code-reviewer

    U->>B: 构建错误
    B-->>U: 诊断和修复
    U->>T: 添加测试
    T-->>U: 测试用例
    U->>C: 验证修复
    C-->>U: 确认通过
```

## 相关链接

- [命令文档](./COMMANDS.md) - 触发代理的斜杠命令
- [规则文档](./RULES.md) - agents.md 规则详情
- [钩子文档](./HOOKS.md) - 代理调用的自动化
