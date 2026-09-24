#!/usr/bin/env bash
set -euo pipefail
REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
AGENT_DIR="${HOME}/.agents/skills"
CLAUDE_DIR="${HOME}/.claude/skills"

mkdir -p "$AGENT_DIR" "$CLAUDE_DIR"

command -v npx >/dev/null 2>&1 || { echo "Node.js/npm is required."; exit 1; }

echo "Installing UI/UX Pro Max..."
npx skills add https://github.com/nextlevelbuilder/ui-ux-pro-max-skill --skill ui-ux-pro-max

echo "Installing Design Taste Frontend..."
npx skills add https://github.com/Leonxlnx/taste-skill --skill design-taste-frontend

echo "Installing Aceternity UI..."
npx skills add https://github.com/secondsky/claude-skills --skill aceternity-ui

echo "Installing Clerk skills..."
npx skills add clerk/skills

echo "Installing custom advanced-web-animation..."
mkdir -p "$AGENT_DIR/advanced-web-animation"
cp "$REPO_DIR/skills/advanced-web-animation/SKILL.md" "$AGENT_DIR/advanced-web-animation/SKILL.md"

LINK="$CLAUDE_DIR/advanced-web-animation"
TARGET="$AGENT_DIR/advanced-web-animation"
if [ -L "$LINK" ]; then
  [ "$(readlink "$LINK")" = "$TARGET" ] || { rm "$LINK"; ln -s "$TARGET" "$LINK"; }
elif [ -e "$LINK" ]; then
  echo "WARNING: $LINK exists and is not a symlink; leaving it untouched."
else
  ln -s "$TARGET" "$LINK"
fi

echo
echo "Core setup complete."
echo "Optional interactive setup:"
echo "  npx motion-ai"
echo "  claude mcp add --transport http watermelon-ui https://mcp.watermelon.sh/mcp"
echo
echo "Verify with: ./scripts/verify.sh"
