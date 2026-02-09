#!/bin/bash
# Setup the Node host/MCP sub-project (host/)
# Usage: ./setup_project_host.sh

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"
HOST_DIR="$PROJECT_ROOT/host"

if [ ! -d "$HOST_DIR" ]; then
  echo "ERROR: host/ directory not found at $HOST_DIR"
  exit 1
fi

echo "Installing npm dependencies..."
npm install --prefix "$HOST_DIR"

echo "Building TypeScript..."
npm run build --prefix "$HOST_DIR"

echo "Type-checking..."
npm run typecheck --prefix "$HOST_DIR"

echo "Host/MCP setup complete."
