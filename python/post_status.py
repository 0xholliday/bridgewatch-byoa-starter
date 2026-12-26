#!/usr/bin/env python3
"""Post a bot status to Bridgewatch. Example data.

Uses the workspace API key from BRIDGEWATCH_API_KEY. Do not commit the key.
"""

import json
import os
import sys
import urllib.error
import urllib.request

key = os.environ.get("BRIDGEWATCH_API_KEY")
if not key:
    print("Set BRIDGEWATCH_API_KEY", file=sys.stderr)
    sys.exit(1)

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

try:
    with urllib.request.urlopen(req) as res:
        print(res.status)
        print(res.read().decode("utf-8"))
except urllib.error.HTTPError as err:
    print(err.code)
    print(err.read().decode("utf-8"))
    sys.exit(1)
