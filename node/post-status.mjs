// Post a bot status to Bridgewatch. Example data.
// Node 18 or later, using fetch.
// Uses the workspace API key from BRIDGEWATCH_API_KEY. Do not commit the key.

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
if (!res.ok) {
  process.exitCode = 1;
}
