#!/usr/bin/env bash
set -euo pipefail
ARCHIVE="${1:-}"
[ -f "$ARCHIVE" ] || { echo "Usage: ./restore.sh /path/to/backup.tar.gz"; exit 1; }
read -r -p "Restore ~/.agents/skills and ~/.claude/skills? [y/N] " answer
case "$answer" in y|Y|yes|YES) tar -xzf "$ARCHIVE" -C "$HOME"; echo "Restore complete.";; *) echo "Cancelled.";; esac
