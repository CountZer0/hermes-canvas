#!/usr/bin/env bash
set -euo pipefail

SRC_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DEST_DIR="${HERMES_HOME:-$HOME/.hermes}/plugins/hermes-canvas/dashboard"

if command -v rsync >/dev/null 2>&1; then
  mkdir -p "$DEST_DIR"
  rsync -a --delete "$SRC_DIR/dashboard/" "$DEST_DIR/"
else
  rm -rf "$DEST_DIR"
  mkdir -p "$DEST_DIR"
  cp -R "$SRC_DIR/dashboard/." "$DEST_DIR/"
fi

echo "Installed plugin to: $DEST_DIR"
echo "Restart dashboard so plugin_api.py routes are mounted: hermes dashboard --no-open"
