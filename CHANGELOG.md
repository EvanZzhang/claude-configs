# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).

---

## [1.0.0] - 2025-07-15

### Initial Open Source Release

First public release of the claude-configs framework.

### Added

#### Agents (10)
- `planner` -- Implementation planning for complex features and refactoring
- `architect` -- System design and architectural decision-making
- `tdd-guide` -- Test-driven development guidance and enforcement
- `code-reviewer` -- Automated code review with severity-based findings
- `security-reviewer` -- Security analysis and vulnerability detection
- `build-error-resolver` -- Build failure diagnosis and resolution
- `e2e-runner` -- End-to-end testing with Playwright
- `refactor-cleaner` -- Dead code cleanup and refactoring
- `database-reviewer` -- Database query and schema review
- `doc-updater` -- Documentation generation and maintenance

#### Slash Commands (16)
- `/plan` -- Create structured implementation plans
- `/tdd` -- Run TDD workflow (RED-GREEN-REFACTOR)
- `/verify` -- Run verification and validation checks
- `/checkpoint` -- Create checkpoint commits for safe rollback
- `/code-review` -- Trigger code review on current changes
- `/build-fix` -- Diagnose and fix build errors
- `/refactor-clean` -- Clean up dead code and refactor
- `/e2e` -- Generate and run end-to-end tests
- `/learn` -- Extract reusable patterns from sessions
- `/orchestrate` -- Orchestrate multi-agent parallel tasks
- `/test-coverage` -- Check and improve test coverage
- `/update-codemaps` -- Update code maps documentation
- `/update-docs` -- Update project documentation
- `/setup-pm` -- Configure package manager settings
- `/eval` -- Run evaluation harness on sessions
- `/analyze-project` -- Analyze project structure and architecture

#### Skills (14)
- `backend-patterns` -- Backend architecture, API design, Node.js/Express/Next.js patterns
- `frontend-patterns` -- React, Next.js, state management, performance optimization
- `coding-standards` -- Universal TypeScript/JavaScript coding standards
- `postgres-patterns` -- PostgreSQL query optimization, schema design, indexing, security
- `clickhouse-io` -- ClickHouse analytics, query optimization, data engineering
- `security-review` -- Security checklist, cloud infrastructure security patterns
- `tdd-workflow` -- Test-driven development with 80%+ coverage enforcement
- `eval-harness` -- Formal evaluation framework for development sessions
- `verification-loop` -- Iterative verification and validation patterns
- `iterative-retrieval` -- Progressive context retrieval refinement
- `strategic-compact` -- Context compaction at logical intervals
- `continuous-learning` -- Pattern extraction from development sessions
- `continuous-learning-v2` -- Instinct-based learning with confidence scoring and evolution
- `project-guidelines-example` -- Example project guidelines template

#### Rules (8)
- `agents` -- Agent orchestration and parallel execution guidelines
- `coding-style` -- Immutability, file organization, error handling standards
- `git-workflow` -- Commit message format, PR workflow, feature implementation
- `hooks` -- Hook types, configuration, and best practices
- `patterns` -- API response format, custom hooks, repository pattern
- `performance` -- Model selection strategy, context window management
- `security` -- Security checks, secret management, response protocol
- `testing` -- Test coverage requirements, TDD workflow, troubleshooting

#### Contexts (3)
- `dev` -- Development mode with full tooling and agent access
- `review` -- Code review mode focused on analysis and findings
- `research` -- Research mode for exploration and analysis

#### Hooks (6 types)
- `PreToolUse` -- Dev server tmux enforcement, long-running command reminders, git push review, doc file blocker, strategic compact suggestions
- `PostToolUse` -- PR creation logging, build analysis, Prettier auto-formatting, TypeScript checking, console.log warnings
- `SessionStart` -- Previous context loading and package manager detection
- `SessionEnd` -- Session state persistence and pattern evaluation
- `PreCompact` -- State saving before context compaction
- `Stop` -- console.log audit on modified files

#### Documentation
- Chinese usage guide with 12 detailed scenario walkthroughs
- Code maps for all component categories
- Plugin system README
