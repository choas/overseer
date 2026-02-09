#!/bin/bash
# Setup all Overseer sub-projects (Rust CLI, Node host/MCP, UI)
# Usage: ./scripts/setup_project.sh [--skip-rust] [--skip-host] [--skip-ui]

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

SKIP_RUST=false
SKIP_HOST=false
SKIP_UI=false

for arg in "$@"; do
  case "$arg" in
    --skip-rust) SKIP_RUST=true ;;
    --skip-host) SKIP_HOST=true ;;
    --skip-ui)   SKIP_UI=true ;;
    --help|-h)
      echo "Usage: $0 [--skip-rust] [--skip-host] [--skip-ui]"
      echo ""
      echo "Sets up the full Overseer development environment."
      echo "  --skip-rust   Skip Rust CLI build"
      echo "  --skip-host   Skip Node host/MCP setup"
      echo "  --skip-ui     Skip UI setup"
      exit 0
      ;;
    *)
      echo "Unknown option: $arg"
      exit 1
      ;;
  esac
done

echo "=== Overseer Project Setup ==="
echo ""

# ── Check prerequisites ──────────────────────────────────────────────

MISSING=()

if ! command -v cargo &>/dev/null; then
  MISSING+=("cargo (Rust toolchain — https://rustup.rs)")
fi

if ! command -v node &>/dev/null; then
  MISSING+=("node (Node.js >= 18 — https://nodejs.org)")
else
  NODE_MAJOR=$(node -e "console.log(process.version.split('.')[0].slice(1))")
  if [ "$NODE_MAJOR" -lt 18 ]; then
    MISSING+=("node >= 18 (current: $(node --version))")
  fi
fi

if ! command -v npm &>/dev/null; then
  MISSING+=("npm")
fi

if ! command -v jj &>/dev/null; then
  MISSING+=("jj (Jujutsu VCS — https://jj-vcs.github.io/jj/latest/install-and-setup/)")
fi

if [ ${#MISSING[@]} -gt 0 ]; then
  echo "ERROR: Missing prerequisites:"
  for dep in "${MISSING[@]}"; do
    echo "  - $dep"
  done
  echo ""
  echo "Install the missing tools and re-run this script."
  exit 1
fi

echo "Prerequisites OK:"
echo "  cargo $(cargo --version 2>/dev/null | awk '{print $2}')"
echo "  node  $(node --version)"
echo "  npm   $(npm --version)"
echo "  jj    $(jj --version 2>/dev/null | awk '{print $2}')"
echo ""

# ── 1. Rust CLI ───────────────────────────────────────────────────────

if [ "$SKIP_RUST" = false ]; then
  echo "── [1/3] Rust CLI (overseer/) ──"
  "$SCRIPT_DIR/setup_project_rust.sh"
  echo ""
else
  echo "── [1/3] Rust CLI — skipped ──"
  echo ""
fi

# ── 2. Node host/MCP ─────────────────────────────────────────────────

if [ "$SKIP_HOST" = false ]; then
  echo "── [2/3] Node host/MCP (host/) ──"
  "$SCRIPT_DIR/setup_project_host.sh"
  echo ""
else
  echo "── [2/3] Node host/MCP — skipped ──"
  echo ""
fi

# ── 3. UI ─────────────────────────────────────────────────────────────

if [ "$SKIP_UI" = false ]; then
  echo "── [3/3] UI (ui/) ──"
  "$SCRIPT_DIR/setup_project_ui.sh"
  echo ""
else
  echo "── [3/3] UI — skipped ──"
  echo ""
fi

# ── Summary ───────────────────────────────────────────────────────────

echo "=== Setup Complete ==="
echo ""
echo "Quick start:"
echo "  Rust CLI:   cd overseer && cargo run -- task list"
echo "  Host/MCP:   cd host && npm run dev"
echo "  UI:         cd ui && npm run dev        # http://localhost:5173"
echo ""
echo "Run tests:"
echo "  cd overseer && cargo test"
echo "  cd ui && npm run test:ui:quick"
