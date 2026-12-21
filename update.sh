#!/usr/bin/env bash
# Re-running the installer fetches the latest version of everything.
set -euo pipefail
exec bash "$(dirname "${BASH_SOURCE[0]}")/install.sh"
