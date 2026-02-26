---
summary: "CLI reference for `eryuanclaw voicecall` (voice-call plugin command surface)"
read_when:
  - You use the voice-call plugin and want the CLI entry points
  - You want quick examples for `voicecall call|continue|status|tail|expose`
title: "voicecall"
---

# `eryuanclaw voicecall`

`voicecall` is a plugin-provided command. It only appears if the voice-call plugin is installed and enabled.

Primary doc:

- Voice-call plugin: [Voice Call](/plugins/voice-call)

## Common commands

```bash
eryuanclaw voicecall status --call-id <id>
eryuanclaw voicecall call --to "+15555550123" --message "Hello" --mode notify
eryuanclaw voicecall continue --call-id <id> --message "Any questions?"
eryuanclaw voicecall end --call-id <id>
```

## Exposing webhooks (Tailscale)

```bash
eryuanclaw voicecall expose --mode serve
eryuanclaw voicecall expose --mode funnel
eryuanclaw voicecall expose --mode off
```

Security note: only expose the webhook endpoint to networks you trust. Prefer Tailscale Serve over Funnel when possible.
