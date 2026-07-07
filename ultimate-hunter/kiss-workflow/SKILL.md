---
name: kiss-workflow
description: >-
  KISS Agent Framework (KISS Sorcar) — minimalist AI agent framework following
  "Keep It Simple, Stupid" principle. Covers KISSAgent core API, KISS Sorcar
  AI coding assistant (VS Code, CLI, web), KISSEvolve evolutionary algorithm
  discovery, GEPA prompt optimization, multi-provider model support (OpenAI,
  Anthropic, Gemini, Together, OpenRouter), Docker sandbox, browser automation,
  546 models across 8 providers. Use when building lightweight AI agents,
  evolutionary code optimization, or replacing Cursor/Claude Code locally.
---

# KISS AI Framework Workflow Guide

## Overview

KISS = Keep It Simple, Stupid. Minimalist agent framework. Python functions become tools automatically via type hints. Beats Cursor & Claude Code on Terminal Bench 2.0 (62.2%).

## 1. Installation

```bash
# Full install
pip install kiss-agent-framework

# Minimal (core only)
pip install "kiss-agent-framework[core]"

# With specific provider
pip install "kiss-agent-framework[claude]"
pip install "kiss-agent-framework[openai]"
pip install "kiss-agent-framework[gemini]"
```

Requires Python >=3.13.

## 2. CLI + VS Code

```bash
# Via CLI
curl -fsSL https://raw.githubusercontent.com/ksenxx/kiss_ai/main/install.sh | bash
sorcar
```

VS Code: Search "KISS Sorcar" in extension marketplace → Install → Relaunch → Press ESC or enter API key.

## 3. Core KISSAgent API

```python
from kiss.core.kiss_agent import KISSAgent

agent = KISSAgent(name="My Agent")
result = agent.run(
    model_name="claude-sonnet-4-20250514",
    prompt_template="Fix bugs in this code: {code}",
    arguments={"code": "def add(a,b): return a-b"},
    is_agentic=True,
)
print(result)
```

### Custom Tools (Functions become tools)

```python
def search_web(query: str) -> str:
    """Search the web for information. Returns results as text."""
    import requests
    return requests.get(f"https://api.duckduckgo.com/?q={query}").text

agent = KISSAgent(name="Web Researcher", tools=[search_web])
```

## 4. KISSEvolve (Evolutionary Code Optimization)

```python
from kiss.agents.kiss_evolve import KISSEvolve

def evaluate(code: str) -> dict:
    exec_globals = {}
    exec(code, exec_globals)
    result = exec_globals["my_function"](test_input)
    return {"fitness": 1.0 if result == expected else 0.0}

optimizer = KISSEvolve(
    code_agent_wrapper=code_agent_wrapper,
    initial_code=initial_code,
    evaluation_fn=evaluate,
    model_names=[("claude-sonnet-4", 1.0)],
    population_size=8,
    max_generations=10,
    mutation_rate=0.7,
    elite_size=2,
)

best_code = optimizer.run()
```

## 5. KISS Sorcar (AI Coding Assistant)

- Runs as daemon thread in web server
- Browser automation (Chromium + Playwright)
- Docker container sandbox
- Multimodal support
- Multi-session long-running tasks
- Model routing: `cc/*` for Claude Code, `codex/*` for Codex CLI

## 6. Supported Models (546 total)

| Provider | Models |
|----------|--------|
| OpenAI | GPT-4o, o-series, etc. |
| Anthropic | Claude Opus, Sonnet, Haiku |
| Gemini | Gemini 2.5 Pro/Flash |
| Together AI | Open-source models |
| MiniMax | MiniMax models |
| OpenRouter | 200+ models |
| Claude Code CLI | `cc/*` models |
| Codex CLI | `codex/*` models |

## 7. Key Concepts

| Concept | Description |
|---------|-------------|
| KISSAgent | Core agent with native function calling |
| Tool | Any Python function — type hints = schema, docstring = description |
| KISSEvolve | LLM-guided evolutionary algorithm discovery |
| GEPA | Genetic-Pareto prompt optimization |
| Sorcar | AI coding assistant (VS Code, CLI, web/mobile) |
| StatefulSorcarAgent | Sorcar with session persistence |
| is_agentic=True | Agent uses finish tool to return structured results |

## 8. References

- GitHub: https://github.com/ksenxx/kiss_ai
- Paper: arXiv:2604.23822
- Website: https://kisssorcar.github.io
- PyPI: `kiss-agent-framework`
