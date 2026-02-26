---
title: Sandbox CLI
summary: "Manage sandbox containers and inspect effective sandbox policy"
read_when: "You are managing sandbox containers or debugging sandbox/tool-policy behavior."
status: active
---

# Sandbox CLI

Manage Docker-based sandbox containers for isolated agent execution.

## Overview

EryuanClaw can run agents in isolated Docker containers for security. The `sandbox` commands help you manage these containers, especially after updates or configuration changes.

## Commands

### `eryuanclaw sandbox explain`

Inspect the **effective** sandbox mode/scope/workspace access, sandbox tool policy, and elevated gates (with fix-it config key paths).

```bash
eryuanclaw sandbox explain
eryuanclaw sandbox explain --session agent:main:main
eryuanclaw sandbox explain --agent work
eryuanclaw sandbox explain --json
```

### `eryuanclaw sandbox list`

List all sandbox containers with their status and configuration.

```bash
eryuanclaw sandbox list
eryuanclaw sandbox list --browser  # List only browser containers
eryuanclaw sandbox list --json     # JSON output
```

**Output includes:**

- Container name and status (running/stopped)
- Docker image and whether it matches config
- Age (time since creation)
- Idle time (time since last use)
- Associated session/agent

### `eryuanclaw sandbox recreate`

Remove sandbox containers to force recreation with updated images/config.

```bash
eryuanclaw sandbox recreate --all                # Recreate all containers
eryuanclaw sandbox recreate --session main       # Specific session
eryuanclaw sandbox recreate --agent mybot        # Specific agent
eryuanclaw sandbox recreate --browser            # Only browser containers
eryuanclaw sandbox recreate --all --force        # Skip confirmation
```

**Options:**

- `--all`: Recreate all sandbox containers
- `--session <key>`: Recreate container for specific session
- `--agent <id>`: Recreate containers for specific agent
- `--browser`: Only recreate browser containers
- `--force`: Skip confirmation prompt

**Important:** Containers are automatically recreated when the agent is next used.

## Use Cases

### After updating Docker images

```bash
# Pull new image
docker pull eryuanclaw-sandbox:latest
docker tag eryuanclaw-sandbox:latest eryuanclaw-sandbox:bookworm-slim

# Update config to use new image
# Edit config: agents.defaults.sandbox.docker.image (or agents.list[].sandbox.docker.image)

# Recreate containers
eryuanclaw sandbox recreate --all
```

### After changing sandbox configuration

```bash
# Edit config: agents.defaults.sandbox.* (or agents.list[].sandbox.*)

# Recreate to apply new config
eryuanclaw sandbox recreate --all
```

### After changing setupCommand

```bash
eryuanclaw sandbox recreate --all
# or just one agent:
eryuanclaw sandbox recreate --agent family
```

### For a specific agent only

```bash
# Update only one agent's containers
eryuanclaw sandbox recreate --agent alfred
```

## Why is this needed?

**Problem:** When you update sandbox Docker images or configuration:

- Existing containers continue running with old settings
- Containers are only pruned after 24h of inactivity
- Regularly-used agents keep old containers running indefinitely

**Solution:** Use `eryuanclaw sandbox recreate` to force removal of old containers. They'll be recreated automatically with current settings when next needed.

Tip: prefer `eryuanclaw sandbox recreate` over manual `docker rm`. It uses the
Gateway’s container naming and avoids mismatches when scope/session keys change.

## Configuration

Sandbox settings live in `~/.eryuanclaw/eryuanclaw.json` under `agents.defaults.sandbox` (per-agent overrides go in `agents.list[].sandbox`):

```jsonc
{
  "agents": {
    "defaults": {
      "sandbox": {
        "mode": "all", // off, non-main, all
        "scope": "agent", // session, agent, shared
        "docker": {
          "image": "eryuanclaw-sandbox:bookworm-slim",
          "containerPrefix": "eryuanclaw-sbx-",
          // ... more Docker options
        },
        "prune": {
          "idleHours": 24, // Auto-prune after 24h idle
          "maxAgeDays": 7, // Auto-prune after 7 days
        },
      },
    },
  },
}
```

## See Also

- [Sandbox Documentation](/gateway/sandboxing)
- [Agent Configuration](/concepts/agent-workspace)
- [Doctor Command](/gateway/doctor) - Check sandbox setup
