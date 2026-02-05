# 规则系统文档

**最后更新:** 2026-02-05
**文件位置:** `.claude/rules/`

## 概述

规则是始终自动加载的指导文件，确保一致的开发标准和行为。规则文件在每次会话中自动生效，无需手动触发。

## 规则架构

```mermaid
graph TB
    subgraph "代码规则"
        CS[coding-style<br/>编码风格]
        PT[patterns<br/>代码模式]
    end

    subgraph "质量规则"
        TS[testing<br/>测试要求]
        SC[security<br/>安全规范]
    end

    subgraph "流程规则"
        GW[git-workflow<br/>Git工作流]
        AG[agents<br/>代理使用]
        HK[hooks<br/>钩子系统]
    end

    subgraph "性能规则"
        PF[performance<br/>性能优化]
    end

    CS --> TS
    SC --> TS
    AG --> GW
```

## 规则详情

### 1. coding-style (编码风格)

**文件:** `.claude/rules/coding-style.md`

**强制要求:**

#### 不可变性 (CRITICAL)

```javascript
// 错误: 变异
function updateUser(user, name) {
  user.name = name  // 变异!
  return user
}

// 正确: 不可变
function updateUser(user, name) {
  return {
    ...user,
    name
  }
}
```

#### 文件组织

- 多个小文件 > 少数大文件
- 200-400 行典型，800 行上限
- 高内聚，低耦合
- 按功能/领域组织，不按类型

#### 错误处理

```typescript
try {
  const result = await riskyOperation()
  return result
} catch (error) {
  console.error('Operation failed:', error)
  throw new Error('详细的用户友好消息')
}
```

#### 输入验证

```typescript
import { z } from 'zod'

const schema = z.object({
  email: z.string().email(),
  age: z.number().int().min(0).max(150)
})

const validated = schema.parse(input)
```

#### 代码质量清单

完成工作前检查:
- [ ] 代码可读且命名良好
- [ ] 函数小 (<50 行)
- [ ] 文件专注 (<800 行)
- [ ] 无深度嵌套 (>4 层)
- [ ] 正确的错误处理
- [ ] 无 console.log 语句
- [ ] 无硬编码值
- [ ] 无变异 (使用不可变模式)

---

### 2. security (安全规范)

**文件:** `.claude/rules/security.md`

**强制安全检查:**

提交前必须验证:
- [ ] 无硬编码密钥 (API keys, passwords, tokens)
- [ ] 所有用户输入已验证
- [ ] SQL 注入防护 (参数化查询)
- [ ] XSS 防护 (消毒 HTML)
- [ ] CSRF 保护已启用
- [ ] 认证/授权已验证
- [ ] 所有端点有限流
- [ ] 错误消息不泄露敏感数据

#### 密钥管理

```typescript
// 绝不: 硬编码密钥
const apiKey = "sk-proj-xxxxx"

// 必须: 环境变量
const apiKey = process.env.OPENAI_API_KEY

if (!apiKey) {
  throw new Error('OPENAI_API_KEY not configured')
}
```

#### 安全响应协议

发现安全问题时:
1. 立即停止
2. 使用 security-reviewer 代理
3. 继续前修复 CRITICAL 问题
4. 轮换任何暴露的密钥
5. 审查整个代码库的类似问题

---

### 3. testing (测试要求)

**文件:** `.claude/rules/testing.md`

**最低测试覆盖率:** 80%

**测试类型 (全部必需):**
1. **单元测试** - 单独的函数、工具、组件
2. **集成测试** - API 端点、数据库操作
3. **E2E 测试** - 关键用户流程 (Playwright)

#### TDD 工作流 (强制)

```mermaid
graph LR
    A[写测试] --> B[运行 - 失败]
    B --> C[写最小实现]
    C --> D[运行 - 通过]
    D --> E[重构]
    E --> F[验证覆盖率 >= 80%]
```

**故障排除:**
1. 使用 tdd-guide 代理
2. 检查测试隔离
3. 验证 mock 正确
4. 修复实现，不修复测试 (除非测试错误)

**代理支持:**
- tdd-guide - 主动用于新功能
- e2e-runner - Playwright E2E 测试专家

---

### 4. git-workflow (Git工作流)

**文件:** `.claude/rules/git-workflow.md`

#### 提交消息格式

```
<type>: <description>

<optional body>
```

类型: feat, fix, refactor, docs, test, chore, perf, ci

#### PR 工作流

创建 PR 时:
1. 分析完整提交历史 (不仅是最新提交)
2. 使用 `git diff [base-branch]...HEAD` 查看所有变更
3. 草拟全面的 PR 摘要
4. 包含带 TODO 的测试计划
5. 新分支使用 `-u` 标志推送

#### 功能实现工作流

```mermaid
graph TB
    A[规划] --> B[TDD]
    B --> C[代码评审]
    C --> D[提交推送]

    subgraph "1. 规划"
        A1[planner 代理]
        A2[识别依赖和风险]
        A3[分解为阶段]
    end

    subgraph "2. TDD"
        B1[tdd-guide 代理]
        B2[先写测试 RED]
        B3[实现通过 GREEN]
        B4[重构 IMPROVE]
        B5[验证 80%+ 覆盖率]
    end

    subgraph "3. 代码评审"
        C1[code-reviewer 代理]
        C2[解决 CRITICAL 和 HIGH]
        C3[可能时修复 MEDIUM]
    end
```

---

### 5. agents (代理使用)

**文件:** `.claude/rules/agents.md`

#### 可用代理

| 代理 | 用途 | 使用时机 |
|------|------|----------|
| planner | 实现规划 | 复杂功能、重构 |
| architect | 系统设计 | 架构决策 |
| tdd-guide | 测试驱动开发 | 新功能、Bug 修复 |
| code-reviewer | 代码评审 | 写完代码后 |
| security-reviewer | 安全分析 | 提交前 |
| build-error-resolver | 修复构建错误 | 构建失败时 |
| e2e-runner | E2E 测试 | 关键用户流程 |
| refactor-cleaner | 死代码清理 | 代码维护 |
| doc-updater | 文档 | 更新文档 |

#### 自动代理使用

无需用户提示即应调用:
1. 复杂功能请求 - 使用 **planner** 代理
2. 代码刚写完/修改 - 使用 **code-reviewer** 代理
3. Bug 修复或新功能 - 使用 **tdd-guide** 代理
4. 架构决策 - 使用 **architect** 代理

#### 并行任务执行

独立操作必须并行执行:

```markdown
# 好: 并行执行
同时启动 3 个代理:
1. 代理 1: auth.ts 安全分析
2. 代理 2: 缓存系统性能评审
3. 代理 3: utils.ts 类型检查

# 坏: 不必要的顺序执行
先代理 1，然后代理 2，然后代理 3
```

#### 多视角分析

复杂问题使用分角色子代理:
- 事实核查员
- 高级工程师
- 安全专家
- 一致性审查员
- 冗余检查员

---

### 6. hooks (钩子系统)

**文件:** `.claude/rules/hooks.md`

#### 钩子类型

- **PreToolUse**: 工具执行前 (验证、参数修改)
- **PostToolUse**: 工具执行后 (自动格式化、检查)
- **Stop**: 会话结束时 (最终验证)

#### 当前钩子

**PreToolUse:**
- tmux 提醒 - 长时间命令建议 tmux
- git push 审查 - 推送前审查
- 文档阻止器 - 阻止创建不必要的 .md/.txt

**PostToolUse:**
- PR 创建 - 记录 PR URL 和 GitHub Actions 状态
- Prettier - 编辑后自动格式化 JS/TS 文件
- TypeScript 检查 - 编辑 .ts/.tsx 后运行 tsc
- console.log 警告 - 警告编辑文件中的 console.log

**Stop:**
- console.log 审计 - 会话结束前检查所有修改文件

#### 自动接受权限

谨慎使用:
- 为可信、定义明确的计划启用
- 探索性工作时禁用
- 永不使用 dangerously-skip-permissions 标志
- 改为在 `~/.claude.json` 中配置 `allowedTools`

#### TodoWrite 最佳实践

使用 TodoWrite 工具来:
- 跟踪多步骤任务进度
- 验证对指令的理解
- 启用实时引导
- 显示细粒度实现步骤

---

### 7. patterns (代码模式)

**文件:** `.claude/rules/patterns.md`

#### API 响应格式

```typescript
interface ApiResponse<T> {
  success: boolean
  data?: T
  error?: string
  meta?: {
    total: number
    page: number
    limit: number
  }
}
```

#### 自定义 Hook 模式

```typescript
export function useDebounce<T>(value: T, delay: number): T {
  const [debouncedValue, setDebouncedValue] = useState<T>(value)

  useEffect(() => {
    const handler = setTimeout(() => setDebouncedValue(value), delay)
    return () => clearTimeout(handler)
  }, [value, delay])

  return debouncedValue
}
```

#### Repository 模式

```typescript
interface Repository<T> {
  findAll(filters?: Filters): Promise<T[]>
  findById(id: string): Promise<T | null>
  create(data: CreateDto): Promise<T>
  update(id: string, data: UpdateDto): Promise<T>
  delete(id: string): Promise<void>
}
```

#### 骨架项目

实现新功能时:
1. 搜索经过实战检验的骨架项目
2. 使用并行代理评估选项
3. 克隆最佳匹配作为基础
4. 在经过验证的结构中迭代

---

### 8. performance (性能优化)

**文件:** `.claude/rules/performance.md`

#### 模型选择策略

**Haiku 4.5** (Sonnet 90% 能力，3x 成本节省):
- 频繁调用的轻量级代理
- 结对编程和代码生成
- 多代理系统中的工作代理

**Sonnet 4.5** (最佳编码模型):
- 主要开发工作
- 编排多代理工作流
- 复杂编码任务

**Opus 4.5** (最深推理):
- 复杂架构决策
- 最大推理需求
- 研究和分析任务

#### 上下文窗口管理

避免在上下文窗口最后 20% 时执行:
- 大规模重构
- 跨多文件的功能实现
- 调试复杂交互

低上下文敏感度任务:
- 单文件编辑
- 独立工具创建
- 文档更新
- 简单 Bug 修复

#### Ultrathink + Plan Mode

复杂任务需要深度推理时:
1. 使用 `ultrathink` 增强思考
2. 启用 **Plan Mode** 结构化方法
3. 多轮批评"预热引擎"
4. 使用分角色子代理多元分析

#### 构建故障排除

构建失败时:
1. 使用 **build-error-resolver** 代理
2. 分析错误消息
3. 增量修复
4. 每次修复后验证

---

## 规则执行机制

### 自动加载

规则文件在 `.claude/rules/` 目录下会自动加载到每个会话中。

### 优先级

当规则冲突时:
1. security (最高优先级)
2. testing
3. coding-style
4. 其他规则

### 规则与技能的区别

| 类型 | 加载方式 | 用途 |
|------|----------|------|
| Rules | 自动加载 | 始终生效的强制规则 |
| Skills | 按需激活 | 特定场景的最佳实践 |

## 自定义规则

在 `.claude/rules/` 下创建 `.md` 文件添加自定义规则:

```markdown
# 我的规则

## 强制要求
1. 要求 1
2. 要求 2

## 检查清单
- [ ] 检查项 1
- [ ] 检查项 2
```

## 相关链接

- [代理文档](./AGENTS.md) - 规则中引用的代理
- [钩子文档](./HOOKS.md) - hooks.md 规则的实现
- [技能文档](./SKILLS.md) - 规则关联的技能
