#!/usr/bin/env bash
# Safe to re-run: update.sh calls this to pull the latest versions.
set -euo pipefail
REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
AGENT_DIR="${HOME}/.agents/skills"
CLAUDE_DIR="${HOME}/.claude/skills"

command -v npx >/dev/null 2>&1 || { echo "Node.js/npm is required."; exit 1; }

# -g installs for every project. Without it, skills land in the current folder.
add_skills() {
  local source="$1"; shift
  echo "Installing from $source..."
  npx -y skills add "$source" -g -a claude-code -y --skill "$@" </dev/null
}

add_skills nextlevelbuilder/ui-ux-pro-max-skill ui-ux-pro-max brand design design-system ui-styling banner-design slides
# Opt-in: a skills.sh scanner rates this one Critical Risk, and it adds a Stop hook
# that runs its own script. Read https://skills.sh/Leonxlnx/taste-skill first.
if [ "${INCLUDE_TASTE:-0}" = "1" ]; then
  add_skills Leonxlnx/taste-skill design-taste-frontend
fi
add_skills secondsky/claude-skills aceternity-ui
add_skills clerk/skills '*'
add_skills meta/astryx astryx
add_skills lucasmarkes/hairline hairline-create hairline-adopt
add_skills heydamir/unslop unslop
add_skills Nutlope/hallmark hallmark

echo "Installing custom advanced-web-animation..."
mkdir -p "$AGENT_DIR/advanced-web-animation" "$CLAUDE_DIR"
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

# The astryx skill only points the agent at this CLI. It needs Node 22.13+.
echo "Installing Astryx CLI..."
npm i -g @astryxdesign/cli || echo "WARNING: Astryx CLI install failed. Run: npm i -g @astryxdesign/cli"

# 21st MCP (formerly Magic MCP). Sign-in is interactive, so no key is stored here.
if command -v claude >/dev/null 2>&1; then
  if claude mcp get 21st >/dev/null 2>&1; then
    echo "21st MCP already configured."
  else
    claude mcp add --scope user --transport http 21st https://21st.dev/api/mcp
  fi
else
  echo "WARNING: claude not found; skipping 21st MCP."
fi

echo
echo "Core setup complete."
echo "Optional interactive setup:"
echo "  npx motion-ai"
echo "  claude mcp add --transport http watermelon-ui https://mcp.watermelon.sh/mcp"
echo
echo "Verify with: ./scripts/verify.sh"

# Sign-in opens a browser, so only offer it to someone at a terminal.
if command -v claude >/dev/null 2>&1 && claude mcp get 21st 2>/dev/null | grep -q "Needs authentication"; then
  echo
  answer=""
  if [ -t 0 ]; then
    read -r -p "Sign in to 21st.dev now? [y/N] " answer || true
  fi
  case "$answer" in
    y|Y|yes|YES) claude mcp login 21st || echo "Sign-in did not finish. Retry with: claude mcp login 21st" ;;
    *) echo "Sign in to 21st.dev any time with: claude mcp login 21st" ;;
  esac
fi
