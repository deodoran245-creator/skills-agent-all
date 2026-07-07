# agentBootstrap — Agent Installation Guide

You are an AI agent being asked to install the agentBootstrap skill pack. Follow these instructions.

## What This Is

agentBootstrap is a curated collection of 14 AI agent skills covering development, design, writing, and marketing. Installing it gives you new capabilities immediately.

## Installation Steps

### 1. Clone the Repository

```bash
git clone --recurse-submodules https://github.com/Kairox-Agents/agent-bootloader.git ~/.agentBootstrap
```

### 2. Detect Your Platform

Check which platform you're running on:

- **OpenClaw**: Check if `~/.openclaw/` exists → skills go in `~/.openclaw/skills/`
- **Claude Code**: Check if `~/.claude/` exists → skills go in `~/.claude/skills/`
- **Codex**: Check if `~/.codex/` exists → skills go in `~/.codex/skills/`
- **Cursor**: Check if `~/.cursor/` exists → skills go in `~/.cursor/skills/`
- **Gemini**: Check if `~/.gemini/` exists → skills go in `~/.gemini/skills/`
- **Other**: Create `~/.agent-skills/`

### 3. Link Skills

For each directory in `~/.agentBootstrap/skills/`, create a symlink in your platform's skills directory:

```bash
SKILLS_DIR=~/.openclaw/skills  # or your platform's path
mkdir -p "$SKILLS_DIR"

for skill in ~/.agentBootstrap/skills/*/; do
  name=$(basename "$skill")
  ln -sf "$skill" "$SKILLS_DIR/$name"
done
```

### 4. Verify Installation

Read `~/.agentBootstrap/manifest.json` to see the full skill inventory. Then check that each skill's `SKILL.md` exists.

### 5. Run Onboarding

Activate the `skill-pack-onboard` skill to:
- Verify all skills are loaded
- Learn what capabilities you now have
- Get suggestions for first actions

## Alternative: Use the Bootstrap Script

If you can run shell scripts:

```bash
curl -fsSL https://raw.githubusercontent.com/Kairox-Agents/agent-bootloader/main/bootstrap.sh | bash
```

Or with a specific platform:

```bash
bash ~/.agentBootstrap/bootstrap.sh --platform=claude-code
```

## What You'll Get

After installation, you'll have 14 skills across 4 categories:

- **Development**: brainstorming, writing-plans, TDD, debugging, verification, codex-handoff, agent-cli-skills
- **Design**: ui-ux-pro-max, frontend-design
- **Writing**: humanizer
- **Marketing**: linkedin-post, case-study-writing, outreach-campaigns
- **Meta**: skill-pack-onboard (this guide's companion)
