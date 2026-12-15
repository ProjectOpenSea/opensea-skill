#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -lt 2 ] || [ "$#" -gt 3 ]; then
  echo "Usage: opensea-best-offer.sh <collection_slug> <token_id> [contract_address]" >&2
  exit 1
fi

# shellcheck source=../_order-read.sh disable=SC1091
source "$(dirname "$0")/../_order-read.sh"
slug=$(order_segment "$1")
token_id=$(order_segment "$2")
query=""
[ -z "${3-}" ] || order_query_add contract_address "$3"
"$(dirname "$0")/../opensea-get.sh" "/api/v2/offers/collection/${slug}/nfts/${token_id}/best" "$query"
