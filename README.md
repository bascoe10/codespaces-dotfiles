# codespaces-dotfiles

Bootstrap scripts for a Codespaces environment.

## What this repo does

- Installs Claude Code CLI via npm (`@anthropic-ai/claude-code`).
- Installs Codex CLI via npm (`@openai/codex`).
- Installs AWS CLI v2.
- Installs the [ponytail](https://github.com/DietrichGebert/ponytail) skills for Claude Code and Codex.
- Installs Claude Code plugins: `security-guidance`, `context7`, and language servers for Python, Ruby and Kotlin.
  - Ruby is skipped if the Codespace has no Ruby.
  - Kotlin downloads about 360 MB and uses 1.2 GB of disk. Bump `KOTLIN_LSP_VERSION` in `install.sh` to update it.

## Quick start

Run from the repo root:

```sh
sh install.sh
```

## Requirements

- `curl`
- `npm` (Node.js)
- `sudo` (for `apt-get` and AWS CLI install)

## After install

- Sign in: run `claude`, and `codex login --device-auth`.
- In Codex, run `/hooks` once and trust ponytail's two hooks.

## Codespaces setup

This repo is not named `dotfiles`, so you must configure it manually:
1. Go to github.com/settings/codespaces
2. Under **Dotfiles**, select this repo.

GitHub will then run `install.sh` automatically when any new Codespace starts.
