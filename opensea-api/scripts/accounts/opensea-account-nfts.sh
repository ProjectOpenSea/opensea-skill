#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -lt 2 ]; then
  echo "Usage: opensea-account-nfts.sh <chain> <wallet_address> [limit] [next] [collection] [include_auto_hidden]" >&2
  exit 1
fi

chain="$(node "$(dirname "$0")/_account-path.cjs" "$1")"
address="$(node "$(dirname "$0")/_account-path.cjs" "$2")"
limit="${3-}"
next="${4-}"
collection="${5-}"
include_auto_hidden="${6-}"

query=$(node -e '
  const [limit, next, collection, includeAutoHidden] = process.argv.slice(1)
  const params = new URLSearchParams()
  if (limit) params.set("limit", limit)
  if (next) params.set("next", next)
  if (collection) params.set("collection", collection)
  if (includeAutoHidden) params.set("include_auto_hidden", includeAutoHidden)
  process.stdout.write(params.toString())
' -- "$limit" "$next" "$collection" "$include_auto_hidden")

"$(dirname "$0")/../opensea-get.sh" "/api/v2/chain/${chain}/account/${address}/nfts" "$query"
