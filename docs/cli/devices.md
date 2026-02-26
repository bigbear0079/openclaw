---
summary: "CLI reference for `eryuanclaw devices` (device pairing + token rotation/revocation)"
read_when:
  - You are approving device pairing requests
  - You need to rotate or revoke device tokens
title: "devices"
---

# `eryuanclaw devices`

Manage device pairing requests and device-scoped tokens.

## Commands

### `eryuanclaw devices list`

List pending pairing requests and paired devices.

```
eryuanclaw devices list
eryuanclaw devices list --json
```

### `eryuanclaw devices remove <deviceId>`

Remove one paired device entry.

```
eryuanclaw devices remove <deviceId>
eryuanclaw devices remove <deviceId> --json
```

### `eryuanclaw devices clear --yes [--pending]`

Clear paired devices in bulk.

```
eryuanclaw devices clear --yes
eryuanclaw devices clear --yes --pending
eryuanclaw devices clear --yes --pending --json
```

### `eryuanclaw devices approve [requestId] [--latest]`

Approve a pending device pairing request. If `requestId` is omitted, EryuanClaw
automatically approves the most recent pending request.

```
eryuanclaw devices approve
eryuanclaw devices approve <requestId>
eryuanclaw devices approve --latest
```

### `eryuanclaw devices reject <requestId>`

Reject a pending device pairing request.

```
eryuanclaw devices reject <requestId>
```

### `eryuanclaw devices rotate --device <id> --role <role> [--scope <scope...>]`

Rotate a device token for a specific role (optionally updating scopes).

```
eryuanclaw devices rotate --device <deviceId> --role operator --scope operator.read --scope operator.write
```

### `eryuanclaw devices revoke --device <id> --role <role>`

Revoke a device token for a specific role.

```
eryuanclaw devices revoke --device <deviceId> --role node
```

## Common options

- `--url <url>`: Gateway WebSocket URL (defaults to `gateway.remote.url` when configured).
- `--token <token>`: Gateway token (if required).
- `--password <password>`: Gateway password (password auth).
- `--timeout <ms>`: RPC timeout.
- `--json`: JSON output (recommended for scripting).

Note: when you set `--url`, the CLI does not fall back to config or environment credentials.
Pass `--token` or `--password` explicitly. Missing explicit credentials is an error.

## Notes

- Token rotation returns a new token (sensitive). Treat it like a secret.
- These commands require `operator.pairing` (or `operator.admin`) scope.
- `devices clear` is intentionally gated by `--yes`.
- If pairing scope is unavailable on local loopback (and no explicit `--url` is passed), list/approve can use a local pairing fallback.
