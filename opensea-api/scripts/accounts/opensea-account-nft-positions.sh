#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -lt 1 ]; then
  echo "Usage: opensea-account-nft-positions.sh <address> [state] [chains] [sort_by] [limit] [cursor]" >&2
  echo "Get NFT positions using a wallet identity token" >&2
  exit 1
fi

address="$(node "$(dirname "$0")/_account-path.cjs" "$1")"
state="${2:-}"
chains="${3:-}"
sort_by="${4:-}"
limit="${5:-}"
cursor="${6:-}"

query=$(node -e '
  const [state, chains, sortBy, limit, cursor] = process.argv.slice(1)
  const params = new URLSearchParams()
  if (state) params.set("state", state)
  if (chains) for (const chain of chains.split(",")) params.append("chains", chain.trim())
  if (sortBy) params.set("sort_by", sortBy)
  if (limit) params.set("limit", limit)
  if (cursor) params.set("cursor", cursor)
  process.stdout.write(params.toString())
' -- "$state" "$chains" "$sort_by" "$limit" "$cursor")

"$(dirname "$0")/../opensea-get.sh" "/api/v2/account/${address}/nft_positions" "$query"
