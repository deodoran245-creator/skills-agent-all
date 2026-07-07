---
name: crewai-workflow
description: >-
  Orchestrate multi-agent AI workflows with CrewAI framework. Covers installation,
  project scaffolding with `crewai create crew`, YAML-based agent/task definitions,
  CrewBase decorator pattern, tool integration (SerperDevTool, custom tools),
  CrewAI Flows for event-driven orchestration, state management with Pydantic,
  guardrails, structured outputs, memory, and production deployment. Use when
  building multi-agent research pipelines, content generation systems, data analysis
  workflows, or any task requiring autonomous agent collaboration.
---

# CrewAI Workflow Guide

## 1. Installation

```bash
# Install CLI tool
uv tool install crewai

# Or via pip
pip install crewai crewai-tools
```

Python 3.10–3.13 required.

## 2. Scaffold Project

```bash
crewai create crew <project-name>
```

Creates structure:
```
src/<project-name>/
├── config/
│   ├── agents.yaml
│   └── tasks.yaml
├── tools/
│   └── custom_tool.py
├── crew.py
└── main.py
```

## 3. Define Agents (agents.yaml)

```yaml
researcher:
  role: '{topic} Senior Data Researcher'
  goal: 'Uncover latest developments in {topic}'
  backstory: 'Expert researcher finding information others miss'

reporting_analyst:
  role: '{topic} Reporting Analyst'
  goal: 'Create detailed reports from research data'
  backstory: 'Meticulous analyst transforming raw research into narratives'
```

## 4. Define Tasks (tasks.yaml)

```yaml
research_task:
  description: >
    Conduct thorough research about {topic}.
    Find latest developments from {current_year}.
  expected_output: '10 bullet points of most significant findings'
  agent: researcher

reporting_task:
  description: >
    Review research findings and create comprehensive report.
  expected_output: 'Full report with sections, code examples, markdown'
  agent: reporting_analyst
  output_file: report.md
```

## 5. Wire Crew (crew.py)

```python
from crewai import Agent, Crew, Process, Task
from crewai.project import CrewBase, agent, crew, task
from crewai_tools import SerperDevTool

@CrewBase
class ResearchCrew:
    agents_config = "config/agents.yaml"
    tasks_config = "config/tasks.yaml"

    @agent
    def researcher(self) -> Agent:
        return Agent(
            config=self.agents_config["researcher"],
            tools=[SerperDevTool()],
            verbose=True,
        )

    @agent
    def reporting_analyst(self) -> Agent:
        return Agent(
            config=self.agents_config["reporting_analyst"],
            verbose=True,
        )

    @task
    def research_task(self) -> Task:
        return Task(config=self.tasks_config["research_task"])

    @task
    def reporting_task(self) -> Task:
        return Task(config=self.tasks_config["reporting_task"])

    @crew
    def crew(self) -> Crew:
        return Crew(
            agents=self.agents,
            tasks=self.tasks,
            process=Process.sequential,
            verbose=True,
        )
```

## 6. Run

```bash
crewai install  # install deps
crewai run      # execute
```

## 7. CrewAI Flows (Advanced Orchestration)

For event-driven multi-crew pipelines:

```python
from pydantic import BaseModel
from crewai.flow import Flow, listen, start

class ResearchState(BaseModel):
    topic: str = ""
    report: str = ""

class ResearchFlow(Flow[ResearchState]):
    @start()
    def set_topic(self):
        self.state.topic = "AI Agents 2026"

    @listen(set_topic)
    def run_research(self):
        result = ResearchCrew().crew().kickoff(
            inputs={"topic": self.state.topic}
        )
        self.state.report = result.raw

    @listen(run_research)
    def save_report(self):
        with open("output/report.md", "w") as f:
            f.write(self.state.report)
```

## 8. Key Concepts

| Concept | Description |
|---------|-------------|
| `Process.sequential` | Tasks run in order |
| `Process.hierarchical` | Manager agent delegates tasks |
| `@agent` decorator | Maps YAML agent config to Python |
| `@task` decorator | Maps YAML task config to Python |
| `@crew` decorator | Assembles agents + tasks |
| `@start` / `@listen` | Flow event decorators |
| `output_pydantic` | Structured output via Pydantic model |
| `guardrail` | Validate task output, retry on fail |
| `memory=True` | Short/long-term memory across runs |

## 9. Custom Tools

```python
from crewai_tools import BaseTool

class MyCustomTool(BaseTool):
    name: str = "My Tool"
    description: str = "Does something useful"

    def _run(self, argument: str) -> str:
        return f"Processed: {argument}"
```

## 10. .env Setup

```
MODEL=openai/gpt-4o
OPENAI_API_KEY=sk-...
SERPER_API_KEY=...  # for web search
```

## 11. Tips

- Use `verbose=True` for debugging agent decisions
- `allow_delegation=False` for deterministic workflows
- `planning=True` adds pre-execution planning phase
- `max_rpm=30` prevents API rate limiting
- Use `Process.hierarchical` when tasks order is unknown upfront
- Token costs multiply with each agent — optimize agent count
