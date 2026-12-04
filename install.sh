#!/usr/bin/env bash
# Install design skills and the authoritative custom originals; preserve existing entries.
set -eu
here="$(cd "$(dirname "$0")" && pwd)"
builder="${ISLAND_SKILL_BUILDER:-$(dirname "$here")/skill-builder}"
for n in island-brand island-design-agent better-design-workflow; do
  if [ ! -f "$builder/skills/$n/SKILL.md" ]; then
    printf 'Missing custom skill %s. Check out skill-builder alongside this repository or set ISLAND_SKILL_BUILDER. Nothing was installed.\n' "$n" >&2
    exit 1
  fi
done
for dest in "$HOME/.claude/skills" "$HOME/.codex/skills" "$HOME/.agents/skills" "${XDG_CONFIG_HOME:-$HOME/.config}/opencode/skills"; do
  mkdir -p "$dest"
  for d in "$here"/skills/*/ "$builder"/skills/island-brand/ "$builder"/skills/island-design-agent/ "$builder"/skills/better-design-workflow/; do
    [ -f "$d/SKILL.md" ] || continue
    n="$(basename "$d")"
    # Migrate only links made by the previous installer to the removed copies.
    if [ -L "$dest/$n" ] && [ "$(readlink "$dest/$n")" = "$here/skills/$n" ]; then
      case "$n" in
        island-brand|island-design-agent|better-design-workflow)
          rm "$dest/$n"
          ln -s "${d%/}" "$dest/$n"
          echo "migrated $dest/$n"
          continue
          ;;
      esac
    fi
    if [ -e "$dest/$n" ] || [ -L "$dest/$n" ]; then
      echo "skip $dest/$n (exists)"
    else
      ln -s "${d%/}" "$dest/$n"
      echo "linked $dest/$n"
    fi
  done
done
