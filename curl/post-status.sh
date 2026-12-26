#!/usr/bin/env bash
# Post a bot status. Example data.
# Uses the workspace API key from BRIDGEWATCH_API_KEY. Do not commit the key.
set -euo pipefail

if [ -z "${BRIDGEWATCH_API_KEY:-}" ]; then
  echo "Set BRIDGEWATCH_API_KEY" >&2
  exit 1
fi

curl -sS -X POST "https://getbridgewatch.com/api/v1/members/status-bot/status" \
  -H "Authorization: Bearer $BRIDGEWATCH_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{"status":"blocked","status_note":"Deploy check is waiting"}'
echo
