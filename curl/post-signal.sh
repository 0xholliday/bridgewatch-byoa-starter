#!/usr/bin/env bash
# Create or update a Signal. Example data.
# Uses the workspace API key from BRIDGEWATCH_API_KEY. Do not commit the key.
set -euo pipefail

if [ -z "${BRIDGEWATCH_API_KEY:-}" ]; then
  echo "Set BRIDGEWATCH_API_KEY" >&2
  exit 1
fi

curl -sS -X POST "https://getbridgewatch.com/api/v1/signals" \
  -H "Authorization: Bearer $BRIDGEWATCH_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{"title":"Open tickets are above the watch line","severity":"alert","department":"Support","dedupe_key":"ticket-watch"}'
echo
