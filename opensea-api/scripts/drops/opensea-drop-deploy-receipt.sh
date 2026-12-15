#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -lt 2 ]; then
  echo "Usage: opensea-drop-deploy-receipt.sh <chain> <tx_hash>" >&2
  echo "Get the receipt of a previously submitted drop-deploy transaction" >&2
  exit 1
fi

script_dir="$(dirname "$0")"
# shellcheck source=../_url.sh disable=SC1091
source "$script_dir/../_url.sh"

chain=$(url_path_segment "$1" "chain")
tx_hash=$(url_path_segment "$2" "transaction hash")

"$script_dir/../opensea-get.sh" "/api/v2/drops/deploy/${chain}/${tx_hash}/receipt"
