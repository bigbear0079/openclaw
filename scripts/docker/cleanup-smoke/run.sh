#!/usr/bin/env bash
set -euo pipefail

cd /repo

export ERYUANCLAW_STATE_DIR="/tmp/eryuanclaw-test"
export ERYUANCLAW_CONFIG_PATH="${ERYUANCLAW_STATE_DIR}/eryuanclaw.json"

echo "==> Build"
pnpm build

echo "==> Seed state"
mkdir -p "${ERYUANCLAW_STATE_DIR}/credentials"
mkdir -p "${ERYUANCLAW_STATE_DIR}/agents/main/sessions"
echo '{}' >"${ERYUANCLAW_CONFIG_PATH}"
echo 'creds' >"${ERYUANCLAW_STATE_DIR}/credentials/marker.txt"
echo 'session' >"${ERYUANCLAW_STATE_DIR}/agents/main/sessions/sessions.json"

echo "==> Reset (config+creds+sessions)"
pnpm eryuanclaw reset --scope config+creds+sessions --yes --non-interactive

test ! -f "${ERYUANCLAW_CONFIG_PATH}"
test ! -d "${ERYUANCLAW_STATE_DIR}/credentials"
test ! -d "${ERYUANCLAW_STATE_DIR}/agents/main/sessions"

echo "==> Recreate minimal config"
mkdir -p "${ERYUANCLAW_STATE_DIR}/credentials"
echo '{}' >"${ERYUANCLAW_CONFIG_PATH}"

echo "==> Uninstall (state only)"
pnpm eryuanclaw uninstall --state --yes --non-interactive

test ! -d "${ERYUANCLAW_STATE_DIR}"

echo "OK"
