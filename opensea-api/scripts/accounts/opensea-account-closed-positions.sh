#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -lt 1 ]; then
  echo "Usage: opensea-account-closed-positions.sh <address> [limit] [sort_by] [next]" >&2
  echo "Get closed (realized) trading positions for a wallet" >&2
  exit 1
fi

address="$(node "$(dirname "$0")/_account-path.cjs" "$1")"
limit="${2:-20}"
sort_by="${3:-}"
next="${4:-}"

query=$(node -e '
  const [limit, sortBy, next] = process.argv.slice(1)
  const params = new URLSearchParams({ limit })
  if (sortBy) params.set("sort_by", sortBy)
  if (next) params.set("next", next)
  process.stdout.write(params.toString())
' -- "$limit" "$sort_by" "$next")

"$(dirname "$0")/../opensea-get.sh" "/api/v2/account/${address}/pnl/closed-positions" "$query"
