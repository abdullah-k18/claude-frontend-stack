#!/usr/bin/env bash
set -uo pipefail
echo "== Claude Frontend Stack =="
missing=0
report() { if "${@:2}" >/dev/null 2>&1; then echo "[OK] $1"; else echo "[MISS] $1"; missing=1; fi; }

for skill in ui-ux-pro-max brand design design-system ui-styling banner-design slides \
  aceternity-ui \
  clerk-setup clerk-cli clerk-custom-ui clerk-nextjs-patterns clerk-backend-api clerk-orgs clerk-webhooks clerk-testing \
  astryx hairline-create hairline-adopt unslop hallmark advanced-web-animation; do
  report "$skill" test -f "$HOME/.claude/skills/$skill/SKILL.md"
done
if [ "${INCLUDE_TASTE:-0}" = "1" ]; then
  report design-taste-frontend test -f "$HOME/.claude/skills/design-taste-frontend/SKILL.md"
fi
report "astryx CLI" command -v astryx
report "21st MCP (configured)" claude mcp get 21st

if command -v claude >/dev/null 2>&1; then echo; claude mcp list || true; fi
exit "$missing"
