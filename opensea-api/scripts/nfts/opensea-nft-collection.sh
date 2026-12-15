#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -ne 3 ]; then
  echo "Usage: opensea-nft-collection.sh <chain> <contract_address> <token_id>" >&2
  exit 1
fi

path=$(node -e 'const [chain, contract, token] = process.argv.slice(1).map(encodeURIComponent); process.stdout.write("/api/v2/chain/" + chain + "/contract/" + contract + "/nfts/" + token + "/collection")' "$1" "$2" "$3")
"$(dirname "$0")/../opensea-get.sh" "$path"
