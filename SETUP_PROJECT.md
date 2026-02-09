# Project Setup

## Prerequisites

- **Rust toolchain >= 1.89** (cargo) — https://rustup.rs (`jj-lib` requires rustc 1.89+)
- **jj (Jujutsu VCS)** — https://jj-vcs.github.io/jj/latest/install-and-setup/ (primary VCS backend)
- **Node.js >= 18** — https://nodejs.org
- **npm**

## Quick Start

```bash
./scripts/setup_project.sh
```

This checks prerequisites, then builds all three sub-projects in order.

### Flags

| Flag | Effect |
|---|---|
| `--skip-rust` | Skip Rust CLI build |
| `--skip-host` | Skip Node host/MCP setup |
| `--skip-ui` | Skip UI setup |

## Scripts

| Script | Purpose |
|---|---|
| `scripts/setup_project.sh` | Main orchestrator — checks prerequisites, runs the three sub-scripts |
| `scripts/setup_project_rust.sh` | Builds the Rust CLI (`cargo build --release`) and runs `cargo test` |
| `scripts/setup_project_host.sh` | Installs npm deps, builds TypeScript, and type-checks the Node host/MCP server |
| `scripts/setup_project_ui.sh` | Installs npm deps, builds the Vite frontend, and type-checks the UI |

Each sub-script can be run independently.

## What Each Script Does

### Rust CLI (`setup_project_rust.sh`)

1. `cargo build --release` in `overseer/`
2. Verifies the `os` binary was produced
3. `cargo test`

### Host/MCP (`setup_project_host.sh`)

1. `npm install` in `host/`
2. `npm run build` (TypeScript compilation)
3. `npm run typecheck`

### UI (`setup_project_ui.sh`)

1. `npm install` in `ui/`
2. `npm run build` (Vite build)
3. `npm run typecheck`

## After Setup

```bash
# Run the Rust CLI
cd overseer && cargo run -- task list

# Run the host/MCP dev server
cd host && npm run dev

# Run the UI dev server (http://localhost:5173)
cd ui && npm run dev
```
