#!/usr/bin/env bash
# agent-bootloader — Cross-platform skill pack installer
# Usage: curl -fsSL https://raw.githubusercontent.com/Kairox-Agents/agent-bootloader/main/bootstrap.sh | bash
#
# Options:
#   --platform=<name>    Install for specific platform only (openclaw, claude-code, codex, cursor, gemini)
#   --path=<dir>         Install to custom directory
#   --update             Update existing installation
#   --list               List installed skills without installing

set -euo pipefail

VERSION="1.0.0"
REPO="https://github.com/Kairox-Agents/agent-bootloader.git"
PACK_DIR="${AGENT_BOOTSTRAP_DIR:-$HOME/.agent-bootloader}"

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

log()   { echo -e "${GREEN}✓${NC} $1"; }
warn()  { echo -e "${YELLOW}!${NC} $1"; }
error() { echo -e "${RED}✗${NC} $1" >&2; }
info()  { echo -e "${BLUE}→${NC} $1"; }

# Parse arguments
PLATFORM=""
CUSTOM_PATH=""
UPDATE=false
LIST=false

for arg in "$@"; do
  case $arg in
    --platform=*) PLATFORM="${arg#*=}" ;;
    --path=*)     CUSTOM_PATH="${arg#*=}" ;;
    --update)     UPDATE=true ;;
    --list)       LIST=true ;;
    --help|-h)
      echo "agent-bootloader v${VERSION} — AI Agent Skill Pack Installer"
      echo ""
      echo "Usage: bootstrap.sh [OPTIONS]"
      echo ""
      echo "Options:"
      echo "  --platform=<name>  Install for specific platform (openclaw, claude-code, codex, cursor, gemini)"
      echo "  --path=<dir>       Install to custom skills directory"
      echo "  --update           Update existing installation"
      echo "  --list             List installed skills"
      echo "  --help             Show this help"
      exit 0
      ;;
  esac
done

# Detect installed platforms
detect_platforms() {
  local platforms=()
  [ -d "$HOME/.openclaw" ]  && platforms+=("openclaw")
  [ -d "$HOME/.claude" ]    && platforms+=("claude-code")
  [ -d "$HOME/.codex" ]     && platforms+=("codex")
  [ -d "$HOME/.cursor" ]    && platforms+=("cursor")
  [ -d "$HOME/.gemini" ]    && platforms+=("gemini")
  
  if [ ${#platforms[@]} -eq 0 ]; then
    platforms+=("generic")
  fi
  
  echo "${platforms[@]}"
}

# Get skills directory for a platform
get_skills_dir() {
  case "$1" in
    openclaw)    echo "$HOME/.openclaw/skills" ;;
    claude-code) echo "$HOME/.claude/skills" ;;
    codex)       echo "$HOME/.codex/skills" ;;
    cursor)      echo "$HOME/.cursor/skills" ;;
    gemini)      echo "$HOME/.gemini/skills" ;;
    generic)     echo "$HOME/.agent-skills" ;;
    *)           echo "$HOME/.agent-skills" ;;
  esac
}

# Clone or update the pack
install_pack() {
  if [ -d "$PACK_DIR" ]; then
    if [ "$UPDATE" = true ]; then
      info "Updating agent-bootloader..."
      cd "$PACK_DIR"
      git pull --recurse-submodules --quiet
      git submodule update --init --recursive --quiet
      log "Updated to latest"
    else
      info "agent-bootloader already installed at $PACK_DIR"
      info "Use --update to pull latest changes"
    fi
  else
    info "Cloning agent-bootloader v${VERSION}..."
    git clone --recurse-submodules --quiet "$REPO" "$PACK_DIR"
    log "Cloned to $PACK_DIR"
  fi
}

# Symlink skills to a platform's skills directory
link_skills() {
  local target_dir="$1"
  local platform="$2"
  local count=0
  
  mkdir -p "$target_dir"
  
  for skill_dir in "$PACK_DIR"/skills/*/; do
    [ -d "$skill_dir" ] || continue
    local skill_name
    skill_name=$(basename "$skill_dir")
    local target="$target_dir/$skill_name"
    
    # Skip if it's just a placeholder (submodule not initialized)
    if [ ! -f "$skill_dir/SKILL.md" ]; then
      warn "$skill_name — SKILL.md not found (submodule may need init)"
      continue
    fi
    
    # Remove existing link/dir
    if [ -L "$target" ] || [ -d "$target" ]; then
      rm -rf "$target"
    fi
    
    ln -s "$skill_dir" "$target"
    count=$((count + 1))
  done
  
  log "$platform: $count skills linked to $target_dir"
}

# List installed skills
list_skills() {
  if [ ! -d "$PACK_DIR/skills" ]; then
    error "agent-bootloader not installed. Run without --list first."
    exit 1
  fi
  
  echo ""
  echo "🎒 agent-bootloader v${VERSION} — Installed Skills"
  echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
  
  for skill_dir in "$PACK_DIR"/skills/*/; do
    [ -d "$skill_dir" ] || continue
    local name
    name=$(basename "$skill_dir")
    if [ -f "$skill_dir/SKILL.md" ]; then
      echo -e "  ${GREEN}✓${NC} $name"
    else
      echo -e "  ${RED}✗${NC} $name (missing SKILL.md)"
    fi
  done
  
  echo ""
  exit 0
}

# Main
main() {
  echo ""
  echo "🎒 agent-bootloader v${VERSION}"
  echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━"
  echo ""
  
  # List mode
  if [ "$LIST" = true ]; then
    list_skills
  fi
  
  # Check for git
  if ! command -v git &>/dev/null; then
    error "git is required. Install it first."
    exit 1
  fi
  
  # Clone/update
  install_pack
  
  # Custom path mode
  if [ -n "$CUSTOM_PATH" ]; then
    link_skills "$CUSTOM_PATH" "custom"
    echo ""
    log "Done! Skills installed to $CUSTOM_PATH"
    return
  fi
  
  # Specific platform mode
  if [ -n "$PLATFORM" ]; then
    local dir
    dir=$(get_skills_dir "$PLATFORM")
    link_skills "$dir" "$PLATFORM"
    echo ""
    log "Done! Skills installed for $PLATFORM"
    return
  fi
  
  # Auto-detect platforms
  local platforms
  platforms=$(detect_platforms)
  info "Detected platforms: $platforms"
  echo ""
  
  for platform in $platforms; do
    local dir
    dir=$(get_skills_dir "$platform")
    link_skills "$dir" "$platform"
  done
  
  echo ""
  log "agent-bootloader v${VERSION} installed!"
  echo ""
  echo "  To update:  bootstrap.sh --update"
  echo "  To list:    bootstrap.sh --list"
  echo ""
  echo "  Tell your agent: \"Run the skill-pack-onboard skill to see what's available.\""
  echo ""
}

main "$@"
