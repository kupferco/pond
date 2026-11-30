#!/usr/bin/env bash
# How a Pond preview starts on the OpenPocket preview host (OP #639).
# The agent runs this with bash in the version's folder, with PORT and HOST set.
# It builds the same site the GitHub hosting workflow deploys (docs/ plus the sim page at /sim)
# and serves it on PORT with the same isolation headers as firebase.json.
set -euo pipefail
cd "$(dirname "$0")/../control-ui"

: "${PORT:?PORT is set by the agent}"

# Install only when needed (the host is a warm machine); then build docs/ + /sim into control-ui/site.
[ -d node_modules ] || npm ci
npm run build:site

echo "Serving the Pond site on ${HOST:-127.0.0.1}:$PORT"
exec npx --no-install vite preview --outDir site --port "$PORT" --host "${HOST:-127.0.0.1}" --strictPort
