---
summary: "Uninstall EryuanClaw completely (CLI, service, state, workspace)"
read_when:
  - You want to remove EryuanClaw from a machine
  - The gateway service is still running after uninstall
title: "Uninstall"
---

# Uninstall

Two paths:

- **Easy path** if `eryuanclaw` is still installed.
- **Manual service removal** if the CLI is gone but the service is still running.

## Easy path (CLI still installed)

Recommended: use the built-in uninstaller:

```bash
eryuanclaw uninstall
```

Non-interactive (automation / npx):

```bash
eryuanclaw uninstall --all --yes --non-interactive
npx -y eryuanclaw uninstall --all --yes --non-interactive
```

Manual steps (same result):

1. Stop the gateway service:

```bash
eryuanclaw gateway stop
```

2. Uninstall the gateway service (launchd/systemd/schtasks):

```bash
eryuanclaw gateway uninstall
```

3. Delete state + config:

```bash
rm -rf "${ERYUANCLAW_STATE_DIR:-$HOME/.eryuanclaw}"
```

If you set `ERYUANCLAW_CONFIG_PATH` to a custom location outside the state dir, delete that file too.

4. Delete your workspace (optional, removes agent files):

```bash
rm -rf ~/.eryuanclaw/workspace
```

5. Remove the CLI install (pick the one you used):

```bash
npm rm -g eryuanclaw
pnpm remove -g eryuanclaw
bun remove -g eryuanclaw
```

6. If you installed the macOS app:

```bash
rm -rf /Applications/EryuanClaw.app
```

Notes:

- If you used profiles (`--profile` / `ERYUANCLAW_PROFILE`), repeat step 3 for each state dir (defaults are `~/.eryuanclaw-<profile>`).
- In remote mode, the state dir lives on the **gateway host**, so run steps 1-4 there too.

## Manual service removal (CLI not installed)

Use this if the gateway service keeps running but `eryuanclaw` is missing.

### macOS (launchd)

Default label is `ai.eryuanclaw.gateway` (or `ai.eryuanclaw.<profile>`; legacy `com.eryuanclaw.*` may still exist):

```bash
launchctl bootout gui/$UID/ai.eryuanclaw.gateway
rm -f ~/Library/LaunchAgents/ai.eryuanclaw.gateway.plist
```

If you used a profile, replace the label and plist name with `ai.eryuanclaw.<profile>`. Remove any legacy `com.eryuanclaw.*` plists if present.

### Linux (systemd user unit)

Default unit name is `eryuanclaw-gateway.service` (or `eryuanclaw-gateway-<profile>.service`):

```bash
systemctl --user disable --now eryuanclaw-gateway.service
rm -f ~/.config/systemd/user/eryuanclaw-gateway.service
systemctl --user daemon-reload
```

### Windows (Scheduled Task)

Default task name is `EryuanClaw Gateway` (or `EryuanClaw Gateway (<profile>)`).
The task script lives under your state dir.

```powershell
schtasks /Delete /F /TN "EryuanClaw Gateway"
Remove-Item -Force "$env:USERPROFILE\.eryuanclaw\gateway.cmd"
```

If you used a profile, delete the matching task name and `~\.eryuanclaw-<profile>\gateway.cmd`.

## Normal install vs source checkout

### Normal install (install.sh / npm / pnpm / bun)

If you used `https://eryuanclaw.ai/install.sh` or `install.ps1`, the CLI was installed with `npm install -g eryuanclaw@latest`.
Remove it with `npm rm -g eryuanclaw` (or `pnpm remove -g` / `bun remove -g` if you installed that way).

### Source checkout (git clone)

If you run from a repo checkout (`git clone` + `eryuanclaw ...` / `bun run eryuanclaw ...`):

1. Uninstall the gateway service **before** deleting the repo (use the easy path above or manual service removal).
2. Delete the repo directory.
3. Remove state + workspace as shown above.
