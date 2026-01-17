# Repository & Project Audit Report

**Date:** January 17, 2026
**GitHub Account:** whd4

---

## Summary

You have **8 repositories** on GitHub. Most are **forks** of other people's projects (which is fine for using/contributing), with 2 being your own original projects. Here's a quick status overview:

| Repo | Type | Status | Usable Now? |
|------|------|--------|-------------|
| claude-task-master | Fork | Tested Working | **YES** |
| ralph-orchestrator | Fork | Alpha (920+ tests) | **YES** (with caution) |
| superpowers | Fork | Mature | **YES** |
| BMAD-METHODV7 | Fork | v6 Alpha | Partial |
| bmad-mcp-server | Fork | Active | **YES** |
| spec-kit | Fork | Experimental | Partial |
| BMAD-METHOD | Original (copy) | Stable v4.x | **YES** |
| Archimedius-os | Original | Just Started | **NO** |

---

## Detailed Repository Descriptions

### 1. claude-task-master (Fork) - **LOCAL ON THIS MACHINE**

**What it is:** A task management system for AI-driven development. Helps you manage tasks/subtasks when working with AI coding assistants like Claude, Cursor, Windsurf, etc.

**Status:** WORKING
- Type checks pass
- 1,284 tests pass (108 test suites)
- CLI functional
- MCP server functional

**Components:**
- `@tm/cli` - Command line interface
- `@tm/mcp` - MCP server for AI integrations
- `@tm/core` - Core business logic
- `apps/extension` - VS Code extension (builds but needs network for CSS)
- `apps/docs` - Documentation site

**How to use:**
```bash
# CLI commands
task-master init              # Initialize in a project
task-master parse-prd <file>  # Generate tasks from PRD
task-master list              # Show tasks
task-master next              # Get next task
task-master set-status <id> <status>

# Or via MCP in any AI editor
```

**Relationship to your goal:** This tracks tasks but not across multiple AI sessions/agents. No UI.

---

### 2. ralph-orchestrator (Fork)

**What it is:** An autonomous AI agent orchestrator that runs AI agents in loops until tasks complete. Supports Claude, Kiro, Q Chat, Gemini, and ACP-compliant agents.

**Status:** Alpha v1.2.3 - functional but expect rough edges
- 920+ tests passing
- Full documentation

**Key features:**
- Multi-agent support with automatic detection
- Git-based checkpointing for recovery
- Async-first design
- Security features (API key masking)

**How to use:**
```bash
# Clone and install
git clone https://github.com/whd4/ralph-orchestrator
cd ralph-orchestrator
pip install -e .

# Run an agent loop
ralph run --agent claude --task "your task description"
```

**Relationship to your goal:** This IS an orchestration tool that can coordinate AI agents. Could be used to track/run work across Claude and Gemini. No built-in UI though.

---

### 3. superpowers (Fork)

**What it is:** A skills library for Claude Code that provides structured development workflows (TDD, code review, debugging, etc.).

**Status:** Mature (181 commits), production-ready

**Key skills:**
- **Testing:** TDD with RED-GREEN-REFACTOR cycles
- **Debugging:** Systematic debugging processes
- **Collaboration:** Brainstorming, planning, code review
- **Git worktree management**
- **Subagent-driven development**

**How to use:**
```bash
# Install as Claude Code plugin
claude plugin add superpowers

# Or follow instructions in the repo
```

**Relationship to your goal:** Provides structured workflows but not tracking/coordination.

---

### 4. BMAD-METHODV7 (Fork)

**What it is:** "Build More, Architect Dreams" - An AI-driven agile development methodology with 19 specialized AI agents and 50+ workflows.

**Status:** v6 Alpha (near-beta quality)
- Major architectural upgrade from v4
- Daily updates possible

**Key components:**
- **BMad Core:** Collaboration framework
- **BMad Method (BMM):** Agile development with 12 agents
- **BMad Builder (BMB):** Create custom agents

**How to use:**
```bash
npx bmad-method@v6-alpha init
```

**Relationship to your goal:** Provides AI agents/workflows but not tracking across sessions.

---

### 5. bmad-mcp-server (Fork)

**What it is:** MCP server that brings BMAD methodology to AI assistants. 11 specialized agents with names like Mary (Business Analyst), Winston (Architect), Amelia (Developer).

**Status:** Active and functional (114 commits)

**Key features:**
- 11 specialized AI agents
- 36+ automated workflows
- Works with Claude Desktop, VS Code + Copilot, Cline

**How to use:**
```bash
# Add to your MCP config
npx bmad-mcp-server

# Or install globally
npm install -g bmad-mcp-server
```

**Relationship to your goal:** Provides AI agents via MCP but no tracking/UI.

---

### 6. spec-kit (Fork)

**What it is:** Spec-Driven Development toolkit where specifications become executable and directly generate working implementations.

**Status:** Experimental (523 commits, active development)

**Key commands:**
- `/speckit.constitution` - Define project principles
- `/speckit.specify` - Create specifications
- `/speckit.plan` - Plan technical approach
- `/speckit.tasks` - Generate tasks
- `/speckit.implement` - Execute implementations

**How to use:**
```bash
# Works across Claude, Gemini, Copilot, Cursor, Windsurf
# Follow repo instructions
```

**Relationship to your goal:** Alternative approach to task generation but not tracking.

---

### 7. BMAD-METHOD (Original copy)

**What it is:** Earlier version of BMAD methodology. Universal AI Agent Framework.

**Status:** Stable v4.x (production-ready)

**How to use:**
```bash
npm install -g bmad-method
bmad init
```

**Relationship to your goal:** Stable version of BMAD if v6 is too experimental.

---

### 8. Archimedius-os (Original)

**What it is:** "Orchestrator dashboard and tools" - appears to be YOUR original project idea for a dashboard.

**Status:** JUST STARTED
- Only 1 commit
- Only contains a README
- No actual code yet

**Relationship to your goal:** THIS seems to be where you wanted to build your tracking dashboard with UI, but it's barely started.

---

## What You Were Looking For

Based on your message, you want:
> "An agent that kept track of everything that I and you and Gemini were working on and the state of where it is... a local agent that had a UI"

**Current state:**
- None of your repos fully provide this
- **Archimedius-os** was started for this purpose but has no code
- **ralph-orchestrator** provides orchestration across agents but no UI
- **claude-task-master** provides task tracking but CLI/MCP only (extension exists but is CLI-focused)

**Options to achieve your goal:**

1. **Build on Archimedius-os** - Create your dashboard that:
   - Uses ralph-orchestrator for agent coordination
   - Uses claude-task-master for task management
   - Adds a web UI (React/Vue/etc)

2. **Use claude-task-master VS Code extension** - It exists in `apps/extension` but is more task-focused than session-tracking

3. **Use ralph-orchestrator + custom UI** - ralph already tracks agent runs, add a web frontend

---

## Recommended Next Steps

1. **For immediate use:**
   - Use `claude-task-master` for task management (it works now)
   - Use `superpowers` for structured Claude Code workflows
   - Use `bmad-mcp-server` for specialized AI agents

2. **For your dashboard vision:**
   - Define what "tracking" means (tasks? conversations? git commits?)
   - Decide on UI framework (web app? Electron? VS Code extension?)
   - Consider building on `ralph-orchestrator` as the backend

3. **Don't worry about:**
   - Forked repos you're not actively using
   - BMAD-METHODV7 alpha unless you want bleeding edge

---

## Quick Reference: What Works Right Now

```bash
# Task Management (this machine)
cd /home/user/claude-task-master
node dist/task-master.js list
node dist/task-master.js next

# Or install globally
npm install -g task-master-ai
task-master init
```

For MCP integration, add to your editor's MCP config as documented in the README.
