---
summary: "CLI reference for `eryuanclaw channels` (accounts, status, login/logout, logs)"
read_when:
  - You want to add/remove channel accounts (WhatsApp/Telegram/Discord/Google Chat/Slack/Mattermost (plugin)/Signal/iMessage)
  - You want to check channel status or tail channel logs
title: "channels"
---

# `eryuanclaw channels`

Manage chat channel accounts and their runtime status on the Gateway.

Related docs:

- Channel guides: [Channels](/channels/index)
- Gateway configuration: [Configuration](/gateway/configuration)

## Common commands

```bash
eryuanclaw channels list
eryuanclaw channels status
eryuanclaw channels capabilities
eryuanclaw channels capabilities --channel discord --target channel:123
eryuanclaw channels resolve --channel slack "#general" "@jane"
eryuanclaw channels logs --channel all
```

## Add / remove accounts

```bash
eryuanclaw channels add --channel telegram --token <bot-token>
eryuanclaw channels remove --channel telegram --delete
```

Tip: `eryuanclaw channels add --help` shows per-channel flags (token, app token, signal-cli paths, etc).

## Login / logout (interactive)

```bash
eryuanclaw channels login --channel whatsapp
eryuanclaw channels logout --channel whatsapp
```

## Troubleshooting

- Run `eryuanclaw status --deep` for a broad probe.
- Use `eryuanclaw doctor` for guided fixes.
- `eryuanclaw channels list` prints `Claude: HTTP 403 ... user:profile` → usage snapshot needs the `user:profile` scope. Use `--no-usage`, or provide a claude.ai session key (`CLAUDE_WEB_SESSION_KEY` / `CLAUDE_WEB_COOKIE`), or re-auth via Claude Code CLI.

## Capabilities probe

Fetch provider capability hints (intents/scopes where available) plus static feature support:

```bash
eryuanclaw channels capabilities
eryuanclaw channels capabilities --channel discord --target channel:123
```

Notes:

- `--channel` is optional; omit it to list every channel (including extensions).
- `--target` accepts `channel:<id>` or a raw numeric channel id and only applies to Discord.
- Probes are provider-specific: Discord intents + optional channel permissions; Slack bot + user scopes; Telegram bot flags + webhook; Signal daemon version; MS Teams app token + Graph roles/scopes (annotated where known). Channels without probes report `Probe: unavailable`.

## Resolve names to IDs

Resolve channel/user names to IDs using the provider directory:

```bash
eryuanclaw channels resolve --channel slack "#general" "@jane"
eryuanclaw channels resolve --channel discord "My Server/#support" "@someone"
eryuanclaw channels resolve --channel matrix "Project Room"
```

Notes:

- Use `--kind user|group|auto` to force the target type.
- Resolution prefers active matches when multiple entries share the same name.
