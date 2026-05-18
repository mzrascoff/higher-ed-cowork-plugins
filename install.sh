#!/usr/bin/env bash
# Higher Education Plugin — installer for macOS / Linux.
# Usage:
#   ./install.sh
#   curl -fsSL https://raw.githubusercontent.com/mzrascoff/higher-ed-cowork-plugins/main/install.sh | bash

exec "$(cd "$(dirname "${BASH_SOURCE[0]:-$0}")" && pwd)/install.command" "$@" 2>/dev/null || {
  # When piped through curl|bash, BASH_SOURCE isn't a real path. Fall back to
  # downloading the canonical installer and executing it.
  TMP="$(mktemp -t higher-ed-install.XXXXXX)"
  curl -fsSL https://raw.githubusercontent.com/mzrascoff/higher-ed-cowork-plugins/main/install.command -o "$TMP"
  chmod +x "$TMP"
  bash "$TMP"
  rm -f "$TMP"
}
