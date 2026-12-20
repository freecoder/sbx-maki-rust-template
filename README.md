# sbx-maki-rust-template

Starter template for building Rust projects with [Maki](https://maki.sh "Maki homepage") inside an isolated [Docker sandbox](https://docs.docker.com/sandboxes-cli/install/) (`docker.io/freecoderhub/sbx-maki-rust:latest`).

## Repository Layout

* `Cargo.toml` & `src/main.rs` — Minimal Rust binary crate ready for development.
* `.sbx/spec.yaml` — Sandbox setup steps (`apt`, `rustup`, and `maki` updates) and `--yolo` entrypoint.
* `.sbx/run.sh`, `.sbx/run.zsh`, `.sbx/run.cmd` — Cross-platform sandbox launch scripts.
* `.sbx/files/home/.config/maki/` — Pre-seeded Maki configuration copied into the container user's home directory:
  * `providers.toml` — Defines custom LLM endpoints, API keys, and model capabilities.
  * `init.lua` — Selects the default model, disables splash animation, loads `AGENTS.md`, pre-trusts mounted paths, and allows private LAN access.
  * `permissions.toml` — Whitelists private LAN host IPs for local inference.
* `.maki/init.lua` — Optional repository-level Lua plugin hook.
* `AGENTS.md` & `RUST.md` — Agent startup workflow and Rust coding conventions.

## Quick Start

1. Create a new repository from this template:

   ```bash
   gh repo create my-rust-project --template freecoder/sbx-maki-rust-template --private --clone
   cd my-rust-project
   ```

2. Configure your LLM provider and default model (see [Configuring Your LLM Provider & Model](#configuring-your-llm-provider--model) below).

3. Launch the sandbox from your project root:
   * **Linux / macOS**: `.sbx/run.sh` (or `.sbx/run.zsh` in Zsh)
   * **Windows**: `.sbx\run.cmd`

   The microVM mounts your current workspace, updates system packages, Rust, and Maki (logged to `/tmp/update_*.txt`), and opens Maki in YOLO mode with your configured model active.

## Configuring Your LLM Provider & Model

This template defaults to a local SGLang server (`sglang/Qwen/Qwen4-35B-A3B-FP8` at `http://192.168.0.14:8000/v1`). To point it to a different local or remote model, update the files under `.sbx/files/home/.config/maki/`:

### 1. Define the Endpoint & Model in `providers.toml`

Edit `.sbx/files/home/.config/maki/providers.toml`:

```toml
[sglang]
display_name = "SGLang Local"
protocol = "openai"                      # "openai" or "anthropic"
base_url = "http://192.168.0.14:8000/v1"
api_key = "not-needed"                   # Or omit and pass <SLUG>_API_KEY via env

[[sglang.models]]
id = "Qwen/Qwen4-35B-A3B-FP8"            # Exact model ID served by the endpoint
tier = "strong"                          # "weak", "medium", or "strong" (used by subagents)
context_window = 500000
max_output_tokens = 65536
supports_thinking = true

[sglang.models.thinking_fields]
off = { reasoning_effort = "off" }
low = { reasoning_effort = "low" }
medium = { reasoning_effort = "high" }
high = { reasoning_effort = "high" }
```

* You can rename `[sglang]` to any slug (for example, `[vllm]` or `[llamacpp]`) and add multiple `[[<slug>.models]]` blocks if your server hosts several models.
* If your model does not support reasoning/thinking tokens, set `supports_thinking = false` and omit `[<slug>.models.thinking_fields]`.

### 2. Set the Startup Default Model in `init.lua`

Update `provider.default_model` in `.sbx/files/home/.config/maki/init.lua` using the qualified **`<provider-slug>/<model-id>`** format:

```lua
maki.setup({
  ui = {
    splash_animation = false,
  },
  instructions = {
    files = { "AGENTS.md" },
  },
  trust = {
    paths = { "/**" },
    prompt = false,
  },
  provider = {
    default_model = "sglang/Qwen/Qwen4-35B-A3B-FP8",
  },
  net = {
    allowed_private_hosts = { "192.168.0.14" },
  },
})
```

*(You can also switch between configured models anytime inside a running session with `/model`.)*

### 3. Allow Private LAN Host IPs (Local Servers Only)

Maki blocks requests to private RFC1918 IP addresses by default. If your inference server runs on a local LAN IP (such as `192.168.x.x` or `10.x.x.x`), update that IP in **both**:
* `net.allowed_private_hosts` in `.sbx/files/home/.config/maki/init.lua`
* `allowed_private_hosts` in `.sbx/files/home/.config/maki/permissions.toml`:

```toml
[net]
allowed_private_hosts = ["192.168.0.14"]
```

### 4. Using a Built-in Cloud Provider Instead

If you prefer Anthropic, OpenAI, OpenRouter, or another built-in Maki provider:
1. Remove or ignore `.sbx/files/home/.config/maki/providers.toml`.
2. Set `provider.default_model` in `init.lua` to the built-in model ID (for example, `"anthropic/claude-sonnet-4-6"` or `"openai/gpt-5.4"`).
3. Pass your API key into the sandbox environment (such as `ANTHROPIC_API_KEY` or `OPENAI_API_KEY`).

## Changing the Container Timezone

`.sbx/spec.yaml` defaults to `UTC`. To match your local timezone (for example, `Asia/Hong_Kong`), replace `UTC` in both the `/etc/localtime` / `/etc/timezone` setup block and the `export TZ=` persistence block in `.sbx/spec.yaml`.

## License

MIT — see `LICENSE` for details.
