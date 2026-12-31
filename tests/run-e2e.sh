#!/bin/sh
# Boots the server on a fresh database, runs the smoke tests, stops the server.
cd "$(dirname "$0")/.."
rm -f data/e2e.db
DB_PATH=./data/e2e.db PORT=3111 node src/server.js > /tmp/duelmaster-e2e.log 2>&1 &
PID=$!
# A fresh database imports the card pool and Lua scripts; wait for /health instead of guessing.
READY=0
for i in $(seq 1 80); do
  if curl -sf http://localhost:3111/health > /dev/null 2>&1; then READY=1; break; fi
  if ! kill -0 "$PID" 2>/dev/null; then break; fi
  sleep 0.5
done
if [ "$READY" != "1" ]; then
  echo "e2e server did not start:" >&2
  tail -20 /tmp/duelmaster-e2e.log >&2
  kill "$PID" 2>/dev/null
  rm -f data/e2e.db
  exit 1
fi
PORT=3111 node tests/e2e-smoke.mjs && PORT=3111 node tests/e2e-pvp.mjs && PORT=3111 node tests/e2e-social.mjs
CODE=$?
kill "$PID" 2>/dev/null
rm -f data/e2e.db
exit "$CODE"
