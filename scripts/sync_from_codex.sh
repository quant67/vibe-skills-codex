#!/usr/bin/env bash

set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SOURCE_DIR="${CODEX_HOME:-$HOME/.codex}/skills"
TARGET_DIR="$REPO_ROOT/skills"

mkdir -p "$TARGET_DIR"

for skill_dir in "$SOURCE_DIR"/vibe-*; do
  if [[ ! -d "$skill_dir" ]]; then
    continue
  fi

  skill_name="$(basename "$skill_dir")"
  rm -rf "$TARGET_DIR/$skill_name"
  cp -R "$skill_dir" "$TARGET_DIR/$skill_name"
  echo "Synced $skill_name -> $TARGET_DIR/$skill_name"
done

echo "Done."
