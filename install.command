#!/usr/bin/env bash
# Higher Education Plugin — one-click installer for macOS.
# Double-click this file in Finder, or run it from Terminal.

set -euo pipefail

REPO_URL="https://github.com/mzrascoff/higher-ed-cowork-plugins.git"
PLUGIN_NAME="higher-education"
PLUGINS_DIR="$HOME/.claude/plugins"
INSTALL_DIR="$PLUGINS_DIR/$PLUGIN_NAME"

# When double-clicked from Finder, the script runs from $HOME. Resolve our own
# directory so we can detect "running from inside the cloned repo".
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

bold()  { printf "\033[1m%s\033[0m\n" "$*"; }
green() { printf "\033[32m%s\033[0m\n" "$*"; }
red()   { printf "\033[31m%s\033[0m\n" "$*"; }
gray()  { printf "\033[90m%s\033[0m\n" "$*"; }

echo
bold "Higher Education Plugin — Installer"
gray  "Installs into: $INSTALL_DIR"
echo

if [[ ! -d "$HOME/.claude" ]]; then
  red "Could not find ~/.claude. Is Claude Desktop or Claude Code installed?"
  red "Open Claude Desktop at least once, then re-run this installer."
  echo
  read -n 1 -s -r -p "Press any key to close..."
  exit 1
fi

mkdir -p "$PLUGINS_DIR"

# Detect whether we're inside a clone of the repo (plugin.json present alongside).
if [[ -f "$SCRIPT_DIR/.claude-plugin/plugin.json" ]]; then
  bold "Installing from local copy at $SCRIPT_DIR"
  if [[ -e "$INSTALL_DIR" ]]; then
    BACKUP="$INSTALL_DIR.bak.$(date +%Y%m%d-%H%M%S)"
    gray "Existing install found — moving to $BACKUP"
    mv "$INSTALL_DIR" "$BACKUP"
  fi
  mkdir -p "$INSTALL_DIR"
  # Copy everything except the installer itself and macOS metadata.
  rsync -a \
    --exclude='.git' \
    --exclude='.DS_Store' \
    --exclude='install.command' \
    --exclude='install.sh' \
    "$SCRIPT_DIR"/ "$INSTALL_DIR"/
else
  bold "Downloading plugin from GitHub..."
  if ! command -v git >/dev/null 2>&1; then
    red "git is required but not found. Install Xcode Command Line Tools:"
    red "  xcode-select --install"
    echo
    read -n 1 -s -r -p "Press any key to close..."
    exit 1
  fi
  if [[ -d "$INSTALL_DIR/.git" ]]; then
    gray "Updating existing clone..."
    git -C "$INSTALL_DIR" fetch --quiet origin
    git -C "$INSTALL_DIR" reset --quiet --hard origin/HEAD
  else
    if [[ -e "$INSTALL_DIR" ]]; then
      BACKUP="$INSTALL_DIR.bak.$(date +%Y%m%d-%H%M%S)"
      gray "Existing non-git install found — moving to $BACKUP"
      mv "$INSTALL_DIR" "$BACKUP"
    fi
    git clone --quiet --depth 1 "$REPO_URL" "$INSTALL_DIR"
  fi
fi

# Register as a known marketplace so Claude Desktop / Code can find updates.
KNOWN="$PLUGINS_DIR/known_marketplaces.json"
if command -v python3 >/dev/null 2>&1; then
  python3 - "$KNOWN" "$INSTALL_DIR" <<'PY' || true
import json, os, sys, datetime
path, install_dir = sys.argv[1], sys.argv[2]
data = {}
if os.path.exists(path):
    try:
        with open(path) as f: data = json.load(f)
    except Exception: data = {}
data["higher-ed-cowork-plugins"] = {
    "source": {"source": "github", "repo": "mzrascoff/higher-ed-cowork-plugins"},
    "installLocation": install_dir,
    "lastUpdated": datetime.datetime.now(datetime.timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ"),
}
with open(path, "w") as f: json.dump(data, f, indent=2)
PY
fi

echo
green "Installed successfully."
echo
bold "Next steps:"
echo "  1. Open Claude Desktop (or restart it if already running)."
echo "  2. In Cowork, the Higher Education plugin's skills and commands will"
echo "     be available automatically. Try /syllabus or /grant-narrative."
echo
gray "Installed at: $INSTALL_DIR"
echo
read -n 1 -s -r -p "Press any key to close..."
echo
