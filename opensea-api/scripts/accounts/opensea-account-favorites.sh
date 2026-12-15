#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -lt 1 ]; then
  echo "Usage: opensea-account-favorites.sh <address> [limit] [after] [sort_by] [sort_direction] [chains]" >&2
  echo "Get items favorited by an account" >&2
  exit 1
fi

address="$(node "$(dirname "$0")/_account-path.cjs" "$1")"
limit="${2:-20}"
after="${3:-}"
sort_by="${4:-}"
sort_direction="${5:-}"
chains="${6:-}"

query=$(node -e '
  const [limit, after, sortBy, sortDirection, chains] = process.argv.slice(1)
  const params = new URLSearchParams({ limit })
  if (after) params.set("after", after)
  if (sortBy) params.set("sort_by", sortBy)
  if (sortDirection) params.set("sort_direction", sortDirection)
  for (const chain of chains.split(",").map(value => value.trim()).filter(Boolean)) {
    params.append("chains", chain)
  }
  process.stdout.write(params.toString())
' -- "$limit" "$after" "$sort_by" "$sort_direction" "$chains")

"$(dirname "$0")/../opensea-get.sh" "/api/v2/account/${address}/favorites" "$query"
