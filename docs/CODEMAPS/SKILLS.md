# 技能模块文档

**最后更新:** 2026-02-05
**文件位置:** `.claude/skills/`

## 概述

技能模块是可复用的知识单元，包含特定领域的最佳实践、工作流程和代码模式。技能通过 YAML 前置元数据定义激活条件。

## 技能架构

```mermaid
graph TB
    subgraph "开发模式技能"
        BP[backend-patterns<br/>后端模式]
        FP[frontend-patterns<br/>前端模式]
        CS[coding-standards<br/>编码标准]
    end

    subgraph "数据库技能"
        PP[postgres-patterns<br/>PostgreSQL]
        CH[clickhouse-io<br/>ClickHouse]
    end

    subgraph "测试技能"
        TDD[tdd-workflow<br/>TDD工作流]
        VL[verification-loop<br/>验证循环]
        EH[eval-harness<br/>评估框架]
    end

    subgraph "安全技能"
        SR[security-review<br/>安全审查]
    end

    subgraph "学习技能"
        CL[continuous-learning<br/>持续学习v1]
        CLv2[continuous-learning-v2<br/>持续学习v2]
    end

    subgraph "工具技能"
        IR[iterative-retrieval<br/>渐进检索]
        SC[strategic-compact<br/>策略压缩]
    end

    subgraph "模板技能"
        PG[project-guidelines-example<br/>项目指南示例]
    end
```

## 技能详情

### 开发模式技能

#### backend-patterns

**文件:** `.claude/skills/backend-patterns/SKILL.md`

**描述:** 后端架构模式、API设计、数据库优化

**激活触发:**
- 设计 API 端点
- 编写服务器端代码
- 优化数据库查询

**核心模式:**

```typescript
// Repository 模式
interface Repository<T> {
  findAll(filters?: Filters): Promise<T[]>
  findById(id: string): Promise<T | null>
  create(data: CreateDto): Promise<T>
  update(id: string, data: UpdateDto): Promise<T>
  delete(id: string): Promise<void>
}

// Service 层模式
class MarketService {
  constructor(private marketRepo: MarketRepository) {}

  async searchMarkets(query: string, limit: number = 10): Promise<Market[]> {
    // 业务逻辑
  }
}

// 中间件模式
export function withAuth(handler: NextApiHandler): NextApiHandler {
  return async (req, res) => {
    // 认证逻辑
    return handler(req, res)
  }
}
```

**包含内容:**
- RESTful API 设计
- Repository 模式
- Service 层模式
- 中间件模式
- 缓存策略
- 错误处理
- 认证授权
- 限流

---

#### frontend-patterns

**文件:** `.claude/skills/frontend-patterns/SKILL.md`

**描述:** React、Next.js、状态管理、性能优化

**激活触发:**
- 编写 React 组件
- 状态管理设计
- 性能优化

**核心模式:**

```typescript
// 组合模式
export function Card({ children }: { children: React.ReactNode }) {
  return <div className="card">{children}</div>
}

// 自定义 Hook
export function useDebounce<T>(value: T, delay: number): T {
  const [debouncedValue, setDebouncedValue] = useState<T>(value)

  useEffect(() => {
    const handler = setTimeout(() => setDebouncedValue(value), delay)
    return () => clearTimeout(handler)
  }, [value, delay])

  return debouncedValue
}

// Context + Reducer 模式
const MarketContext = createContext<{
  state: State
  dispatch: Dispatch<Action>
} | undefined>(undefined)
```

**包含内容:**
- 组件模式
- 自定义 Hooks
- 状态管理
- 性能优化
- 表单处理
- 错误边界
- 动画
- 可访问性

---

#### coding-standards

**文件:** `.claude/skills/coding-standards/SKILL.md`

**描述:** 通用编码标准和最佳实践

**激活触发:**
- 任何代码编写
- 代码审查

**核心原则:**
- KISS (保持简单)
- DRY (不重复)
- YAGNI (不过早优化)
- 不可变性
- 类型安全

---

### 数据库技能

#### postgres-patterns

**文件:** `.claude/skills/postgres-patterns/SKILL.md`

**描述:** PostgreSQL 最佳实践 (基于 Supabase)

**激活触发:**
- 编写 SQL 查询
- 设计数据库架构
- 排查慢查询
- 配置 RLS

**快速参考:**

| 查询模式 | 索引类型 | 示例 |
|---------|----------|------|
| `WHERE col = value` | B-tree | `CREATE INDEX idx ON t (col)` |
| `WHERE a = x AND b > y` | Composite | `CREATE INDEX idx ON t (a, b)` |
| `WHERE jsonb @> '{}'` | GIN | `CREATE INDEX idx ON t USING gin (col)` |
| 时间范围 | BRIN | `CREATE INDEX idx ON t USING brin (col)` |

**关键模式:**
- 索引优化
- RLS 策略
- UPSERT
- 游标分页
- 队列处理

---

#### clickhouse-io

**文件:** `.claude/skills/clickhouse-io/SKILL.md`

**描述:** ClickHouse 分析数据库模式

**激活触发:**
- 分析型查询设计
- 时序数据处理
- 数据管道设计

**表引擎:**
- MergeTree - 通用
- ReplacingMergeTree - 去重
- AggregatingMergeTree - 预聚合

---

### 测试技能

#### tdd-workflow

**文件:** `.claude/skills/tdd-workflow/SKILL.md`

**描述:** 测试驱动开发工作流

**激活触发:**
- 新功能开发
- Bug 修复
- 重构代码
- 添加 API 端点

**工作流:**

```mermaid
graph TB
    A[用户故事] --> B[生成测试用例]
    B --> C[运行测试 - 失败]
    C --> D[编写实现]
    D --> E[运行测试 - 通过]
    E --> F[重构]
    F --> G[验证覆盖率 >= 80%]
```

**测试类型:**
- 单元测试 (Jest/Vitest)
- 集成测试 (API)
- E2E 测试 (Playwright)

---

#### verification-loop

**文件:** `.claude/skills/verification-loop/SKILL.md`

**描述:** 完整验证系统

**激活触发:**
- 完成功能后
- PR 前
- 重构后

**验证阶段:**
1. 构建验证
2. 类型检查
3. Lint 检查
4. 测试套件
5. 安全扫描
6. Diff 审查

---

#### eval-harness

**文件:** `.claude/skills/eval-harness/SKILL.md`

**描述:** 评估驱动开发 (EDD) 框架

**激活触发:**
- 定义功能验收标准
- 质量评估

**评估类型:**
- 能力评估 - 测试新能力
- 回归评估 - 确保不破坏现有功能

**评分器类型:**
- 代码评分器 - 确定性检查
- 模型评分器 - Claude 评估
- 人工评分器 - 标记人工审查

**指标:**
- pass@k - k次尝试中至少一次成功
- pass^k - k次连续成功

---

### 安全技能

#### security-review

**文件:** `.claude/skills/security-review/SKILL.md`

**描述:** 安全检查清单和模式

**激活触发:**
- 实现认证授权
- 处理用户输入
- 创建 API 端点
- 处理敏感数据
- 集成第三方 API

**检查清单:**

```markdown
## 必检项目

### 密钥管理
- [ ] 无硬编码密钥
- [ ] 所有密钥在环境变量中
- [ ] .env.local 在 .gitignore 中

### 输入验证
- [ ] 所有输入用 schema 验证
- [ ] 文件上传限制大小/类型
- [ ] 无直接使用用户输入构建查询

### SQL 注入
- [ ] 所有查询使用参数化
- [ ] 无字符串拼接 SQL

### XSS
- [ ] 用户 HTML 已消毒
- [ ] CSP 头已配置

### CSRF
- [ ] CSRF token 已实现
- [ ] SameSite=Strict cookies
```

---

### 学习技能

#### continuous-learning (v1)

**文件:** `.claude/skills/continuous-learning/SKILL.md`

**描述:** 会话结束时提取可复用模式

**机制:**
- Stop 钩子触发
- 分析会话内容
- 提取模式到 `~/.claude/skills/learned/`

**检测模式:**
- 错误解决
- 用户纠正
- 变通方案
- 调试技巧
- 项目约定

---

#### continuous-learning-v2

**文件:** `.claude/skills/continuous-learning-v2/SKILL.md`

**描述:** 基于本能的学习系统

**v2 改进:**

| 特性 | v1 | v2 |
|------|----|----|
| 观察 | Stop 钩子 | PreToolUse/PostToolUse (100%可靠) |
| 分析 | 主上下文 | 后台代理 (Haiku) |
| 粒度 | 完整技能 | 原子"本能" |
| 置信度 | 无 | 0.3-0.9 加权 |
| 演化 | 直接到技能 | 本能->聚类->技能/命令/代理 |

**本能模型:**
```yaml
---
id: prefer-functional-style
trigger: "写新函数时"
confidence: 0.7
domain: "code-style"
---

# 偏好函数式风格

## 行为
适当时使用函数式模式而非类。

## 证据
- 观察到5次函数式模式偏好
- 用户在2025-01-15纠正了类方式
```

---

### 工具技能

#### iterative-retrieval

**文件:** `.claude/skills/iterative-retrieval/SKILL.md`

**描述:** 渐进式上下文检索

**问题:** 子代理不知道需要什么上下文

**解决方案:** 4阶段循环

```mermaid
graph LR
    A[DISPATCH<br/>广泛查询] --> B[EVALUATE<br/>评估相关性]
    B --> C[REFINE<br/>精炼条件]
    C --> D[LOOP<br/>最多3轮]
    D --> A
```

**使用场景:**
- 大型代码库分析
- 子代理上下文准备

---

#### strategic-compact

**文件:** `.claude/skills/strategic-compact/SKILL.md`

**描述:** 策略性上下文压缩

**问题:** 自动压缩时机任意，可能丢失重要上下文

**解决方案:** 在逻辑边界手动 `/compact`

**最佳时机:**
- 探索后，执行前
- 完成里程碑后
- 重大上下文切换前

**配置:**
- `COMPACT_THRESHOLD` - 首次建议前的工具调用次数 (默认: 50)

---

### 模板技能

#### project-guidelines-example

**文件:** `.claude/skills/project-guidelines-example/SKILL.md`

**描述:** 项目特定技能模板

**包含内容:**
- 架构概述
- 文件结构
- 代码模式
- 测试要求
- 部署流程
- 关键规则

**用途:** 作为创建项目特定技能的模板

---

## 技能激活机制

### YAML 前置元数据

每个技能文件开头包含元数据:

```yaml
---
name: skill-name
description: 技能描述，包含激活条件
tools: Read, Write, Edit, Bash, Grep, Glob
---
```

### 激活触发

技能根据描述中的关键词和场景自动激活:

| 技能 | 激活场景 |
|------|----------|
| backend-patterns | API 设计、服务器代码、数据库优化 |
| frontend-patterns | React 组件、状态管理、性能优化 |
| postgres-patterns | SQL 查询、数据库设计、RLS |
| tdd-workflow | 新功能、Bug 修复、重构 |
| security-review | 认证、用户输入、API、敏感数据 |

### 手动调用

```
请使用 [技能名] 技能来 [任务描述]
```

## 技能文件结构

```
skills/
├── skill-name/
│   ├── SKILL.md           # 主技能定义
│   ├── config.json        # 可选配置
│   └── scripts/           # 可选脚本
│       └── some-script.sh
```

## 创建自定义技能

1. 在 `~/.claude/skills/` 下创建目录
2. 创建 `SKILL.md` 文件:

```markdown
---
name: my-skill
description: 当 [场景] 时使用此技能
---

# 我的技能

## 何时激活
- 场景 1
- 场景 2

## 核心内容
[最佳实践、模式、清单等]
```

## 相关链接

- [代理文档](./AGENTS.md) - 技能与代理的关系
- [钩子文档](./HOOKS.md) - 学习技能的钩子集成
- [规则文档](./RULES.md) - 技能遵循的规则
