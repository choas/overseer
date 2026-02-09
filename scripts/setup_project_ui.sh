#!/bin/bash
# Setup the UI sub-project (ui/)
# Usage: ./setup_project_ui.sh

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"
UI_DIR="$PROJECT_ROOT/ui"

if [ ! -d "$UI_DIR" ]; then
  echo "ERROR: ui/ directory not found at $UI_DIR"
  exit 1
fi

echo "Installing npm dependencies..."
npm install --prefix "$UI_DIR"

echo "Building UI..."
npm run build --prefix "$UI_DIR"

echo "Type-checking..."
npm run typecheck --prefix "$UI_DIR"

echo "UI setup complete."
