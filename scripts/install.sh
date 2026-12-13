#!/usr/bin/env bash
# Install team-debate into one or more agent skills directories via symlinks.
# Source of truth is this skill's parent directory; agents only get links.
set -euo pipefail

SOURCE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SKILL_NAME="$(basename "$SOURCE_DIR")"

if [ "$#" -eq 0 ]; then
  echo "Usage: $0 <agent-skills-dir> [more-agent-skills-dirs...]" >&2
  exit 1
fi

for raw_target in "$@"; do
  target_dir="${raw_target/#\~/$HOME}"
  target_link="$target_dir/$SKILL_NAME"

  if [ ! -d "$target_dir" ]; then
    echo "SKIP  $target_dir (directory does not exist)"
    continue
  fi

  if [ -L "$target_link" ]; then
    existing="$(readlink "$target_link")"
    if [ "$existing" = "$SOURCE_DIR" ]; then
      echo "OK    $target_link -> $SOURCE_DIR"
    else
      echo "WARN  $target_link already links to $existing (expected $SOURCE_DIR)" >&2
    fi
    continue
  fi

  if [ -e "$target_link" ]; then
    echo "REFUSE $target_link is a real file/directory; back it up and remove it first." >&2
    continue
  fi

  ln -s "$SOURCE_DIR" "$target_link"
  echo "LINK  $target_link -> $SOURCE_DIR"
done
