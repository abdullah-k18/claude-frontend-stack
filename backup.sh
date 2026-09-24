#!/usr/bin/env bash
set -euo pipefail
OUT_DIR="${1:-$HOME/claude-skill-backups}"
TIMESTAMP="$(date +%Y%m%d-%H%M%S)"
mkdir -p "$OUT_DIR"
ARCHIVE="$OUT_DIR/claude-skills-$TIMESTAMP.tar.gz"
tar -czf "$ARCHIVE" -C "$HOME" .agents/skills .claude/skills
echo "Created: $ARCHIVE"
