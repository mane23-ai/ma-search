#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
TARGET="${HOME}/.agents/skills/research"

mkdir -p "${HOME}/.agents/skills"

if [ -e "$TARGET" ] || [ -L "$TARGET" ]; then
  BACKUP="${HOME}/.agents/backups/research-$(date +%Y%m%d-%H%M%S)"
  mkdir -p "$(dirname "$BACKUP")"
  cp -R "$TARGET" "$BACKUP"
  rm -rf "$TARGET"
  echo "Backed up existing research skill to $BACKUP"
fi

mkdir -p "$TARGET"
rsync -a \
  --exclude '.git/' \
  --exclude '__pycache__/' \
  --exclude '*.pyc' \
  --exclude '.DS_Store' \
  "$ROOT_DIR/" "$TARGET/"

echo "Installed research skill to $TARGET"
