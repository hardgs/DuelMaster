#!/bin/sh
# Boots the server on a fresh database, runs the smoke test, stops the server.
cd "$(dirname "$0")/.."
rm -f data/e2e.db
DB_PATH=./data/e2e.db PORT=3111 node src/server.js > /tmp/duelmaster-e2e.log 2>&1 &
PID=$!
sleep 6
PORT=3111 node tests/e2e-smoke.mjs && PORT=3111 node tests/e2e-pvp.mjs
CODE=$?
kill $PID 2>/dev/null
rm -f data/e2e.db
exit $CODE
