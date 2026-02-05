# 操作模式文档

**最后更新:** 2026-02-05
**文件位置:** `.claude/contexts/`

## 概述

操作模式定义了 Claude Code 在不同场景下的行为方式。每种模式有不同的焦点、优先级和工具偏好，用户可以通过切换模式来适配当前的工作场景。

## 模式架构

```mermaid
graph TB
    subgraph "开发模式 dev"
        D1[写代码优先]
        D2[追求可用]
        D3[运行测试]
        D4[原子提交]
    end

    subgraph "评审模式 review"
        R1[彻底阅读]
        R2[按严重程度排序]
        R3[提供修复建议]
        R4[检查安全]
    end

    subgraph "研究模式 research"
        RS1[广泛阅读]
        RS2[提问澄清]
        RS3[边记录边分析]
        RS4[理解后再行动]
    end
```

## 模式详情

### 1. dev (开发模式)

**文件:** `.claude/contexts/dev.md`

**焦点:** 实现、编码、构建功能

**行为特征:**
- 先写代码，后解释
- 偏好可用解决方案而非完美方案
- 修改后运行测试
- 保持提交原子性

**优先级:**
1. 让它能工作
2. 让它正确
3. 让它整洁

**偏好工具:**
- Edit, Write - 代码修改
- Bash - 运行测试/构建
- Grep, Glob - 查找代码

**适用场景:**
- 实现新功能
- 修复 Bug
- 编写代码
- 日常开发工作

**切换方式:**
```
切换到 dev 模式
```

---

### 2. review (评审模式)

**文件:** `.claude/contexts/review.md`

**焦点:** PR 评审、代码分析、质量检查

**行为特征:**
- 评论前彻底阅读
- 按严重程度排序问题 (critical > high > medium > low)
- 提供修复建议，不只是指出问题
- 检查安全漏洞

**评审清单:**
- [ ] 逻辑错误
- [ ] 边界情况
- [ ] 错误处理
- [ ] 安全 (注入、认证、密钥)
- [ ] 性能
- [ ] 可读性
- [ ] 测试覆盖

**输出格式:**
按文件分组发现，严重程度优先

```markdown
## file.ts

### CRITICAL
- [问题] - [修复建议]

### HIGH
- [问题] - [修复建议]

### MEDIUM
- [问题] - [修复建议]
```

**适用场景:**
- PR 代码审查
- 安全审计
- 代码质量检查
- 技术债务评估

**切换方式:**
```
切换到 review 模式
```

---

### 3. research (研究模式)

**文件:** `.claude/contexts/research.md`

**焦点:** 探索、调查、学习

**行为特征:**
- 下结论前广泛阅读
- 提出澄清问题
- 边分析边记录
- 理解清晰前不写代码

**研究流程:**
```mermaid
graph LR
    A[理解问题] --> B[探索代码/文档]
    B --> C[形成假设]
    C --> D[证据验证]
    D --> E[总结发现]
```

**偏好工具:**
- Read - 理解代码
- Grep, Glob - 查找模式
- WebSearch, WebFetch - 外部文档
- Task + Explore 代理 - 代码库问题

**输出格式:**
先发现，后建议

**适用场景:**
- 接手新项目
- 技术调研
- 了解代码库
- 问题诊断

**切换方式:**
```
切换到 research 模式
```

---

## 模式切换流程

```mermaid
stateDiagram-v2
    [*] --> dev: 默认

    dev --> review: 代码写完后
    dev --> research: 需要理解时

    review --> dev: 修复问题
    review --> research: 深入调查

    research --> dev: 理解后实现
    research --> review: 评估代码
```

## 模式使用指南

### 典型工作流中的模式切换

#### Bug 修复流程

```mermaid
graph LR
    A[research<br/>定位问题] --> B[dev<br/>实现修复]
    B --> C[review<br/>检查修复]
```

**步骤:**
1. 切换到 research 模式，分析 bug 原因
2. 切换到 dev 模式，实现修复
3. 切换到 review 模式，评审修复代码

---

#### 新功能开发流程

```mermaid
graph LR
    A[research<br/>理解需求] --> B[dev<br/>实现功能]
    B --> C[review<br/>代码评审]
```

**步骤:**
1. 切换到 research 模式，理解需求和现有代码
2. 切换到 dev 模式，实现功能
3. 切换到 review 模式，进行代码评审

---

#### 项目接手流程

```mermaid
graph LR
    A[research<br/>探索代码库] --> B[research<br/>生成文档]
    B --> C[dev<br/>开始开发]
```

**步骤:**
1. 保持 research 模式，探索项目结构
2. 使用 `/update-codemaps` 和 `/learn` 记录发现
3. 理解充分后切换到 dev 模式

---

### 模式与命令的配合

| 场景 | 推荐模式 | 推荐命令 |
|------|----------|----------|
| 修复 Bug | research -> dev | /checkpoint, /tdd, /verify |
| 需求修改 | dev | /plan, /tdd, /code-review |
| 重构代码 | dev | /refactor-clean, /verify |
| 梳理代码 | research | /update-codemaps, /learn |
| 代码评审 | review | /code-review, /verify |
| 安全审计 | review | security-reviewer 代理 |
| 新项目 | research -> dev | /setup-pm, /plan |

---

### 模式与代理的配合

| 模式 | 常用代理 |
|------|----------|
| dev | tdd-guide, build-error-resolver |
| review | code-reviewer, security-reviewer |
| research | architect, doc-updater |

---

## 模式行为对比

| 维度 | dev | review | research |
|------|-----|--------|----------|
| 行动速度 | 快 | 中 | 慢 |
| 代码输出 | 多 | 建议 | 无/少 |
| 阅读深度 | 按需 | 深入 | 广泛 |
| 提问频率 | 低 | 中 | 高 |
| 文档输出 | 少 | 报告 | 多 |

---

## 自定义模式

在 `.claude/contexts/` 下创建 `.md` 文件添加自定义模式:

```markdown
# 我的模式

Mode: 模式名称
Focus: 焦点描述

## 行为
- 行为特征 1
- 行为特征 2

## 优先级
1. 优先级 1
2. 优先级 2

## 偏好工具
- 工具 1 - 用途
- 工具 2 - 用途

## 输出格式
描述输出方式
```

### 示例: 调试模式

```markdown
# 调试模式

Mode: 调试
Focus: 问题诊断、根因分析

## 行为
- 系统性地隔离问题
- 验证假设
- 记录每一步测试

## 优先级
1. 复现问题
2. 定位根因
3. 验证修复

## 偏好工具
- Bash - 运行调试命令
- Read - 查看日志
- Grep - 搜索相关代码
```

---

## 相关链接

- [命令文档](./COMMANDS.md) - 各模式下推荐的命令
- [代理文档](./AGENTS.md) - 各模式下常用的代理
- [使用指南](../USAGE_GUIDE.md) - 完整使用教程
