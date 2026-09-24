#!/usr/bin/env bash
set -euo pipefail
REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
AGENT_DIR="${HOME}/.agents/skills"

npx skills add https://github.com/nextlevelbuilder/ui-ux-pro-max-skill --skill ui-ux-pro-max
npx skills add https://github.com/Leonxlnx/taste-skill --skill design-taste-frontend
npx skills add https://github.com/secondsky/claude-skills --skill aceternity-ui
npx skills add clerk/skills

mkdir -p "$AGENT_DIR/advanced-web-animation"
cp "$REPO_DIR/skills/advanced-web-animation/SKILL.md" "$AGENT_DIR/advanced-web-animation/SKILL.md"
echo "Updated."
