#!/usr/bin/env bash
set -euo pipefail
echo "== Claude Frontend Stack =="
for skill in ui-ux-pro-max design-taste-frontend aceternity-ui clerk-setup clerk-cli clerk-custom-ui clerk-nextjs-patterns clerk-backend-api clerk-orgs clerk-webhooks clerk-testing advanced-web-animation; do
  if [ -f "$HOME/.agents/skills/$skill/SKILL.md" ]; then echo "[OK] $skill"; else echo "[MISS] $skill"; fi
done
if [ -L "$HOME/.claude/skills/advanced-web-animation" ]; then echo "[OK] advanced-web-animation symlink"; else echo "[MISS] advanced-web-animation symlink"; fi
if command -v claude >/dev/null 2>&1; then echo; claude mcp list || true; fi
