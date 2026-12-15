#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -lt 2 ]; then
  echo "Usage: opensea-token-holders.sh <chain> <address> [limit] [cursor] [sort_by] [sort_direction]" >&2
  echo "Get paginated holders for a token, with aggregate distribution health (STRONG | HEALTHY | CONCERNING | BAD)" >&2
  exit 1
fi

chain="$(node "$(dirname "$0")/_token-path.cjs" "$1")"
address="$(node "$(dirname "$0")/_token-path.cjs" "$2")"
limit="${3:-20}"
cursor="${4:-}"
sort_by="${5:-}"
sort_direction="${6:-}"

query=$(node -e '
  const [limit, cursor, sort_by, sort_direction] = process.argv.slice(1)
  const params = new URLSearchParams({ limit })
  for (const [key, value] of Object.entries({ cursor, sort_by, sort_direction })) {
    if (value) params.set(key, value)
  }
  process.stdout.write(params.toString())
' -- "$limit" "$cursor" "$sort_by" "$sort_direction")

"$(dirname "$0")/../opensea-get.sh" "/api/v2/chain/${chain}/token/${address}/holders" "$query"
