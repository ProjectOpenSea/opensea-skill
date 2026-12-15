#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -lt 3 ]; then
  echo "Usage: opensea-nft-owners.sh <chain> <contract> <token_id> [limit] [next]" >&2
  echo "Get owners of an NFT (paginated for ERC-1155s)" >&2
  exit 1
fi

path=$(node "$(dirname "$0")/_nft-path.cjs" owners "$1" "$2" "$3")
limit="${4:-20}"
next="${5:-}"
query=$(node -e '
  const [limit, next] = process.argv.slice(1)
  const params = new URLSearchParams({ limit })
  if (next) params.set("next", next)
  process.stdout.write(params.toString())
' -- "$limit" "$next")

"$(dirname "$0")/../opensea-get.sh" "$path" "$query"
