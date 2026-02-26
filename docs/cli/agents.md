---
summary: "CLI reference for `eryuanclaw agents` (list/add/delete/set identity)"
read_when:
  - You want multiple isolated agents (workspaces + routing + auth)
title: "agents"
---

# `eryuanclaw agents`

Manage isolated agents (workspaces + auth + routing).

Related:

- Multi-agent routing: [Multi-Agent Routing](/concepts/multi-agent)
- Agent workspace: [Agent workspace](/concepts/agent-workspace)

## Examples

```bash
eryuanclaw agents list
eryuanclaw agents add work --workspace ~/.eryuanclaw/workspace-work
eryuanclaw agents set-identity --workspace ~/.eryuanclaw/workspace --from-identity
eryuanclaw agents set-identity --agent main --avatar avatars/eryuanclaw.png
eryuanclaw agents delete work
```

## Identity files

Each agent workspace can include an `IDENTITY.md` at the workspace root:

- Example path: `~/.eryuanclaw/workspace/IDENTITY.md`
- `set-identity --from-identity` reads from the workspace root (or an explicit `--identity-file`)

Avatar paths resolve relative to the workspace root.

## Set identity

`set-identity` writes fields into `agents.list[].identity`:

- `name`
- `theme`
- `emoji`
- `avatar` (workspace-relative path, http(s) URL, or data URI)

Load from `IDENTITY.md`:

```bash
eryuanclaw agents set-identity --workspace ~/.eryuanclaw/workspace --from-identity
```

Override fields explicitly:

```bash
eryuanclaw agents set-identity --agent main --name "EryuanClaw" --emoji "🦞" --avatar avatars/eryuanclaw.png
```

Config sample:

```json5
{
  agents: {
    list: [
      {
        id: "main",
        identity: {
          name: "EryuanClaw",
          theme: "space lobster",
          emoji: "🦞",
          avatar: "avatars/eryuanclaw.png",
        },
      },
    ],
  },
}
```
