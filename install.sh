#!/usr/bin/env bash
# Install the epistemic-loop skill into a Hermes Agent skills directory.
# Usage: ./install.sh [target-skills-dir]
set -euo pipefail
SRC="$(cd "$(dirname "$0")" && pwd)/skills/epistemic-loop"
DEST="${1:-}"
if [ -z "$DEST" ]; then
  if [ -d "$HOME/.hermes/skills" ]; then DEST="$HOME/.hermes/skills"
  elif [ -d "${LOCALAPPDATA:-}/hermes/skills" ]; then DEST="$LOCALAPPDATA/hermes/skills"
  elif [ -d "$HOME/.hermes" ]; then DEST="$HOME/.hermes/skills"
  else echo "Hermes skills dir not found; pass it as argument" >&2; exit 1
  fi
fi
mkdir -p "$DEST/research"
rm -rf "$DEST/research/epistemic-loop"
cp -r "$SRC" "$DEST/research/epistemic-loop"
echo "Installed: $DEST/research/epistemic-loop/SKILL.md"
echo "Start a new Hermes session and check the skill index for 'epistemic-loop'."
