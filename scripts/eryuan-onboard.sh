#!/usr/bin/env bash

set -euo pipefail

base_url="${ERYUAN_BASE_URL:-}"
api_key="${ERYUAN_API_KEY:-}"
model_id="${ERYUAN_MODEL_ID:-}"
provider_id="${ERYUAN_PROVIDER_ID:-eryuan}"
compatibility="${ERYUAN_COMPATIBILITY:-openai}"
brand_name="${ERYUAN_BRAND_NAME:-二元CLAW}"
workspace_dir="${ERYUAN_WORKSPACE:-$HOME/.eryuanclaw/workspace}"
proxy_url="${ERYUAN_PROXY:-}"

if [[ -z "${base_url}" ]]; then
  echo "Missing ERYUAN_BASE_URL"
  echo "Example: export ERYUAN_BASE_URL='https://api.openai.com/v1'"
  exit 1
fi

if [[ -z "${api_key}" ]]; then
  echo "Missing ERYUAN_API_KEY"
  echo "Example: export ERYUAN_API_KEY='sk-...'"
  exit 1
fi

if [[ -z "${model_id}" ]]; then
  echo "Missing ERYUAN_MODEL_ID"
  echo "Example: export ERYUAN_MODEL_ID='gpt-4o-mini'"
  exit 1
fi

if [[ "${compatibility}" != "openai" && "${compatibility}" != "anthropic" ]]; then
  echo "Invalid ERYUAN_COMPATIBILITY: ${compatibility}"
  echo "Allowed values: openai | anthropic"
  exit 1
fi

if [[ -n "${proxy_url}" ]]; then
  export HTTP_PROXY="${proxy_url}"
  export HTTPS_PROXY="${proxy_url}"
  export ALL_PROXY="${proxy_url}"
fi

echo "Bootstrapping ${brand_name} with custom provider..."
if [[ -n "${proxy_url}" ]]; then
  echo "Using proxy: ${proxy_url}"
fi
ERYUANCLAW_BRAND_NAME="${brand_name}" pnpm eryuanclaw onboard \
  --non-interactive \
  --accept-risk \
  --flow quickstart \
  --auth-choice custom-api-key \
  --workspace "${workspace_dir}" \
  --custom-base-url "${base_url}" \
  --custom-api-key "${api_key}" \
  --custom-model-id "${model_id}" \
  --custom-provider-id "${provider_id}" \
  --custom-compatibility "${compatibility}" \
  --skip-channels \
  --skip-skills

echo ""
echo "Done."
echo "Next:"
echo "  ERYUANCLAW_BRAND_NAME='${brand_name}' pnpm eryuanclaw gateway --port 18789 --verbose"
