#!/usr/bin/env bash

set -euo pipefail

brand_name="${ERYUAN_BRAND_NAME:-二元CLAW}"
gateway_port="${ERYUAN_PORT:-18789}"
proxy_url="${ERYUAN_PROXY:-}"

if [[ -n "${proxy_url}" ]]; then
  export HTTP_PROXY="${proxy_url}"
  export HTTPS_PROXY="${proxy_url}"
  export ALL_PROXY="${proxy_url}"
fi

echo "Starting ${brand_name} gateway on port ${gateway_port}..."
if [[ -n "${proxy_url}" ]]; then
  echo "Using proxy: ${proxy_url}"
fi

ERYUANCLAW_BRAND_NAME="${brand_name}" pnpm eryuanclaw gateway --port "${gateway_port}" --verbose
