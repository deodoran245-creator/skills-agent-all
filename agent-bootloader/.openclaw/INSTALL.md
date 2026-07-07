# OpenClaw Installation

```bash
git clone --recurse-submodules https://github.com/Kairox-Agents/agent-bootloader.git ~/.agentBootstrap
bash ~/.agentBootstrap/bootstrap.sh --platform=openclaw
```

Skills will be symlinked to `~/.openclaw/skills/`.

Alternatively, add to your OpenClaw config's `skills.load.extraDirs`:

```json
{
  "skills": {
    "load": {
      "extraDirs": ["~/.agentBootstrap/skills"]
    }
  }
}
```
