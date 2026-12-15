#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -lt 1 ]; then
  echo "Usage: opensea-account-offers-received.sh <address> [limit] [after] [collection_slugs] [chains] [sort_by] [sort_direction]" >&2
  echo "Get offers received by an account" >&2
  exit 1
fi

address="$(node "$(dirname "$0")/_account-path.cjs" "$1")"
limit="${2:-20}"
after="${3:-}"
collection_slugs="${4:-}"
chains="${5:-}"
sort_by="${6:-}"
sort_direction="${7:-}"

query=$(node -e '
  const [limit, after, collectionSlugs, chains, sortBy, sortDirection] = process.argv.slice(1)
  const params = new URLSearchParams({ limit })
  if (after) params.set("after", after)
  for (const value of collectionSlugs.split(",").map(v => v.trim()).filter(Boolean)) params.append("collection_slugs", value)
  for (const value of chains.split(",").map(v => v.trim()).filter(Boolean)) params.append("chains", value)
  if (sortBy) params.set("sort_by", sortBy)
  if (sortDirection) params.set("sort_direction", sortDirection)
  process.stdout.write(params.toString())
' -- "$limit" "$after" "$collection_slugs" "$chains" "$sort_by" "$sort_direction")

"$(dirname "$0")/../opensea-get.sh" "/api/v2/account/${address}/offers_received" "$query"
