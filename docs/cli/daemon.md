---
summary: "CLI reference for `eryuanclaw daemon` (legacy alias for gateway service management)"
read_when:
  - You still use `eryuanclaw daemon ...` in scripts
  - You need service lifecycle commands (install/start/stop/restart/status)
title: "daemon"
---

# `eryuanclaw daemon`

Legacy alias for Gateway service management commands.

`eryuanclaw daemon ...` maps to the same service control surface as `eryuanclaw gateway ...` service commands.

## Usage

```bash
eryuanclaw daemon status
eryuanclaw daemon install
eryuanclaw daemon start
eryuanclaw daemon stop
eryuanclaw daemon restart
eryuanclaw daemon uninstall
```

## Subcommands

- `status`: show service install state and probe Gateway health
- `install`: install service (`launchd`/`systemd`/`schtasks`)
- `uninstall`: remove service
- `start`: start service
- `stop`: stop service
- `restart`: restart service

## Common options

- `status`: `--url`, `--token`, `--password`, `--timeout`, `--no-probe`, `--deep`, `--json`
- `install`: `--port`, `--runtime <node|bun>`, `--token`, `--force`, `--json`
- lifecycle (`uninstall|start|stop|restart`): `--json`

## Prefer

Use [`eryuanclaw gateway`](/cli/gateway) for current docs and examples.
