#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -lt 2 ]; then
  echo "Usage: opensea-token-activity.sh <chain> <address> [limit] [cursor]" >&2
  echo "Get recent swap activity for a token (max limit 50)" >&2
  exit 1
fi

chain="$(node "$(dirname "$0")/_token-path.cjs" "$1")"
address="$(node "$(dirname "$0")/_token-path.cjs" "$2")"
limit="${3:-20}"
cursor="${4:-}"

query=$(node -e '
  const [limit, cursor] = process.argv.slice(1)
  const params = new URLSearchParams({ limit })
  if (cursor) params.set("cursor", cursor)
  process.stdout.write(params.toString())
' -- "$limit" "$cursor")

"$(dirname "$0")/../opensea-get.sh" "/api/v2/chain/${chain}/token/${address}/activity" "$query"
