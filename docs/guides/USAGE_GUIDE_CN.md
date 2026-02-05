# Everything Claude Code 使用指南

本文档介绍如何在不同的应用场景下使用 Claude Code 的命令、代理和技能组合，帮助你高效完成各类开发任务。

---

## 目录

1. [快速参考卡](#快速参考卡)
2. [场景一：修复 Bug](#场景一修复-bug)
3. [场景二：根据需求修改代码](#场景二根据需求修改代码)
4. [场景三：重构代码](#场景三重构代码)
5. [场景四：梳理项目代码](#场景四梳理项目代码)
6. [场景五：创建新项目](#场景五创建新项目)
7. [场景六：开发新功能](#场景六开发新功能)
8. [场景七：代码评审与安全审计](#场景七代码评审与安全审计)
9. [场景八：性能优化](#场景八性能优化)
10. [场景九：数据库相关开发](#场景九数据库相关开发)
11. [场景十：文档编写与维护](#场景十文档编写与维护)
12. [场景十一：接手新项目](#场景十一接手新项目)
13. [场景十二：AI/机器学习项目](#场景十二ai机器学习项目)
14. [工具速查表](#工具速查表)
15. [常见问题](#常见问题)

---

## 快速参考卡

| 场景 | 推荐命令组合 |
|------|-------------|
| 修复 Bug | `/checkpoint` → 定位问题 → `/tdd` → `/verify` |
| 需求修改 | `/plan` → `/tdd` → `/code-review` → `/verify` |
| 重构代码 | `/refactor-clean` → `/verify` → `/code-review` |
| 梳理代码 | `research 模式` → `/update-codemaps` → `architect 代理` |
| 新项目 | `/setup-pm` → `/plan` → `architect 代理` → `/tdd` |
| 新功能 | `/plan` → `architect 代理` → `/tdd` → `/e2e` → `/verify` |
| 代码评审 | `review 模式` → `/code-review` → `security-reviewer` |
| 性能优化 | `architect 代理` → `/plan` → `/verify` |
| 数据库开发 | `database-reviewer` → `/plan` → `/tdd` |
| 文档编写 | `doc-updater` → `/update-docs` → `/update-codemaps` |

---

## 场景一：修复 Bug

### 适用情况
- 生产环境报错
- 用户反馈的问题
- 测试发现的缺陷

### 命令流程

```bash
# 第1步：创建检查点（方便回滚）
/checkpoint create "before-bugfix-xxx"

# 第2步：切换到研究模式，定位问题
切换到 research 模式
请帮我分析这个 bug 的原因：[描述问题]

# 第3步：使用 TDD 修复（先写测试复现 bug）
/tdd 修复 [bug描述]，先写测试复现问题

# 第4步：验证修复
/verify

# 第5步：对比检查点，确认只修改了必要的代码
/checkpoint verify "before-bugfix-xxx"
```

### 涉及文件
```
commands/
  ├── checkpoint.md    # 检查点管理
  ├── tdd.md           # 测试驱动修复
  └── verify.md        # 验证流程

contexts/
  └── research.md      # 研究模式

agents/
  └── tdd-guide.md     # TDD 指导
```

### 关键原则
- **先创建检查点**：修复前必须备份
- **先写测试复现**：确保理解问题
- **最小化修改**：只改必要的代码
- **验证回归**：确保不引入新问题

---

## 场景二：根据需求修改代码

### 适用情况
- 产品提出的功能调整
- 优化现有功能
- 修改业务逻辑

### 命令流程

```bash
# 第1步：规划修改方案
/plan 根据需求修改 [功能描述]：
- 需求内容：[详细需求]
- 影响范围：[涉及模块]
- 预期结果：[期望效果]

# 第2步：确认方案后，创建检查点
/checkpoint create "before-feature-change"

# 第3步：测试驱动开发
/tdd 实现需求变更

# 第4步：代码评审
/code-review

# 第5步：完整验证
/verify

# 第6步：检查点对比
/checkpoint verify "before-feature-change"
```

### 涉及文件
```
commands/
  ├── plan.md          # 方案规划
  ├── checkpoint.md    # 检查点
  ├── tdd.md           # TDD
  ├── code-review.md   # 代码评审
  └── verify.md        # 验证

agents/
  ├── planner.md       # 规划代理
  └── code-reviewer.md # 评审代理
```

### 关键原则
- **先规划后执行**：明确影响范围
- **测试先行**：确保改动可验证
- **代码评审**：确保代码质量

---

## 场景三：重构代码

### 适用情况
- 代码结构混乱
- 存在大量重复代码
- 技术债务清理
- 死代码清理

### 命令流程

```bash
# 第1步：创建检查点
/checkpoint create "before-refactor"

# 第2步：使用重构清理命令
/refactor-clean

# 第3步：如果需要更大范围重构，先规划
/plan 重构 [模块名] 的代码结构：
- 当前问题：[描述问题]
- 重构目标：[期望结构]
- 约束条件：[不能改变的接口]

# 第4步：使用 architect 代理设计新架构
请用 architect 代理设计重构后的架构

# 第5步：测试验证
/verify

# 第6步：代码评审
/code-review

# 第7步：检查点对比
/checkpoint verify "before-refactor"
```

### 涉及文件
```
commands/
  ├── refactor-clean.md  # 重构清理
  ├── checkpoint.md      # 检查点
  ├── plan.md            # 规划
  ├── verify.md          # 验证
  └── code-review.md     # 评审

agents/
  ├── refactor-cleaner.md  # 重构代理
  └── architect.md         # 架构代理
```

### 关键原则
- **小步重构**：每次只改一点
- **保持测试通过**：重构不改变行为
- **检查点保护**：随时可以回滚

---

## 场景四：梳理项目代码

### 适用情况
- 接手陌生项目
- 了解项目架构
- 技术调研
- 编写技术文档

### 命令流程

```bash
# 第1步：切换到研究模式
切换到 research 模式

# 第2步：生成代码结构图
/update-codemaps

# 第3步：使用渐进式检索（避免上下文超限）
请使用 iterative-retrieval 技能分析项目：
1. 先列出目录结构
2. 识别入口文件
3. 分析核心模块

# 第4步：架构分析
请用 architect 代理分析项目架构

# 第5步：提取项目模式
/learn

# 第6步：生成文档
请用 doc-updater 代理生成架构文档
```

### 涉及文件
```
contexts/
  └── research.md         # 研究模式

commands/
  ├── update-codemaps.md  # 代码图
  └── learn.md            # 模式提取

skills/
  └── iterative-retrieval/
      └── SKILL.md        # 渐进式检索

agents/
  ├── architect.md        # 架构分析
  └── doc-updater.md      # 文档生成
```

### 关键原则
- **先整体后局部**：先看结构再看细节
- **分批加载**：避免上下文超限
- **边分析边记录**：及时生成文档

---

## 场景五：创建新项目

### 适用情况
- 从零开始新项目
- 初始化项目结构
- 技术栈选型

### 命令流程

```bash
# 第1步：配置包管理器
/setup-pm

# 第2步：规划项目结构
/plan 创建新项目 [项目名]：
- 项目类型：[Web应用/API服务/CLI工具/库]
- 技术栈：[语言/框架]
- 核心功能：[功能列表]

# 第3步：架构设计
请用 architect 代理设计项目架构，包含：
1. 目录结构
2. 模块划分
3. 技术选型理由

# 第4步：初始化项目结构
[根据架构设计创建文件]

# 第5步：配置开发环境
请帮我配置：
- 代码规范（ESLint/Prettier）
- 测试框架
- CI/CD 配置

# 第6步：创建检查点
/checkpoint create "project-init"

# 第7步：开始 TDD 开发核心功能
/tdd 实现 [第一个核心功能]
```

### 涉及文件
```
commands/
  ├── setup-pm.md      # 包管理器配置
  ├── plan.md          # 规划
  ├── checkpoint.md    # 检查点
  └── tdd.md           # TDD

agents/
  ├── planner.md       # 规划代理
  └── architect.md     # 架构代理

skills/
  ├── backend-patterns/
  │   └── SKILL.md     # 后端模式
  └── frontend-patterns/
      └── SKILL.md     # 前端模式
```

### 关键原则
- **架构先行**：先设计后编码
- **约定优于配置**：统一项目规范
- **早期建立测试习惯**：从第一行代码开始 TDD

---

## 场景六：开发新功能

### 适用情况
- 添加新功能模块
- 实现产品需求
- 功能扩展

### 命令流程

```bash
# 第1步：详细规划
/plan 实现新功能 [功能名]：
- 功能描述：[详细说明]
- 用户故事：作为[角色]，我希望[功能]，以便[价值]
- 验收标准：[具体标准]

# 第2步：架构设计（复杂功能）
请用 architect 代理设计功能架构

# 第3步：创建检查点
/checkpoint create "before-feature-xxx"

# 第4步：测试驱动开发
/tdd 实现 [功能名]

# 第5步：E2E 测试（如果是用户界面功能）
/e2e 为 [功能名] 添加端到端测试

# 第6步：代码评审
/code-review

# 第7步：安全检查（如果涉及敏感操作）
请用 security-reviewer 检查安全性

# 第8步：完整验证
/verify

# 第9步：更新文档
/update-docs
```

### 涉及文件
```
commands/
  ├── plan.md          # 规划
  ├── checkpoint.md    # 检查点
  ├── tdd.md           # TDD
  ├── e2e.md           # E2E 测试
  ├── code-review.md   # 代码评审
  ├── verify.md        # 验证
  └── update-docs.md   # 文档更新

agents/
  ├── planner.md           # 规划代理
  ├── architect.md         # 架构代理
  ├── tdd-guide.md         # TDD 代理
  ├── e2e-runner.md        # E2E 代理
  ├── code-reviewer.md     # 评审代理
  └── security-reviewer.md # 安全代理
```

### 关键原则
- **用户故事驱动**：明确功能价值
- **分层测试**：单元测试 + E2E 测试
- **安全优先**：敏感功能必须安全审计

---

## 场景七：代码评审与安全审计

### 适用情况
- PR 代码审查
- 安全漏洞排查
- 代码质量检查

### 命令流程

```bash
# 第1步：切换到评审模式
切换到 review 模式

# 第2步：常规代码评审
/code-review

# 第3步：安全审计（重点关注安全问题）
请用 security-reviewer 代理进行安全审计，重点检查：
1. 硬编码密钥
2. SQL 注入
3. XSS 漏洞
4. 认证授权问题
5. 敏感数据暴露

# 第4步：测试覆盖率检查
/test-coverage

# 第5步：验证
/verify
```

### 涉及文件
```
contexts/
  └── review.md           # 评审模式

commands/
  ├── code-review.md      # 代码评审
  ├── test-coverage.md    # 测试覆盖
  └── verify.md           # 验证

agents/
  ├── code-reviewer.md    # 评审代理
  └── security-reviewer.md # 安全代理

skills/
  └── security-review/
      └── SKILL.md        # 安全检查清单

rules/
  └── security.md         # 安全规则
```

### 关键原则
- **多角度审查**：功能 + 安全 + 性能
- **按严重程度排序**：优先修复高危问题
- **提供修复建议**：不只是指出问题

---

## 场景八：性能优化

### 适用情况
- 系统响应慢
- 资源消耗过高
- 性能测试不达标

### 命令流程

```bash
# 第1步：切换到研究模式，分析问题
切换到 research 模式

# 第2步：架构分析，找出瓶颈
请用 architect 代理分析系统性能瓶颈：
- 当前性能指标：[数据]
- 目标性能指标：[数据]
- 重点关注：[模块/接口]

# 第3步：规划优化方案
/plan 优化 [模块] 的性能：
- 当前问题：[描述]
- 优化目标：[指标]
- 约束条件：[限制]

# 第4步：创建检查点
/checkpoint create "before-optimization"

# 第5步：实施优化
[按方案执行优化]

# 第6步：验证优化效果
/verify

# 第7步：代码评审
/code-review

# 第8步：对比检查点
/checkpoint verify "before-optimization"
```

### 涉及文件
```
contexts/
  └── research.md      # 研究模式

commands/
  ├── plan.md          # 规划
  ├── checkpoint.md    # 检查点
  ├── verify.md        # 验证
  └── code-review.md   # 评审

agents/
  └── architect.md     # 架构分析

rules/
  └── performance.md   # 性能规则
```

### 常见优化方向
- **数据库**：索引、查询优化、连接池
- **缓存**：Redis、内存缓存、CDN
- **并发**：异步处理、线程池、批量操作
- **前端**：代码分割、懒加载、压缩

---

## 场景九：数据库相关开发

### 适用情况
- 数据库表设计
- SQL 优化
- 数据迁移
- ORM 使用

### 命令流程

```bash
# 第1步：数据库方案评审
请用 database-reviewer 代理评审数据库设计：
- 表结构：[描述]
- 查询场景：[主要查询]
- 数据量预估：[规模]

# 第2步：规划数据库变更
/plan 实现数据库变更：
- 变更内容：[新表/字段/索引]
- 迁移策略：[如何迁移]
- 回滚方案：[如何回滚]

# 第3步：创建检查点
/checkpoint create "before-db-change"

# 第4步：TDD 实现
/tdd 实现数据库相关功能

# 第5步：验证
/verify

# 第6步：代码评审
/code-review
```

### 涉及文件
```
commands/
  ├── plan.md          # 规划
  ├── checkpoint.md    # 检查点
  ├── tdd.md           # TDD
  ├── verify.md        # 验证
  └── code-review.md   # 评审

agents/
  └── database-reviewer.md  # 数据库代理

skills/
  ├── postgres-patterns/
  │   └── SKILL.md     # PostgreSQL 模式
  └── clickhouse-io/
      └── SKILL.md     # ClickHouse 模式
```

### 关键原则
- **迁移可回滚**：必须有回滚方案
- **索引优化**：避免全表扫描
- **N+1 问题**：注意 ORM 查询优化

---

## 场景十：文档编写与维护

### 适用情况
- 编写技术文档
- 更新 API 文档
- 生成代码结构图

### 命令流程

```bash
# 第1步：生成代码结构图
/update-codemaps

# 第2步：使用 doc-updater 代理生成文档
请用 doc-updater 代理生成/更新文档：
- 文档类型：[架构文档/API文档/用户手册]
- 目标读者：[开发者/用户]
- 重点内容：[具体要求]

# 第3步：同步更新文档
/update-docs

# 第4步：提取项目模式（丰富文档内容）
/learn
```

### 涉及文件
```
commands/
  ├── update-codemaps.md  # 代码图
  ├── update-docs.md      # 文档更新
  └── learn.md            # 模式提取

agents/
  └── doc-updater.md      # 文档代理
```

---

## 场景十一：接手新项目

### 适用情况
- 加入新团队
- 接手遗留项目
- 技术调研

### 命令流程

```bash
# 第1步：切换到研究模式
切换到 research 模式

# 第2步：生成代码结构图
/update-codemaps

# 第3步：渐进式探索（避免上下文超限）
请使用 iterative-retrieval 技能探索项目：

第1轮：目录结构和入口文件
第2轮：核心模块职责
第3轮：模块间依赖关系
第4轮：数据流向

# 第4步：架构分析
请用 architect 代理分析项目架构

# 第5步：提取项目模式和约定
/learn

# 第6步：生成架构文档
请用 doc-updater 代理生成架构文档，包含：
1. 项目概述
2. 技术栈
3. 目录结构
4. 架构设计
5. 核心模块
6. 数据流
7. 开发规范

# 第7步：代码评审（了解代码质量）
/code-review
```

### 涉及文件
```
contexts/
  └── research.md         # 研究模式

commands/
  ├── update-codemaps.md  # 代码图
  ├── learn.md            # 模式提取
  └── code-review.md      # 代码评审

skills/
  ├── iterative-retrieval/
  │   └── SKILL.md        # 渐进式检索
  └── strategic-compact/
      └── SKILL.md        # 上下文压缩

agents/
  ├── architect.md        # 架构分析
  └── doc-updater.md      # 文档生成
```

### 关键原则
- **先整体后局部**：先理解架构再看细节
- **分批加载**：大项目必须分批分析
- **边学边记**：及时生成文档

---

## 场景十二：AI/机器学习项目

### 适用情况
- 训练机器学习模型
- 模型优化
- 模型部署

### 命令流程

```bash
# 第1步：规划 AI 项目
/plan 实现 [AI功能]：
- 任务类型：[分类/检测/生成]
- 输入输出：[数据格式]
- 模型选择：[模型架构]
- 评估指标：[准确率/F1等]

# 第2步：架构设计
请用 architect 代理设计 ML 项目架构：
- 数据处理流程
- 模型训练流程
- 推理接口设计
- 模型版本管理

# 第3步：创建检查点
/checkpoint create "before-ml-dev"

# 第4步：TDD 开发
/tdd 实现 ML 功能：
- 数据加载测试
- 模型结构测试
- 训练流程测试
- 推理接口测试

# 第5步：验证
/verify

# 第6步：代码评审
/code-review

# 第7步：安全检查（模型加载、数据处理）
请用 security-reviewer 检查安全性
```

### 涉及文件
```
commands/
  ├── plan.md          # 规划
  ├── checkpoint.md    # 检查点
  ├── tdd.md           # TDD
  ├── verify.md        # 验证
  └── code-review.md   # 评审

agents/
  ├── planner.md       # 规划代理
  ├── architect.md     # 架构代理
  ├── tdd-guide.md     # TDD 代理
  └── security-reviewer.md # 安全代理

skills/
  └── tdd-workflow/
      └── SKILL.md     # TDD 工作流
```

---

## 工具速查表

### 命令列表

| 命令 | 用途 | 使用时机 |
|------|------|----------|
| `/plan` | 方案规划 | 开始任何复杂任务前 |
| `/tdd` | 测试驱动开发 | 写代码前 |
| `/code-review` | 代码评审 | 代码写完后 |
| `/verify` | 完整验证 | 提交代码前 |
| `/build-fix` | 修复构建错误 | 编译失败时 |
| `/checkpoint` | 检查点管理 | 重要操作前后 |
| `/refactor-clean` | 重构清理 | 清理技术债务 |
| `/e2e` | E2E 测试 | 用户流程测试 |
| `/learn` | 提取模式 | 学习项目约定 |
| `/update-codemaps` | 代码结构图 | 了解项目结构 |
| `/update-docs` | 更新文档 | 代码变更后 |
| `/setup-pm` | 包管理器配置 | 新项目初始化 |
| `/orchestrate` | 多代理编排 | 复杂工作流 |
| `/eval` | 评估验证 | 质量评估 |

### 代理列表

| 代理 | 用途 | 使用时机 |
|------|------|----------|
| `planner` | 任务规划 | 复杂功能规划 |
| `architect` | 架构设计 | 系统设计决策 |
| `tdd-guide` | TDD 指导 | 测试驱动开发 |
| `code-reviewer` | 代码评审 | 质量检查 |
| `security-reviewer` | 安全审计 | 安全敏感代码 |
| `build-error-resolver` | 构建修复 | 编译错误 |
| `e2e-runner` | E2E 测试 | 端到端测试 |
| `refactor-cleaner` | 重构清理 | 代码清理 |
| `database-reviewer` | 数据库评审 | 数据库相关 |
| `doc-updater` | 文档生成 | 文档编写 |

### 上下文模式

| 模式 | 用途 | 使用时机 |
|------|------|----------|
| `research` | 研究探索 | 理解代码、调研 |
| `dev` | 开发模式 | 写代码时 |
| `review` | 评审模式 | 代码审查 |

### 常用技能

| 技能 | 用途 | 使用时机 |
|------|------|----------|
| `iterative-retrieval` | 渐进式检索 | 大型代码库 |
| `strategic-compact` | 上下文压缩 | 上下文超限 |
| `tdd-workflow` | TDD 工作流 | 测试驱动 |
| `backend-patterns` | 后端模式 | 后端开发 |
| `frontend-patterns` | 前端模式 | 前端开发 |
| `postgres-patterns` | PostgreSQL | 数据库开发 |

---

## 常见问题

### Q1: 上下文超出 200K 怎么办？

```bash
# 方法1：使用渐进式检索
请使用 iterative-retrieval 技能分步分析

# 方法2：缩小范围
请只分析 src/core/ 目录

# 方法3：分步分析
先看目录结构，再逐个分析模块
```

### Q2: Claude 不会自动调用命令/代理怎么办？

命令和代理需要手动触发，不会自动执行。可以：
- 使用 `/orchestrate` 编排多个步骤
- 自定义命令（在 commands/ 下创建 .md 文件）

### Q3: 如何创建自定义命令？

在 `~/.claude/commands/` 下创建 `.md` 文件：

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

### Q4: Rules 和 Commands 的区别？

| 类型 | 加载方式 | 用途 |
|------|----------|------|
| Rules | 自动加载 | 始终生效的规则 |
| Commands | 手动触发 | 按需执行的流程 |

### Q5: 配置文件放在哪里？

```bash
# 全局配置（所有项目生效）
~/.claude/

# 项目配置（仅当前项目生效）
your-project/.claude/
```

---

## 最佳实践总结

1. **检查点优先**：任何重要操作前创建检查点
2. **TDD 驱动**：先写测试再写代码
3. **分步执行**：复杂任务拆分为小步骤
4. **验证闭环**：每次修改后运行 `/verify`
5. **代码评审**：提交前必须 `/code-review`
6. **安全第一**：敏感功能必须安全审计
7. **文档同步**：代码变更后更新文档

---

*本文档基于 Everything Claude Code 项目生成*
*版本：1.0*
*更新日期：2025-01*
