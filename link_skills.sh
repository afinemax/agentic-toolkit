#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILLS_DIR="$REPO_DIR/skills"
TARGET_DIR="$HOME/.agents/skills"

mkdir -p "$TARGET_DIR"

for dir in "$SKILLS_DIR"/*/; do
    name="$(basename "$dir")"
    target="$TARGET_DIR/$name"

    if [[ ! -f "$dir/SKILL.md" ]]; then
        echo "SKIPPED: $name (missing SKILL.md)"
        continue
    fi

    if [[ -e "$target" && ! -L "$target" ]]; then
        echo "SKIPPED: $name (existing non-symlink)"
        continue
    fi

    ln -sfnT "${dir%/}" "$target"
    echo "LINKED: $name"
done
