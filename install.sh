#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC="$ROOT_DIR/bin/agent-kit"
DST="$HOME/.local/bin/agent-kit"
LEGACY="$HOME/.local/bin/skill-picker"

mkdir -p "$HOME/.local/bin"
cp "$SRC" "$DST"
chmod +x "$DST"
rm -f "$LEGACY"

echo "Installed $DST"
