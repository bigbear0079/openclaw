---
summary: "CLI reference for `eryuanclaw config` (get/set/unset config values)"
read_when:
  - You want to read or edit config non-interactively
title: "config"
---

# `eryuanclaw config`

Config helpers: get/set/unset values by path. Run without a subcommand to open
the configure wizard (same as `eryuanclaw configure`).

## Examples

```bash
eryuanclaw config get browser.executablePath
eryuanclaw config set browser.executablePath "/usr/bin/google-chrome"
eryuanclaw config set agents.defaults.heartbeat.every "2h"
eryuanclaw config set agents.list[0].tools.exec.node "node-id-or-name"
eryuanclaw config unset tools.web.search.apiKey
```

## Paths

Paths use dot or bracket notation:

```bash
eryuanclaw config get agents.defaults.workspace
eryuanclaw config get agents.list[0].id
```

Use the agent list index to target a specific agent:

```bash
eryuanclaw config get agents.list
eryuanclaw config set agents.list[1].tools.exec.node "node-id-or-name"
```

## Values

Values are parsed as JSON5 when possible; otherwise they are treated as strings.
Use `--strict-json` to require JSON5 parsing. `--json` remains supported as a legacy alias.

```bash
eryuanclaw config set agents.defaults.heartbeat.every "0m"
eryuanclaw config set gateway.port 19001 --strict-json
eryuanclaw config set channels.whatsapp.groups '["*"]' --strict-json
```

Restart the gateway after edits.
