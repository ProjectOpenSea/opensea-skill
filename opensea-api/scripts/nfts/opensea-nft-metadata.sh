#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -ne 3 ]; then
  echo "Usage: opensea-nft-metadata.sh <chain> <contract_address> <token_id>" >&2
  exit 1
fi

path=$(node "$(dirname "$0")/_nft-path.cjs" metadata "$1" "$2" "$3")
"$(dirname "$0")/../opensea-get.sh" "$path"
