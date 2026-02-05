# Minimal Claude Code Configuration

A lightweight starter configuration for Claude Code with the essentials you need to be productive.

## What's Included

### 3 Core Agents

| Agent | Purpose |
|-------|---------|
| **planner** | Creates implementation plans for complex features |
| **code-reviewer** | Reviews code for quality, security, and best practices |
| **tdd-guide** | Guides test-driven development workflow |

### 5 Essential Commands

| Command | Purpose |
|---------|---------|
| `/plan` | Create a step-by-step implementation plan |
| `/tdd` | Start a test-driven development workflow |
| `/verify` | Run verification checks on your code |
| `/code-review` | Trigger a code review of recent changes |
| `/checkpoint` | Save progress and summarize current state |

### 3 Core Rules

| Rule | Purpose |
|------|---------|
| **coding-style** | Immutability, small files, error handling |
| **security** | No hardcoded secrets, input validation, injection prevention |
| **testing** | 80% coverage minimum, TDD workflow |

### Basic Hooks

The minimal configuration includes hooks for:
- Auto-formatting after file edits
- Console.log warnings in edited files
- TypeScript type checking after `.ts`/`.tsx` edits

## Installation

1. Copy the `.claude` directory to your home directory:

```bash
cp -r .claude/ ~/.claude/
```

2. If you already have a `~/.claude` directory, merge the contents:

```bash
# Copy agents
cp .claude/agents/* ~/.claude/agents/

# Copy rules
cp .claude/rules/* ~/.claude/rules/
```

3. Verify the configuration is loaded by starting Claude Code and checking that the agents and commands are available.

## Customization

This minimal configuration is designed as a starting point. You can:

- Add more agents from the full configuration (architect, security-reviewer, e2e-runner, etc.)
- Create project-specific rules in your project's `.claude/rules/` directory
- Add custom hooks to `~/.claude/settings.json`
- Create your own commands in `~/.claude/commands/`

## Upgrading to Full Configuration

To upgrade to the complete configuration, copy all files from the root `claude-configs` project into your `~/.claude/` directory. See the main project README for details.
