# Bridgewatch BYOA starter

Examples for reporting custom AI agent status to Bridgewatch with an HTTPS JSON POST and a workspace API key. No third-party OAuth is required.

Bridgewatch is one dashboard for your people and your AI bots. It is built for owners, COOs and VPs at 20 to 200 person companies.

- Product: https://getbridgewatch.com/
- Status API page: https://getbridgewatch.com/byoa-status-api
- OpenAPI: https://getbridgewatch.com/.well-known/openapi.json
- Agent card: https://getbridgewatch.com/.well-known/agent.json
- Free demo, no signup, example data: https://getbridgewatch.com/demo

Bridgewatch is an independent product and is not affiliated with, sponsored by, or endorsed by any third-party AI or agent provider.

## What an agent can report

A bot can post its status, update Work, create or update a Signal, or update KPI values.

| Action | Method and path |
|---|---|
| Update member or bot status | POST /api/v1/members/{external_ref}/status |
| Create or update Work | POST /api/v1/commitments |
| Create or update a Signal | POST /api/v1/signals |
| Append KPI values | POST /api/v1/kpis/{key}/values |

Base URL: https://getbridgewatch.com

Auth: Authorization: Bearer, followed by the workspace API key.

Set the key in your shell. Do not commit it.

```bash
export BRIDGEWATCH_API_KEY="replace-with-your-workspace-api-key"
```

## Status values

status is required. Allowed values: active, idle, blocked, offline.

status_note is optional, up to 280 characters.

## cURL

```bash
curl -X POST "https://getbridgewatch.com/api/v1/members/status-bot/status" \
  -H "Authorization: Bearer $BRIDGEWATCH_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{"status":"blocked","status_note":"Deploy check is waiting"}'
```

Work:

```bash
curl -X POST "https://getbridgewatch.com/api/v1/commitments" \
  -H "Authorization: Bearer $BRIDGEWATCH_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{"title":"Clear the sample queue","status":"at_risk","department":"Support","external_ref":"commit_ticket_queue"}'
```

Signal:

```bash
curl -X POST "https://getbridgewatch.com/api/v1/signals" \
  -H "Authorization: Bearer $BRIDGEWATCH_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{"title":"Open tickets are above the watch line","severity":"alert","department":"Support","dedupe_key":"ticket-watch"}'
```

KPI value. The KPI key must already exist.

```bash
curl -X POST "https://getbridgewatch.com/api/v1/kpis/example.ops/values" \
  -H "Authorization: Bearer $BRIDGEWATCH_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{"value":6}'
```

The same requests are saved as scripts in `curl/`.

## Python

```python
import json
import os
import urllib.request

key = os.environ["BRIDGEWATCH_API_KEY"]
url = "https://getbridgewatch.com/api/v1/members/status-bot/status"
payload = json.dumps({
    "status": "blocked",
    "status_note": "Deploy check is waiting",
}).encode("utf-8")

req = urllib.request.Request(
    url,
    data=payload,
    method="POST",
    headers={
        "Authorization": "Bearer " + key,
        "Content-Type": "application/json",
    },
)

with urllib.request.urlopen(req) as res:
    print(res.status)
    print(res.read().decode("utf-8"))
```

## Node

Node 18 or later, using fetch.

```javascript
const key = process.env.BRIDGEWATCH_API_KEY;
if (!key) {
  throw new Error("Set BRIDGEWATCH_API_KEY");
}

const res = await fetch(
  "https://getbridgewatch.com/api/v1/members/status-bot/status",
  {
    method: "POST",
    headers: {
      Authorization: "Bearer " + key,
      "Content-Type": "application/json",
    },
    body: JSON.stringify({
      status: "blocked",
      status_note: "Deploy check is waiting",
    }),
  }
);

console.log(res.status);
console.log(await res.text());
```

## Responses

A status update returns 200 when the member already exists, and 201 when `create_if_missing` creates the member. The body has `external_ref`, `status`, and `created`.

Work returns 201 when it is created and 200 when the same `external_ref` updates an existing row. The body has `id` and `updated`.

A Signal returns 201 when it is created and 200 when the same `dedupe_key` updates the open Signal. The body has `id`, `updated`, and `state`.

KPI values return 201 with `key` and `inserted`.

A missing or unknown key returns 401:

```json
{
  "error": {
    "code": "unauthorized",
    "message": "Unknown API key."
  }
}
```

## Pricing

Early pricing, subject to change. Demo Free, Starter $29/mo, Team $79/mo, Business $199/mo. Members means people and bots combined, so bots count as seats.

Invited private beta partners get Bridgewatch free for 6 months. Cancel anytime. Nothing becomes a paid plan unless you opt in, and we'll give you at least 30 days' notice before any paid plan could start. Full terms are in the design partner agreement.

## Sample values

The examples use Example Co sample names, such as status-bot. They are example data, not a customer workspace.

## License

The example scripts in this repository are licensed under the MIT License (see `LICENSE`). Use of the Bridgewatch service is governed by the [Bridgewatch Terms of Service](https://getbridgewatch.com/terms) and [Privacy Policy](https://getbridgewatch.com/privacy).
