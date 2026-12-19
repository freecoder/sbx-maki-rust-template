# sbx-maki-rust-template

Starter template for Rust projects running Maki inside an isolated Docker sandbox using the `freecoderhub/sbx-maki-rust` image.

## Included Files
- `Cargo.toml` & `src/main.rs` — Minimal Rust 2024 starter crate.
- `.sbx/` — Sandbox kit (`spec.yaml`) and cross-platform runners (`run.sh`, `run.cmd`).
- `.maki/init.lua` — Project-level Lua configuration hook for custom providers and tools.
- `AGENTS.md` & `RUST.md` — Session startup handshake, TDD workflow, and Rust conventions.

## Usage
1. Create a new repository from this template:
   ```bash
   gh repo create my-rust-project --template freecoder/sbx-maki-rust-template --private --clone
   cd my-rust-project
   ```
2. Start the sandbox:
   - Linux/macOS: `.sbx/run.sh`
   - Windows: `.sbx\run.cmd`

## Customizing
- **Timezone**: Replace `UTC` in `.sbx/spec.yaml` (both in `setup.install` and `export TZ="..."`) with your local zone (e.g., `Asia/Hong_Kong`).
- **Custom Provider**: Register local or custom endpoints in `.maki/init.lua` via `maki.provider.register(...)`.
- **Port Forwarding**: Add `--publish 0.0.0.0:4321:4321` to `sbx run` in `.sbx/run.sh` and `.sbx/run.cmd` when exposing local services.

