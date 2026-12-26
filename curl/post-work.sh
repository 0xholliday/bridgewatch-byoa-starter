#!/usr/bin/env bash
# Create or update Work. The API path is commitments. Example data.
# Uses the workspace API key from BRIDGEWATCH_API_KEY. Do not commit the key.
set -euo pipefail

if [ -z "${BRIDGEWATCH_API_KEY:-}" ]; then
  echo "Set BRIDGEWATCH_API_KEY" >&2
  exit 1
fi

curl -sS -X POST "https://getbridgewatch.com/api/v1/commitments" \
  -H "Authorization: Bearer $BRIDGEWATCH_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{"title":"Clear the sample queue","status":"at_risk","department":"Support","external_ref":"commit_ticket_queue"}'
echo
