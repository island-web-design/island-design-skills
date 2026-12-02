#!/usr/bin/env bash
# Symlink every skill in this repo into the agent skill folders.
set -eu
here="$(cd "$(dirname "$0")" && pwd)"
for dest in "$HOME/.claude/skills" "$HOME/.codex/skills" "$HOME/.agents/skills" "${XDG_CONFIG_HOME:-$HOME/.config}/opencode/skills" "$HOME/.devin/skills"; do
  mkdir -p "$dest"
  for d in "$here"/skills/*/; do
    n="$(basename "$d")"
    if [ -e "$dest/$n" ] || [ -L "$dest/$n" ]; then echo "skip $dest/$n (exists)"; else ln -s "${d%/}" "$dest/$n"; echo "linked $dest/$n"; fi
  done
done
