# 钩子系统文档

**最后更新:** 2026-02-05
**文件位置:** `.claude/hooks/hooks.json`

## 概述

钩子是生命周期事件处理器，在特定时机自动执行，实现工作流自动化。钩子系统支持命令类型的处理器，可以阻止操作、发出警告或执行后处理。

## 钩子类型

```mermaid
graph TB
    subgraph "工具执行周期"
        PRE[PreToolUse<br/>工具调用前]
        POST[PostToolUse<br/>工具调用后]
    end

    subgraph "会话周期"
        SS[SessionStart<br/>会话开始]
        SE[SessionEnd<br/>会话结束]
    end

    subgraph "响应周期"
        STOP[Stop<br/>响应结束]
    end

    subgraph "上下文周期"
        PC[PreCompact<br/>压缩前]
    end

    SS --> PRE
    PRE --> POST
    POST --> STOP
    STOP --> SE
    PC --> SE
```

## 钩子配置结构

```json
{
  "$schema": "https://json.schemastore.org/claude-code-settings.json",
  "hooks": {
    "HookType": [
      {
        "matcher": "匹配条件表达式",
        "hooks": [
          {
            "type": "command",
            "command": "执行的命令",
            "async": false,
            "timeout": 30
          }
        ],
        "description": "钩子描述"
      }
    ]
  }
}
```

## 当前配置详解

### PreToolUse 钩子

#### 1. 阻止 tmux 外的开发服务器

**匹配器:**
```
tool == "Bash" && tool_input.command matches "(npm run dev|pnpm( run)? dev|yarn dev|bun run dev)"
```

**行为:** 阻止操作并提示使用 tmux

**目的:** 确保可以访问开发服务器日志

**输出:**
```
[Hook] BLOCKED: Dev server must run in tmux for log access
[Hook] Use: tmux new-session -d -s dev "npm run dev"
[Hook] Then: tmux attach -t dev
```

---

#### 2. tmux 提醒

**匹配器:**
```
tool == "Bash" && tool_input.command matches "(npm (install|test)|pnpm (install|test)|yarn (install|test)?|bun (install|test)|cargo build|make|docker|pytest|vitest|playwright)"
```

**行为:** 建议使用 tmux (不阻止)

**目的:** 长时间运行的命令建议在 tmux 中执行

---

#### 3. Git Push 审查提醒

**匹配器:**
```
tool == "Bash" && tool_input.command matches "git push"
```

**行为:** 提醒审查变更 (不阻止)

**目的:** 推送前确认变更

---

#### 4. 阻止随机文档文件创建

**匹配器:**
```
tool == "Write" && tool_input.file_path matches "\\.(md|txt)$" && !(tool_input.file_path matches "README\\.md|CLAUDE\\.md|AGENTS\\.md|CONTRIBUTING\\.md")
```

**行为:** 阻止创建非标准文档文件

**目的:** 保持文档集中在标准文件中

**输出:**
```
[Hook] BLOCKED: Unnecessary documentation file creation
[Hook] File: path/to/file.md
[Hook] Use README.md for documentation instead
```

---

#### 5. 策略压缩建议

**匹配器:**
```
tool == "Edit" || tool == "Write"
```

**行为:** 在逻辑边界建议手动压缩

**关联技能:** strategic-compact

---

### PostToolUse 钩子

#### 1. PR 创建通知

**匹配器:**
```
tool == "Bash" (检测 gh pr create 命令)
```

**行为:** 提取并显示 PR URL，提供审查命令

**输出:**
```
[Hook] PR created: https://github.com/owner/repo/pull/123
[Hook] To review: gh pr review 123 --repo owner/repo
```

---

#### 2. 构建完成通知 (异步)

**匹配器:**
```
tool == "Bash" && tool_input.command matches "(npm run build|pnpm build|yarn build)"
```

**行为:** 后台异步运行，不阻塞

**配置:**
```json
{
  "async": true,
  "timeout": 30
}
```

---

#### 3. Prettier 自动格式化

**匹配器:**
```
tool == "Edit" && tool_input.file_path matches "\\.(ts|tsx|js|jsx)$"
```

**行为:** 编辑后自动运行 Prettier

**命令:**
```bash
npx prettier --write "文件路径"
```

---

#### 4. TypeScript 类型检查

**匹配器:**
```
tool == "Edit" && tool_input.file_path matches "\\.(ts|tsx)$"
```

**行为:** 编辑后运行 tsc 并报告该文件的错误

**命令:**
```bash
npx tsc --noEmit --pretty false
```

---

#### 5. console.log 警告

**匹配器:**
```
tool == "Edit" && tool_input.file_path matches "\\.(ts|tsx|js|jsx)$"
```

**行为:** 检测并警告 console.log 语句

**输出:**
```
[Hook] WARNING: console.log found in path/to/file.ts
42: console.log('debug')
[Hook] Remove console.log before committing
```

---

### SessionStart 钩子

**匹配器:** `*` (所有会话)

**行为:**
- 加载上一次会话上下文
- 检测包管理器

**脚本:** `${CLAUDE_PLUGIN_ROOT}/scripts/hooks/session-start.js`

---

### SessionEnd 钩子

#### 1. 状态持久化

**匹配器:** `*`

**行为:** 保存会话状态

**脚本:** `${CLAUDE_PLUGIN_ROOT}/scripts/hooks/session-end.js`

---

#### 2. 会话评估

**匹配器:** `*`

**行为:** 提取会话中的可学习模式

**脚本:** `${CLAUDE_PLUGIN_ROOT}/scripts/hooks/evaluate-session.js`

**关联技能:** continuous-learning

---

### PreCompact 钩子

**匹配器:** `*`

**行为:** 压缩前保存重要状态

**脚本:** `${CLAUDE_PLUGIN_ROOT}/scripts/hooks/pre-compact.js`

---

### Stop 钩子

**匹配器:** `*`

**行为:** 检查所有修改文件中的 console.log

**检查范围:** `git diff --name-only HEAD` 中的 JS/TS 文件

**输出:**
```
[Hook] WARNING: console.log found in path/to/file.ts
[Hook] Remove console.log statements before committing
```

---

## 钩子生命周期流程

```mermaid
sequenceDiagram
    participant U as 用户
    participant S as 会话
    participant P as PreToolUse
    participant T as 工具
    participant PO as PostToolUse
    participant ST as Stop
    participant E as SessionEnd

    U->>S: 开始会话
    Note over S: SessionStart 钩子

    U->>T: 调用工具
    T->>P: PreToolUse 检查
    alt 钩子阻止
        P-->>U: 错误信息
    else 钩子通过
        P->>T: 继续执行
        T-->>PO: 执行完成
        PO->>PO: PostToolUse 处理
        PO-->>U: 返回结果
    end

    Note over ST: 每次响应后 Stop 钩子

    U->>S: 结束会话
    Note over E: SessionEnd 钩子
```

## 匹配器语法

### 工具匹配

```
tool == "ToolName"
```

支持的工具: `Bash`, `Edit`, `Write`, `Read`, `Grep`, `Glob`, `Task`

### 输入匹配

```
tool_input.parameter matches "正则表达式"
```

常用参数:
- `tool_input.command` - Bash 命令
- `tool_input.file_path` - 文件路径
- `tool_input.content` - 内容

### 组合条件

```
tool == "Bash" && tool_input.command matches "pattern"
tool == "Write" || tool == "Edit"
```

### 通配符

```
*  # 匹配所有
```

## 钩子编写指南

### 阻止操作的钩子

```javascript
// 返回非零退出码阻止操作
console.error('[Hook] BLOCKED: 原因');
process.exit(1);
```

### 警告钩子

```javascript
// 输出到 stderr 显示警告，正常退出
console.error('[Hook] WARNING: 警告信息');
process.exit(0);
```

### 处理输入的钩子

```javascript
let data = '';
process.stdin.on('data', chunk => data += chunk);
process.stdin.on('end', () => {
  const input = JSON.parse(data);
  // input.tool_input - 工具输入
  // input.tool_output - 工具输出 (仅 PostToolUse)
  console.log(data); // 传递原始数据
});
```

### 异步钩子

```json
{
  "type": "command",
  "command": "长时间运行的命令",
  "async": true,
  "timeout": 30
}
```

## 自定义钩子示例

### 提交前检查 TODO

```json
{
  "matcher": "tool == \"Bash\" && tool_input.command matches \"git commit\"",
  "hooks": [{
    "type": "command",
    "command": "node -e \"const{execSync}=require('child_process');const r=execSync('grep -r TODO src/',{encoding:'utf8'});if(r){console.error('[Hook] WARNING: TODO found in code');console.error(r.slice(0,500))}\""
  }],
  "description": "提交前检查 TODO 注释"
}
```

### 自动添加许可头

```json
{
  "matcher": "tool == \"Write\" && tool_input.file_path matches \"\\.(ts|js)$\"",
  "hooks": [{
    "type": "command",
    "command": "脚本路径"
  }],
  "description": "新文件添加许可头"
}
```

## 调试钩子

### 查看钩子输出

钩子的 `stderr` 输出会显示给用户，`stdout` 用于传递数据。

### 测试匹配器

在配置中添加调试钩子:

```json
{
  "matcher": "*",
  "hooks": [{
    "type": "command",
    "command": "node -e \"let d='';process.stdin.on('data',c=>d+=c);process.stdin.on('end',()=>{console.error('[Debug]',JSON.parse(d).tool_input);console.log(d)})\""
  }]
}
```

## 相关链接

- [规则文档](./RULES.md) - hooks.md 规则详情
- [技能文档](./SKILLS.md) - 钩子关联的技能
- [命令文档](./COMMANDS.md) - 钩子触发的命令
