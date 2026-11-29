#!/usr/bin/env bash
# Link skills from this repo into a project (default) or globally.
#
#   ./install.sh <project-path> [skill ...]   link into <project>/.claude/skills (all skills if none named)
#   ./install.sh --global [skill ...]         link into ~/.claude/skills
#   ./install.sh --list                       list available skills
#
# Existing entries are skipped, never overwritten. Symlinks: edits in this repo apply immediately.
set -euo pipefail
root="$(cd "$(dirname "$0")" && pwd)"

available() { for d in "$root"/skills/*/*/; do basename "$d"; done; }
path_of()   { for d in "$root"/skills/*/"$1"/; do [ -d "$d" ] && { echo "${d%/}"; return 0; }; done; return 1; }

case "${1:-}" in
  ""|-h|--help) sed -n '2,9p' "$0"; exit 0 ;;
  --list) available; exit 0 ;;
  --global) dest="${CLAUDE_SKILLS_DIR:-$HOME/.claude/skills}"; shift ;;
  *) [ -d "$1" ] || { echo "no such project folder: $1" >&2; exit 1; }
     dest="$(cd "$1" && pwd)/.claude/skills"; shift ;;
esac

if [ "$#" -gt 0 ]; then names=("$@"); else names=($(available)); fi
mkdir -p "$dest"
for name in "${names[@]}"; do
  src="$(path_of "$name")" || { echo "unknown skill: $name" >&2; continue; }
  if [ -e "$dest/$name" ] || [ -L "$dest/$name" ]; then echo "skip   $name (already exists)"
  else ln -s "$src" "$dest/$name" && echo "linked $name -> $dest"; fi
done
