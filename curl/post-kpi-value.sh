#!/usr/bin/env bash
# Append a KPI value. The KPI key must already exist. Example data.
# Uses the workspace API key from BRIDGEWATCH_API_KEY. Do not commit the key.
set -euo pipefail

if [ -z "${BRIDGEWATCH_API_KEY:-}" ]; then
  echo "Set BRIDGEWATCH_API_KEY" >&2
  exit 1
fi

curl -sS -X POST "https://getbridgewatch.com/api/v1/kpis/example.ops/values" \
  -H "Authorization: Bearer $BRIDGEWATCH_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{"value":6}'
echo
