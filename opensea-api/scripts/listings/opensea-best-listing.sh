#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -lt 2 ] || [ "$#" -gt 4 ]; then
  echo "Usage: opensea-best-listing.sh <collection_slug> <token_id> [contract_address] [include_private_listings]" >&2
  exit 1
fi

# shellcheck source=../_order-read.sh disable=SC1091
source "$(dirname "$0")/../_order-read.sh"
slug=$(order_segment "$1")
token_id=$(order_segment "$2")
query=""
[ -z "${3-}" ] || order_query_add contract_address "$3"
if [ -n "${4-}" ]; then
  [[ "$4" = true || "$4" = false ]] || { echo "include_private_listings must be true or false" >&2; exit 1; }
  order_query_add include_private_listings "$4"
fi
"$(dirname "$0")/../opensea-get.sh" "/api/v2/listings/collection/${slug}/nfts/${token_id}/best" "$query"
