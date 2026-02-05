# claude-configs

**A comprehensive configuration framework for Claude Code (Anthropic's CLI for Claude AI).**

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![Claude Code](https://img.shields.io/badge/Claude_Code-Compatible-blueviolet)](https://docs.anthropic.com/en/docs/claude-code)

[English](README.md) | [中文](README_CN.md)

---

## What is this?

claude-configs provides a battle-tested, production-ready configuration framework for Claude Code. It includes specialized AI agents, slash commands, reusable skills, coding rules, lifecycle hooks, and context modes -- all designed to supercharge your AI-assisted development workflow.

Whether you are building a new feature, fixing bugs, conducting code reviews, or managing complex refactors, this framework gives Claude Code the structure and expertise it needs to be an effective development partner.

## Feature Highlights

- **10 AI Agents** -- Specialized agents for planning, architecture, TDD, code review, security review, build troubleshooting, E2E testing, refactoring, database review, and documentation
- **16 Slash Commands** -- Quick-access commands like `/plan`, `/tdd`, `/verify`, `/code-review`, `/build-fix`, `/e2e`, and more
- **14 Skills** -- Reusable expertise modules covering backend patterns, frontend patterns, database optimization (PostgreSQL & ClickHouse), security review, TDD workflow, and continuous learning
- **8 Rules** -- Coding standards for agents, coding style, git workflow, hooks, patterns, performance, security, and testing
- **3 Context Modes** -- Switch between `dev`, `review`, and `research` modes to tailor Claude's behavior
- **Lifecycle Hooks** -- Automated checks across 6 hook types: PreToolUse, PostToolUse, SessionStart, SessionEnd, PreCompact, and Stop

## Quick Start

```bash
# Clone the repository
git clone https://github.com/anthropics/claude-configs.git

# Copy the .claude directory to your home directory
cp -r claude-configs/.claude ~/.claude

# Or copy to a specific project
cp -r claude-configs/.claude /path/to/your/project/.claude
```

For detailed installation instructions, see [docs/guides/INSTALLATION.md](docs/guides/INSTALLATION.md).

## Component Overview

| Category | Count | Location | Description |
|----------|-------|----------|-------------|
| Agents | 10 | `.claude/agents/` | Specialized AI agents for different development tasks |
| Commands | 16 | `.claude/commands/` | Slash commands for quick workflow actions |
| Skills | 14 | `.claude/skills/` | Reusable knowledge modules and patterns |
| Rules | 8 | `.claude/rules/` | Coding standards and development guidelines |
| Hooks | 6 types | `.claude/hooks/hooks.json` | Lifecycle hooks for automated checks |
| Contexts | 3 | `.claude/contexts/` | Development modes (dev, review, research) |

### Agents

| Agent | Purpose |
|-------|---------|
| `planner` | Implementation planning for complex features |
| `architect` | System design and architectural decisions |
| `tdd-guide` | Test-driven development guidance |
| `code-reviewer` | Automated code review |
| `security-reviewer` | Security analysis and vulnerability detection |
| `build-error-resolver` | Build failure diagnosis and resolution |
| `e2e-runner` | End-to-end testing with Playwright |
| `refactor-cleaner` | Dead code cleanup and refactoring |
| `database-reviewer` | Database query and schema review |
| `doc-updater` | Documentation maintenance |

### Slash Commands

| Command | Description |
|---------|-------------|
| `/plan` | Create an implementation plan |
| `/tdd` | Run TDD workflow (RED-GREEN-REFACTOR) |
| `/verify` | Run verification checks |
| `/checkpoint` | Create a checkpoint commit |
| `/code-review` | Review code changes |
| `/build-fix` | Diagnose and fix build errors |
| `/refactor-clean` | Clean up and refactor code |
| `/e2e` | Run end-to-end tests |
| `/learn` | Extract reusable patterns |
| `/orchestrate` | Orchestrate multi-agent tasks |
| `/test-coverage` | Check and improve test coverage |
| `/update-codemaps` | Update code maps documentation |
| `/update-docs` | Update project documentation |
| `/setup-pm` | Set up package manager configuration |
| `/eval` | Run evaluation harness |
| `/analyze-project` | Analyze project structure |

### Skills

| Skill | Description |
|-------|-------------|
| `backend-patterns` | Backend architecture, API design, server-side best practices |
| `frontend-patterns` | React, Next.js, state management, UI patterns |
| `coding-standards` | Universal coding standards for TypeScript/JavaScript |
| `postgres-patterns` | PostgreSQL query optimization, schema design, indexing |
| `clickhouse-io` | ClickHouse analytics and data engineering patterns |
| `security-review` | Security checklist, vulnerability patterns, cloud infrastructure |
| `tdd-workflow` | Test-driven development enforcement and patterns |
| `eval-harness` | Formal evaluation framework for development sessions |
| `verification-loop` | Iterative verification and validation patterns |
| `iterative-retrieval` | Progressive context retrieval refinement |
| `strategic-compact` | Context compaction at logical intervals |
| `continuous-learning` | Pattern extraction from development sessions |
| `continuous-learning-v2` | Instinct-based learning with confidence scoring |
| `project-guidelines-example` | Example project guidelines template |

## Documentation

- [Usage Guide (Chinese)](docs/guides/USAGE_GUIDE_CN.md) -- Detailed usage scenarios and workflow examples
- [Installation Guide](docs/guides/INSTALLATION.md) -- Step-by-step installation instructions
- [Code Maps](docs/CODEMAPS/) -- Detailed documentation of each component

## Project Structure

```
.claude/
  agents/           # 10 specialized AI agents
  commands/         # 16 slash commands
  skills/           # 14 reusable skill modules
  rules/            # 8 coding and workflow rules
  hooks/            # Lifecycle hooks configuration
  contexts/         # 3 development context modes
  plugins/          # Plugin system
docs/
  guides/           # Usage and installation guides
  CODEMAPS/         # Component documentation
```

## Contributing

Contributions are welcome! Please see [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines on how to add new agents, commands, skills, and more.

## License

This project is licensed under the MIT License. See [LICENSE](LICENSE) for details.
