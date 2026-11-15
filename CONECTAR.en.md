# Connect your tools to Strata

Strata provides an API-compatible server for OpenAI and Anthropic (an interface for communication between programs).
The default address is `http://127.0.0.1:8080`. Use the address actually shown by your server.
You need to install your tool separately and start a model in Strata before checking the connection.

## View, write, check

```sh
strata launch
```

The monitor is the tracking screen that `strata launch` opens in the terminal. Press `q`: it asks whether to keep the server running in the background or stop it. Choose to keep it running to connect your tools.
Claude Code and Codex CLI are terminal coding assistants, installed separately. A prompt is the text request sent to the model.

## Claude Code

```sh
strata connect claude-code
strata connect claude-code --write
strata connect claude-code --check
claude -p "your task"
```

`claude` is also an alias for `claude-code` in the `strata connect` command. Without `--write`, it shows the configuration; with `--write`, it writes to `~/.claude/settings.json` and backs up the existing file. Then use `claude -p "your task"` or `claude` to chat.
The generator configures `ANTHROPIC_BASE_URL` (the Strata address **without /v1**, usually `http://127.0.0.1:8080`), `ANTHROPIC_AUTH_TOKEN` (your Strata key; no Anthropic account is used), the model, `CLAUDE_CODE_MAX_CONTEXT_TOKENS`, and `CLAUDE_CODE_MAX_OUTPUT_TOKENS`. Use the limits for your server shown by the generator.
The `[claude-code:unrecognized_model]` warning is harmless.

## Codex CLI

```sh
strata connect codex
strata connect codex --write
strata connect codex --check
codex exec --skip-git-repo-check "your task"
```

Without `--write`, it shows the configuration; with `--write`, it writes to `~/.codex/config.toml` and backs up the existing file. Set `STRATA_API_KEY` in the terminal where you will run Codex, using your Strata key as shown in the generator output. It is not an OpenAI key. The variable is required: if the server does not require a key, the official code says any text will work. Do not publish your key.
The `Model metadata ... not found` warning is harmless.

**Attention:** `--write` changes the tool’s global configuration, so it will start using Strata. To revert, restore the backup created (the command shows its path); if there was no previous file, remove only the configuration that was created. Also revert any environment variables you set.
`--check` verifies the connection by sending a prompt and a tool call to the selected server; these commands are instructions for the reader and were not run here.
Running `strata connect` without arguments lists the available configurations; use the tool identifier in the command. For example, OpenCode uses `strata connect opencode`.

## Who can access it

To get started, leave it set to `local`.

| `--access` option | Scope | Caution |
|---|---|---|
| `local` | This PC only, at `127.0.0.1` | This is the default. |
| `lan` | Other devices on your network | Use the LAN address shown and the generated key. |
| `tailscale` | Your Tailscale network | Tailscale must be installed and connected. |
| `cloudflare` | Internet tunnel | Requires `cloudflared`; keep the key. |

The access options belong to `strata launch`. The documented syntax is `--access local|lan|cloudflare|tailscale`: choose one value; do not copy the bars as a command.
For access beyond your PC, Strata generates a key. The terminal lets you disable it, but warns that anyone who can reach the address can use the model and its tools. **Keep the key.**
For the connection, the docs provide `--url URL`, `--key KEY`, or `--key-env NAME`; these uppercase names are placeholders for your values, not ready-to-use environment variables.
Avoid publishing the key in logs, screenshots, or repositories. Check the destination before sending documents.

## Privacy has clear limits

The local engine does not charge per token; electricity and your equipment are still your responsibility. This does not change the commercial terms of each connected tool.
Strata does not send telemetry. Downloads and updates use the network; searches and pages, external models, tunnels, and tool servers may send data outside your machine.
Connected programs have their own network behavior. Do not treat “local AI” as a guarantee that the entire setup works without internet.

Sources: [docs-oficiais/harness.py.txt](https://github.com/inematds/strata-no-seu-pc/blob/main/docs-oficiais/harness.py.txt), [docs-oficiais/TERMINAL_LAUNCH.md](https://github.com/inematds/strata-no-seu-pc/blob/main/docs-oficiais/TERMINAL_LAUNCH.md) (Connect your apps, Access), [docs-oficiais/INSTALL.md](https://github.com/inematds/strata-no-seu-pc/blob/main/docs-oficiais/INSTALL.md), [docs-oficiais/SAFETY.md](https://github.com/inematds/strata-no-seu-pc/blob/main/docs-oficiais/SAFETY.md), [FATOS.md](https://github.com/inematds/strata-no-seu-pc/blob/main/FATOS.md).
