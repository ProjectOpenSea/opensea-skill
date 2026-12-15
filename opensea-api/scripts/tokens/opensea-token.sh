#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -lt 2 ]; then
  echo "Usage: opensea-token.sh <chain> <address>" >&2
  exit 1
fi

chain="$(node "$(dirname "$0")/_token-path.cjs" "$1")"
address="$(node "$(dirname "$0")/_token-path.cjs" "$2")"
"$(dirname "$0")/../opensea-get.sh" "/api/v2/chain/${chain}/token/${address}"
