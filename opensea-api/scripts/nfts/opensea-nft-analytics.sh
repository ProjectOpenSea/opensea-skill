#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -lt 3 ]; then
  echo "Usage: opensea-nft-analytics.sh <chain> <contract> <token_id>" >&2
  echo "Get historical sale points for an NFT (chart data)" >&2
  exit 1
fi

path=$(node "$(dirname "$0")/_nft-path.cjs" analytics "$1" "$2" "$3")
"$(dirname "$0")/../opensea-get.sh" "$path"
