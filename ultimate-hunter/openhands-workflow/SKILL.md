---
name: openhands-workflow
description: >-
  OpenHands (formerly OpenDevin) — open platform for AI software development
  agents. Covers installation, Software Agent SDK, CLI usage, Docker sandbox
  setup, GitHub/Slack/Jira integrations, custom tools, MCP support, skills,
  and enterprise deployment. Use when building autonomous coding agents,
  automating engineering workflows, running AI code review, or integrating
  AI agents into CI/CD pipelines.
---

# OpenHands Workflow Guide

## Overview

OpenHands = autonomous AI agents for software engineering. Agents write code, run terminal, browse web — all inside isolated Docker sandbox.

## 1. Installation

```bash
# SDK + CLI
pip install openhands-ai

# Or with Docker (recommended for isolation)
docker pull ghcr.io/openhands/openhands
```

Requires Python >=3.12 <3.14.

## 2. CLI Usage

```bash
# Start interactive session
openhands run "fix the bug in main.py"

# With custom model
openhands run --model claude-sonnet-4-20250514 "refactor auth module"

# Headless mode (no TUI)
openhands run --headless "add unit tests for utils/"
```

## 3. Software Agent SDK

Build agents in Python:

```python
from openhands import Agent, Task

agent = Agent(
    model="claude-sonnet-4-20250514",
    workspace="./my-repo",
)

task = Task("Add error handling to payment flow")
result = agent.run(task)
print(result.output)
```

### Custom Tools

```python
from openhands import Tool

class ScanTool(Tool):
    name = "port_scan"
    description = "Scan open ports on target"

    def execute(self, target: str) -> str:
        # Your logic here
        return f"Scanned {target}"
```

### Skills (Reusable Agent Capabilities)

```python
from openhands.skills import Skill

class BugHunter(Skill):
    name = "bug-hunter"
    description = "Find security bugs in codebase"

    def execute(self, codebase_path: str):
        # Agent will use this skill automatically
        pass
```

## 4. Docker Sandbox

```bash
# Run isolated agent session
docker run -it \
  -e LLM_API_KEY=$OPENAI_API_KEY \
  -e WORKSPACE_MOUNT_PATH=$PWD:/workspace \
  ghcr.io/openhands/openhands
```

Agent gets isolated terminal + filesystem. Every session is fresh.

## 5. GitHub Integration

OpenHands can auto-resolve GitHub issues:

```bash
openhands run --github-issue "https://github.com/owner/repo/issues/42"
```

Or via GitHub Actions:

```yaml
- uses: openhands/actions@v1
  with:
    issue: ${{ github.event.issue.number }}
    model: claude-sonnet-4-20250514
```

## 6. Agent Server (Remote API)

Run agents as a service:

```bash
# Start server
openhands server --port 8000
```

```python
# Client
from openhands import RemoteAgent

agent = RemoteAgent("http://localhost:8000")
result = agent.run(Task("Refactor login flow"))
```

## 7. Key Concepts

| Concept | Description |
|---------|-------------|
| Agent | Autonomous coding agent with model + tools |
| Task | Single unit of work for agent |
| Tool | Capability agent can use (terminal, browser, custom) |
| Skill | Reusable agent capability module |
| Workspace | Filesystem agent operates on |
| Sandbox | Isolated Docker environment per session |
| MCP | Model Context Protocol support for external tools |

## 8. .env Setup

```
LLM_API_KEY=sk-...
MODEL=claude-sonnet-4-20250514
WORKSPACE_BASE=./my-project
```

## 9. Security Tips

- Always run agents in Docker sandbox — never on host directly
- Use read-only workspace for review-only tasks
- Review all PRs/patches before merging
- Never give agents production credentials
- Set resource limits on sandbox containers
- Log all agent actions for audit

## 10. References

- Docs: https://docs.openhands.dev
- SDK: https://github.com/All-Hands-AI/agent-sdk
- Web: https://openhands.dev
