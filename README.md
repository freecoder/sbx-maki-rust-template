# sbx-maki-rust-template

A starter template for [Rust](https://rust-lang.org) development using [Maki](https://maki.sh), securely in a [Docker sandbox](https://docker.com) and using a Rust development base image available at [Docker Hub](https://docker.com).

## What's Included

- `Cargo.toml` & `src/main.rs` - Minimal hello world example.
- `.sbx/` - Docker sandbox specification (`spec.yaml`) and launch scripts (`run.sh` for Linux/macOS, `run.zsh` for Zsh, `run.cmd` for Windows).
- `.maki/` - Maki project-level Lua configuration hook (`init.lua`) for custom providers and tools.
- `AGENTS.md` - Session startup instructions and high-level guidelines.
- `RUST.md` - Idiomatic Rust coding conventions and API design guidelines.

## Quick Start

1. Create a new repository from this template via the GitHub UI (**Use this template**) or the GitHub CLI:

```bash
gh repo create my-rust-project --template freecoder/sbx-maki-rust-template --private --clone
cd my-rust-project
```

2. Launch the sandbox:

- **Linux / macOS**:

```bash
.sbx/run.sh
```

- **Windows**:

```cmd
.sbx\run.cmd
```

The container boots `docker.io/freecoderhub/sbx-maki-rust:latest`, updates Ubuntu packages, Rust, and Maki (logging output to `/tmp/update_*.txt`), and launches `maki` inside your workspace.

---

## Customization

### 1. Changing the Sandbox Timezone (e.g., Hong Kong)

By default, `.sbx/spec.yaml` sets the container timezone to `UTC`. To match your local timezone (for example, `Asia/Hong_Kong`), update the `setup.install` step in `.sbx/spec.yaml`:

```yaml
    - description: "Update Installation"
      user: "0"
      command: |
        ( /usr/bin/apt-get update &&
          /usr/bin/apt-get upgrade -y &&
          ln -sf /usr/share/zoneinfo/Asia/Hong_Kong /etc/localtime &&
          echo "Asia/Hong_Kong" > /etc/timezone
        ) > /tmp/update_ubuntu.txt 2>&1
```

And update the persistent environment export at the bottom of `.sbx/spec.yaml`:

```yaml
        export TZ="Asia/Hong_Kong"
```

## License

MIT — see `LICENSE` for details.
