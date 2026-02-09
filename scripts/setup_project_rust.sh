#!/bin/bash
# Setup the Rust CLI sub-project (overseer/)
# Usage: ./setup_project_rust.sh

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"
RUST_DIR="$PROJECT_ROOT/overseer"

if [ ! -d "$RUST_DIR" ]; then
  echo "ERROR: overseer/ directory not found at $RUST_DIR"
  exit 1
fi

# jj-lib 0.37 requires rustc >= 1.89
MIN_RUSTC="1.89"
CURRENT_RUSTC=$(rustc --version | awk '{print $2}')
if [ "$(printf '%s\n' "$MIN_RUSTC" "$CURRENT_RUSTC" | sort -V | head -n1)" != "$MIN_RUSTC" ]; then
  echo "ERROR: rustc >= $MIN_RUSTC required (current: $CURRENT_RUSTC)"
  echo "       Run: rustup update stable"
  exit 1
fi
echo "rustc $CURRENT_RUSTC OK (>= $MIN_RUSTC)"

echo "Building Rust CLI (release)..."
cargo build --release --manifest-path "$RUST_DIR/Cargo.toml"

BINARY="$RUST_DIR/target/release/os"
if [ -f "$BINARY" ]; then
  echo "Binary built: $BINARY"
  echo "Version: $("$BINARY" --version 2>/dev/null || echo '(no --version flag)')"
else
  echo "ERROR: Expected binary not found at $BINARY"
  exit 1
fi

echo "Running tests..."
cargo test --manifest-path "$RUST_DIR/Cargo.toml"

echo "Rust CLI setup complete."
