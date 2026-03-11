#!/bin/bash
# mem0 Memory Skill for Claude Code — One-line installer
#
# Usage:
#   curl -fsSL https://raw.githubusercontent.com/Rudrajmehta/mem0-claude-skills/main/install.sh | bash
#
# Or clone and run locally:
#   bash install.sh

set -e

SKILL_DIR="$HOME/.claude/skills/memory"
REPO_URL="https://github.com/Rudrajmehta/mem0-claude-skills"
BRANCH="main"

echo ""
echo "  mem0 Memory Skill for Claude Code"
echo "  ──────────────────────────────────"
echo ""

# Check if Claude Code is available
if ! command -v claude &>/dev/null; then
  echo "  Warning: 'claude' CLI not found. Install Claude Code first."
  echo "  https://claude.com/claude-code"
  echo ""
fi

# Check if skill already exists
if [ -d "$SKILL_DIR" ]; then
  echo "  Existing installation found at $SKILL_DIR"
  read -p "  Overwrite? (y/N) " -n 1 -r
  echo ""
  if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo "  Aborted."
    exit 0
  fi
  rm -rf "$SKILL_DIR"
fi

# Install
echo "  Installing to $SKILL_DIR ..."

if command -v git &>/dev/null; then
  # Clone repo to temp dir and copy skill files
  TMPDIR=$(mktemp -d)
  git clone --depth 1 --branch "$BRANCH" "$REPO_URL" "$TMPDIR" 2>/dev/null
  mkdir -p "$SKILL_DIR"
  cp -r "$TMPDIR/skills/memory/"* "$SKILL_DIR/"
  rm -rf "$TMPDIR"
else
  # Fallback: download tarball
  mkdir -p "$SKILL_DIR"
  curl -fsSL "$REPO_URL/archive/refs/heads/$BRANCH.tar.gz" | \
    tar -xz --strip-components=2 -C "$SKILL_DIR" "mem0-claude-skills-$BRANCH/skills/memory"
fi

# Make scripts executable
chmod +x "$SKILL_DIR/scripts/"*.sh 2>/dev/null || true

echo ""
echo "  Installed successfully!"
echo ""
echo "  Next steps:"
echo "  1. Open Claude Code"
echo "  2. Run: /memory setup"
echo "  3. Enter your mem0 API key (get one at https://app.mem0.ai)"
echo ""
echo "  That's it — mem0 memory is ready in under 60 seconds."
echo ""
