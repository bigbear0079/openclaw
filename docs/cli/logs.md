---
summary: "CLI reference for `eryuanclaw logs` (tail gateway logs via RPC)"
read_when:
  - You need to tail Gateway logs remotely (without SSH)
  - You want JSON log lines for tooling
title: "logs"
---

# `eryuanclaw logs`

Tail Gateway file logs over RPC (works in remote mode).

Related:

- Logging overview: [Logging](/logging)

## Examples

```bash
eryuanclaw logs
eryuanclaw logs --follow
eryuanclaw logs --json
eryuanclaw logs --limit 500
eryuanclaw logs --local-time
eryuanclaw logs --follow --local-time
```

Use `--local-time` to render timestamps in your local timezone.
