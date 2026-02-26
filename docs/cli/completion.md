---
summary: "CLI reference for `eryuanclaw completion` (generate/install shell completion scripts)"
read_when:
  - You want shell completions for zsh/bash/fish/PowerShell
  - You need to cache completion scripts under EryuanClaw state
title: "completion"
---

# `eryuanclaw completion`

Generate shell completion scripts and optionally install them into your shell profile.

## Usage

```bash
eryuanclaw completion
eryuanclaw completion --shell zsh
eryuanclaw completion --install
eryuanclaw completion --shell fish --install
eryuanclaw completion --write-state
eryuanclaw completion --shell bash --write-state
```

## Options

- `-s, --shell <shell>`: shell target (`zsh`, `bash`, `powershell`, `fish`; default: `zsh`)
- `-i, --install`: install completion by adding a source line to your shell profile
- `--write-state`: write completion script(s) to `$ERYUANCLAW_STATE_DIR/completions` without printing to stdout
- `-y, --yes`: skip install confirmation prompts

## Notes

- `--install` writes a small "EryuanClaw Completion" block into your shell profile and points it at the cached script.
- Without `--install` or `--write-state`, the command prints the script to stdout.
- Completion generation eagerly loads command trees so nested subcommands are included.
