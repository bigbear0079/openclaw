---
summary: "CLI reference for `eryuanclaw reset` (reset local state/config)"
read_when:
  - You want to wipe local state while keeping the CLI installed
  - You want a dry-run of what would be removed
title: "reset"
---

# `eryuanclaw reset`

Reset local config/state (keeps the CLI installed).

```bash
eryuanclaw reset
eryuanclaw reset --dry-run
eryuanclaw reset --scope config+creds+sessions --yes --non-interactive
```
