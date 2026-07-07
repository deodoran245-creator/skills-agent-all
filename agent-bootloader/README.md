# 🎒 agentBootstrap

**A curated starter pack of AI agent skills. One URL, one command — your agent is ready.**

agentBootstrap bundles 14 battle-tested skills across coding, design, writing, and marketing into a single installable pack. It works with any platform that supports the [AgentSkills](https://agentskills.io) open standard — Claude Code, OpenClaw, Codex, Cursor, Gemini CLI, and more.

## Why This Exists

Every time you spin up a new AI agent, you start from scratch. No skills, no workflow, no muscle memory. You spend the first hour installing skills one by one, configuring them, and hoping they work together.

agentBootstrap fixes this. It's an opinionated, curated set of skills that complement each other — development workflow skills that chain together (brainstorm → plan → implement → verify), design skills that cover UI end-to-end, and marketing skills for turning codebases into content.

## What's Inside

### 🔨 Development & Workflow (7 skills)

| Skill | Description | Source |
|-------|-------------|--------|
| **brainstorming** | Collaborative design before implementation | [superpowers](https://github.com/obra/superpowers) |
| **writing-plans** | Specs → bite-sized implementation plans | [superpowers](https://github.com/obra/superpowers) |
| **test-driven-development** | Strict Red-Green-Refactor TDD | [superpowers](https://github.com/obra/superpowers) |
| **systematic-debugging** | Root-cause-first debugging | [superpowers](https://github.com/obra/superpowers) |
| **verification-before-completion** | Evidence before claims | [superpowers](https://github.com/obra/superpowers) |
| **codex-handoff** | Offload plans to Codex CLI | [codex-handoff](https://github.com/philipbankier/codex-handoff) |
| **agent-cli-skills** | CLI productivity for agents | [agent-cli-skills](https://github.com/philipbankier/agent-cli-skills) |

### 🎨 Design & Frontend (2 skills)

| Skill | Description | Source |
|-------|-------------|--------|
| **ui-ux-pro-max** | 50+ styles, 161 palettes, 57 fonts, 99 UX guidelines | [ui-ux-pro-max](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill) |
| **frontend-design** | Production-grade frontend, no generic AI aesthetics | [Anthropic](https://github.com/anthropics/claude-code) |

### ✍️ Writing (1 skill)

| Skill | Description | Source |
|-------|-------------|--------|
| **humanizer** | Remove AI writing patterns, sound human | [humanizer](https://github.com/blader/humanizer) |

### 📈 Marketing & Sales (3 skills)

| Skill | Description | Source |
|-------|-------------|--------|
| **linkedin-post** | Generate LinkedIn posts from codebases | First-party |
| **case-study-writing** | B2B case studies with STAR framework | First-party |
| **outreach-campaigns** | Cold email campaigns via Instantly | First-party |

### 🧭 Meta (1 skill)

| Skill | Description |
|-------|-------------|
| **skill-pack-onboard** | Verifies installation, explains capabilities, suggests first actions |

## Installation

### Method 1: Tell Your Agent (Easiest)

Just tell your AI agent:

> "Install the agentBootstrap skill pack from https://github.com/Kairox-Agents/agent-bootloader"

Your agent will read the `bootstrap.md` file and follow the instructions.

### Method 2: One-Line Install

```bash
curl -fsSL https://raw.githubusercontent.com/Kairox-Agents/agent-bootloader/main/bootstrap.sh | bash
```

This auto-detects your installed platforms and symlinks all skills.

### Method 3: Specific Platform

```bash
# Clone first
git clone --recurse-submodules https://github.com/Kairox-Agents/agent-bootloader.git ~/.agentBootstrap

# Then install for your platform
bash ~/.agentBootstrap/bootstrap.sh --platform=claude-code
bash ~/.agentBootstrap/bootstrap.sh --platform=openclaw
bash ~/.agentBootstrap/bootstrap.sh --platform=codex
bash ~/.agentBootstrap/bootstrap.sh --platform=cursor
bash ~/.agentBootstrap/bootstrap.sh --platform=gemini
```

### Method 4: Manual

```bash
git clone --recurse-submodules https://github.com/Kairox-Agents/agent-bootloader.git ~/.agentBootstrap

# Symlink to your skills directory (example: Claude Code)
for skill in ~/.agentBootstrap/skills/*/; do
  ln -sf "$skill" ~/.claude/skills/$(basename "$skill")
done
```

## Platform Support

| Platform | Skills Directory | Status |
|----------|-----------------|--------|
| Claude Code | `~/.claude/skills/` | ✅ Supported |
| OpenClaw | `~/.openclaw/skills/` | ✅ Supported |
| Codex CLI | `~/.codex/skills/` | ✅ Supported |
| Cursor | `~/.cursor/skills/` | ✅ Supported |
| Gemini CLI | `~/.gemini/skills/` | ✅ Supported |
| Any AgentSkills-compatible | Custom path | ✅ `--path=<dir>` |

## Updating

```bash
# Update the pack and all submodules
bash ~/.agentBootstrap/bootstrap.sh --update
```

Or manually:

```bash
cd ~/.agentBootstrap
git pull --recurse-submodules
git submodule update --init --recursive
```

## How It Works

agentBootstrap uses a mix of:

- **Git submodules** for third-party skills (humanizer, ui-ux-pro-max, codex-handoff, agent-cli-skills, frontend-design) — pinned to specific versions, updated on release
- **Vendored skills** cherry-picked from [superpowers](https://github.com/obra/superpowers) (brainstorming, writing-plans, TDD, debugging, verification) — adapted for standalone use
- **First-party skills** created for this pack (linkedin-post, case-study-writing, outreach-campaigns, skill-pack-onboard)

All skills follow the [AgentSkills](https://agentskills.io) open standard: a `SKILL.md` file with YAML frontmatter containing name and description.

## The Workflow

The development skills chain together naturally:

```
brainstorming → writing-plans → test-driven-development → verification-before-completion
                                        ↕
                              systematic-debugging
```

1. **brainstorming** — Design before you code. Explore approaches, get approval.
2. **writing-plans** — Turn the spec into bite-sized tasks with exact file paths.
3. **test-driven-development** — Implement each task with strict TDD.
4. **systematic-debugging** — When things go wrong, find root cause first.
5. **verification-before-completion** — Prove it works before claiming it's done.

## Contributing

Contributions welcome! Whether it's:

- 🐛 Bug fixes to existing skills
- 📝 Improvements to skill instructions
- 🆕 New skills (open an issue first to discuss)
- 📖 Documentation improvements
- 🧪 Testing on new platforms

### Adding a Skill

1. Create a directory in `skills/<skill-name>/`
2. Add a `SKILL.md` following the [AgentSkills spec](https://agentskills.io/specification)
3. Update `manifest.json`
4. Test on at least one platform
5. Open a PR

## Credits

This pack stands on the shoulders of:

- **[superpowers](https://github.com/obra/superpowers)** by Jesse Vincent — the brainstorming, planning, TDD, debugging, and verification skills
- **[humanizer](https://github.com/blader/humanizer)** by Blader — AI text humanization
- **[ui-ux-pro-max](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill)** by NextLevelBuilder — comprehensive UI/UX design intelligence
- **[frontend-design](https://github.com/anthropics/claude-code)** by Anthropic — production-grade frontend design
- **[AgentSkills](https://agentskills.io)** — the open standard that makes this all work

## License

MIT — see [LICENSE](LICENSE)

Individual submodule skills retain their original licenses. Check each submodule's repository for details.

---

**Built by [Philip Bankier](https://github.com/philipbankier)** — because every agent deserves a good start.
