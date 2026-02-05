# 命令系统文档

**最后更新:** 2026-02-05
**文件位置:** `.claude/commands/`

## 概述

斜杠命令是用户与 Claude Code 交互的主要接口。每个命令封装了特定的工作流程，通常会委托给相应的代理执行。

## 命令架构

```mermaid
graph TB
    subgraph "规划命令"
        plan[/plan]
        orchestrate[/orchestrate]
        analyze[/analyze-project]
    end

    subgraph "开发命令"
        tdd[/tdd]
        e2e[/e2e]
        setup[/setup-pm]
    end

    subgraph "质量命令"
        review[/code-review]
        verify[/verify]
        coverage[/test-coverage]
    end

    subgraph "维护命令"
        build[/build-fix]
        refactor[/refactor-clean]
        checkpoint[/checkpoint]
    end

    subgraph "文档命令"
        docs[/update-docs]
        codemaps[/update-codemaps]
        learn[/learn]
    end

    subgraph "评估命令"
        eval[/eval]
    end

    plan --> tdd
    tdd --> review
    review --> verify
    build --> tdd
    refactor --> verify
```

## 命令详情

### 规划类命令

#### /plan

**文件:** `.claude/commands/plan.md`

**用途:** 创建任务实现计划

**委托代理:** planner

**使用格式:**
```
/plan 实现 [功能名]:
- 功能描述: [详细说明]
- 用户故事: 作为[角色]，我希望[功能]，以便[价值]
- 验收标准: [具体标准]
```

**输出:**
- 分阶段实现计划
- 任务分解
- 风险评估
- 依赖项列表

---

#### /orchestrate

**文件:** `.claude/commands/orchestrate.md`

**用途:** 编排多代理协作工作流

**使用场景:**
- 复杂任务需要多个代理协作
- 自动化多步骤流程

**使用格式:**
```
/orchestrate [工作流描述]
```

---

#### /analyze-project

**文件:** `.claude/commands/analyze-project.md`

**用途:** 分析新项目并生成架构文档

**执行步骤:**
1. 生成代码结构图
2. 渐进式探索代码库
3. 架构分析
4. 提取模式
5. 生成架构文档

---

### 开发类命令

#### /tdd

**文件:** `.claude/commands/tdd.md`

**用途:** 测试驱动开发工作流

**委托代理:** tdd-guide

**工作流:**
```mermaid
graph LR
    A[写测试] --> B[运行-失败]
    B --> C[写实现]
    C --> D[运行-通过]
    D --> E[重构]
    E --> F[检查覆盖率]
```

**使用格式:**
```
/tdd 实现 [功能描述]
```

---

#### /e2e

**文件:** `.claude/commands/e2e.md`

**用途:** 端到端测试

**委托代理:** e2e-runner

**使用格式:**
```
/e2e 为 [功能] 添加端到端测试
```

---

#### /setup-pm

**文件:** `.claude/commands/setup-pm.md`

**用途:** 配置包管理器

**检测顺序:**
1. 检测现有 lock 文件
2. 询问用户偏好
3. 配置 Claude Code 设置

**支持的包管理器:**
- npm
- pnpm
- yarn
- bun

---

### 质量类命令

#### /code-review

**文件:** `.claude/commands/code-review.md`

**用途:** 代码质量评审

**委托代理:** code-reviewer

**检查维度:**
- 逻辑错误
- 边界情况
- 错误处理
- 安全漏洞
- 性能问题
- 可读性

---

#### /verify

**文件:** `.claude/commands/verify.md`

**用途:** 完整验证流程

**验证阶段:**
1. 构建验证 - `npm run build`
2. 类型检查 - `tsc --noEmit`
3. Lint 检查 - `npm run lint`
4. 测试套件 - `npm test --coverage`
5. 安全扫描 - 检查硬编码密钥
6. Diff 审查 - 检查改动

**输出格式:**
```
VERIFICATION REPORT
==================

Build:     [PASS/FAIL]
Types:     [PASS/FAIL] (X errors)
Lint:      [PASS/FAIL] (X warnings)
Tests:     [PASS/FAIL] (X/Y passed, Z% coverage)
Security:  [PASS/FAIL] (X issues)
Diff:      [X files changed]

Overall:   [READY/NOT READY] for PR
```

---

#### /test-coverage

**文件:** `.claude/commands/test-coverage.md`

**用途:** 检查测试覆盖率

**目标:** 80% 最低覆盖率

---

### 维护类命令

#### /build-fix

**文件:** `.claude/commands/build-fix.md`

**用途:** 修复构建错误

**委托代理:** build-error-resolver

**处理流程:**
1. 运行构建
2. 解析错误信息
3. 定位问题
4. 修复代码
5. 重新构建验证

---

#### /refactor-clean

**文件:** `.claude/commands/refactor-clean.md`

**用途:** 重构和清理代码

**委托代理:** refactor-cleaner

**清理目标:**
- 死代码
- 重复代码
- 过长函数
- 深度嵌套
- 未使用导入

---

#### /checkpoint

**文件:** `.claude/commands/checkpoint.md`

**用途:** 代码状态检查点管理

**操作:**
```
/checkpoint create "检查点名称"   # 创建检查点
/checkpoint list                  # 列出检查点
/checkpoint verify "检查点名称"   # 对比当前状态
/checkpoint restore "检查点名称"  # 恢复到检查点
```

**使用场景:**
- 重大修改前创建备份
- 比较修改范围
- 回滚错误改动

---

### 文档类命令

#### /update-docs

**文件:** `.claude/commands/update-docs.md`

**用途:** 更新项目文档

**委托代理:** doc-updater

**更新内容:**
- README.md
- API 文档
- 架构文档
- 使用指南

---

#### /update-codemaps

**文件:** `.claude/commands/update-codemaps.md`

**用途:** 生成代码结构图

**输出:**
- 目录结构
- 模块依赖图
- 入口文件识别

---

#### /learn

**文件:** `.claude/commands/learn.md`

**用途:** 从会话中提取可复用模式

**关联技能:** continuous-learning

**提取内容:**
- 错误解决模式
- 用户纠正
- 调试技巧
- 项目约定

---

### 评估类命令

#### /eval

**文件:** `.claude/commands/eval.md`

**用途:** 评估驱动开发

**关联技能:** eval-harness

**操作:**
```
/eval define [功能名]   # 定义评估标准
/eval check [功能名]    # 运行评估
/eval report [功能名]   # 生成评估报告
```

---

## 命令组合模式

### Bug 修复流程

```mermaid
graph LR
    A[/checkpoint create] --> B[research 模式]
    B --> C[定位问题]
    C --> D[/tdd]
    D --> E[/verify]
    E --> F[/checkpoint verify]
```

**命令序列:**
```
/checkpoint create "before-bugfix"
切换到 research 模式
/tdd 修复 [bug描述]
/verify
/checkpoint verify "before-bugfix"
```

### 新功能开发流程

```mermaid
graph LR
    A[/plan] --> B[/checkpoint create]
    B --> C[/tdd]
    C --> D[/e2e]
    D --> E[/code-review]
    E --> F[/verify]
    F --> G[/update-docs]
```

**命令序列:**
```
/plan 实现新功能 [功能名]
/checkpoint create "before-feature"
/tdd 实现 [功能名]
/e2e 添加测试
/code-review
/verify
/update-docs
```

### 重构流程

```mermaid
graph LR
    A[/checkpoint create] --> B[/refactor-clean]
    B --> C[/verify]
    C --> D[/code-review]
    D --> E[/checkpoint verify]
```

**命令序列:**
```
/checkpoint create "before-refactor"
/refactor-clean
/verify
/code-review
/checkpoint verify "before-refactor"
```

### 项目分析流程

```mermaid
graph LR
    A[research 模式] --> B[/update-codemaps]
    B --> C[/analyze-project]
    C --> D[/learn]
    D --> E[doc-updater 代理]
```

## 命令与代理映射

| 命令 | 主要代理 | 辅助代理 |
|------|----------|----------|
| /plan | planner | architect |
| /tdd | tdd-guide | - |
| /e2e | e2e-runner | - |
| /code-review | code-reviewer | security-reviewer |
| /build-fix | build-error-resolver | - |
| /refactor-clean | refactor-cleaner | - |
| /update-docs | doc-updater | - |

## 自定义命令

在 `~/.claude/commands/` 下创建 `.md` 文件即可添加自定义命令：

```markdown
# /my-command

## 任务目标
[描述目标]

## 执行步骤
1. [步骤1]
2. [步骤2]
3. [步骤3]

## 注意事项
- [注意1]
- [注意2]
```

## 相关链接

- [代理文档](./AGENTS.md) - 命令委托的代理详情
- [规则文档](./RULES.md) - 命令执行遵循的规则
- [使用指南](../USAGE_GUIDE.md) - 完整使用教程
