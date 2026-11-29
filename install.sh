#!/usr/bin/env bash
# Symlink every skill in this repo into ~/.claude/skills (existing names are skipped, never overwritten).
set -euo pipefail
root="$(cd "$(dirname "$0")" && pwd)"
dest="${CLAUDE_SKILLS_DIR:-$HOME/.claude/skills}"
mkdir -p "$dest"
for skill in "$root"/skills/*/*/; do
  name="$(basename "$skill")"
  if [ -e "$dest/$name" ] || [ -L "$dest/$name" ]; then
    echo "skip   $name (already exists)"
  else
    ln -s "${skill%/}" "$dest/$name" && echo "linked $name"
  fi
done
