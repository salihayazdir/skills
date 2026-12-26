#!/bin/bash
# Links the skills in this repo into ~/.claude/skills.
#   ./install.sh          links every type
#   ./install.sh dev      links only the types you name
# Safe to run again. It repairs broken links but never replaces a working skill
# that comes from somewhere else.
set -euo pipefail

repo="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
target="$HOME/.claude/skills"
mkdir -p "$target"

# Remove our own links whose skill was renamed or deleted.
for link in "$target"/*; do
  if [ -L "$link" ] && [ ! -e "$link" ]; then
    case "$(readlink "$link")" in
      "$repo"/*) rm "$link"; echo "removed  $(basename "$link") (no longer in the repo)" ;;
    esac
  fi
done

if [ $# -eq 0 ]; then
  set -- $(cd "$repo" && for d in */; do echo "${d%/}"; done)
fi

problems=0
for type in "$@"; do
  if [ ! -d "$repo/$type" ]; then
    echo "no such type: $type" >&2
    problems=1
    continue
  fi
  for file in "$repo/$type"/*/SKILL.md; do
    [ -e "$file" ] || continue
    skill="$(dirname "$file")"
    name="$(basename "$skill")"
    link="$target/$name"
    if [ -L "$link" ] && [ "$(readlink "$link")" = "$skill" ]; then
      echo "ok       $name"
    elif [ -L "$link" ] && [ ! -e "$link" ]; then
      rm "$link"
      ln -s "$skill" "$link"
      echo "repaired $name"
    elif [ -e "$link" ]; then
      echo "skipped  $name: $link already exists and isn't a link to $skill" >&2
      problems=1
    else
      ln -s "$skill" "$link"
      echo "linked   $name"
    fi
  done
done
exit $problems
