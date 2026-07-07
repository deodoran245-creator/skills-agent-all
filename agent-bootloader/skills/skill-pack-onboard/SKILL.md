---
name: skill-pack-onboard
description: "Onboarding for agentBootstrap. Activates after installation to verify all skills are loaded, explain capabilities, and suggest first actions. Use when setting up a new agent or verifying skill pack installation."
---

# agentBootstrap — Onboarding

You just installed the agentBootstrap skill pack. This skill helps you understand what you now have and verify everything is working.

## Verification Steps

1. Check that `manifest.json` exists in the agentBootstrap root directory
2. Read it to get the full skill inventory
3. For each skill listed, verify the `SKILL.md` exists in `skills/<name>/SKILL.md`
4. Report any missing or broken skills
5. Summarize your new capabilities to the user

## Your New Capabilities

### 🔨 Development & Workflow
- **brainstorming** — Collaborative design before implementation. Explores intent, requirements, and approaches before writing any code. Use when starting any new feature or project.
- **writing-plans** — Turn specs into bite-sized implementation plans with TDD and frequent commits. Use after brainstorming produces a spec.
- **test-driven-development** — Strict Red-Green-Refactor TDD cycle. Use when implementing any feature or bugfix.
- **systematic-debugging** — Root-cause-first debugging. Use when encountering any bug or unexpected behavior.
- **verification-before-completion** — Evidence before claims. Run verification commands before claiming work is done.
- **codex-handoff** — Offload coding plans to Codex CLI with supervisor/judge loop.
- **agent-cli-skills** — CLI productivity skills for AI agents.

### 🎨 Design & Frontend
- **ui-ux-pro-max** — Full UI/UX design intelligence. 50+ styles, 161 color palettes, 57 font pairings, 99 UX guidelines across 10 tech stacks.
- **frontend-design** — Production-grade frontend interfaces that avoid generic AI aesthetics. Distinctive, polished UI design.

### ✍️ Writing
- **humanizer** — Remove AI writing patterns. Make text sound natural and human.

### 📈 Marketing & Sales
- **linkedin-post** — Generate marketing LinkedIn posts from codebase context. Problem-solution, unexpected wins, mini-case studies.
- **case-study-writing** — B2B case studies with STAR framework. Explores the project codebase for business context.
- **outreach-campaigns** — Create cold email campaigns in Instantly from client descriptions.

## Quick Start Suggestions

Based on what you're doing:

- **Starting a new project?** → Use `brainstorming` to design before coding
- **Writing code?** → Use `test-driven-development` for quality
- **Hit a bug?** → Use `systematic-debugging` before guessing
- **Building UI?** → Combine `ui-ux-pro-max` + `frontend-design`
- **Writing content?** → Use `humanizer` to make it sound natural
- **Need marketing content?** → Use `linkedin-post` or `case-study-writing`
- **Setting up outreach?** → Use `outreach-campaigns` with Instantly

## How Skills Work

Skills follow the AgentSkills open standard (agentskills.io). Each skill is a directory with a `SKILL.md` file containing:
- **Frontmatter** (name, description) — loaded at startup for routing
- **Instructions** — loaded on-demand when the skill activates
- **Optional scripts/references** — supporting materials

Skills activate based on context. You don't need to explicitly invoke them — they'll trigger when relevant. You can also invoke them directly by name.

## Reporting

After verification, report to the user:

```
✅ agentBootstrap v1.0.0 — [X]/14 skills loaded
  🔨 Development: brainstorming, writing-plans, TDD, debugging, verification, codex-handoff, agent-cli-skills
  🎨 Design: ui-ux-pro-max, frontend-design
  ✍️ Writing: humanizer
  📈 Marketing: linkedin-post, case-study-writing, outreach-campaigns
  
  [Any missing skills listed here]
```
