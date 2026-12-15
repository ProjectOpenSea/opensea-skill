#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -lt 3 ] || [ "$#" -gt 6 ] || [ "$1" != "--collection" ]; then
  echo "Usage: opensea-offers-nft.sh --collection <collection_slug> <token_id> [contract_address] [limit] [next] (the old chain/contract endpoint is not in the public API spec)" >&2
  exit 1
fi
shift

# shellcheck source=../_order-read.sh disable=SC1091
source "$(dirname "$0")/../_order-read.sh"
slug=$(order_segment "$1")
token_id=$(order_segment "$2")
query=""
[ -z "${3-}" ] || order_query_add contract_address "$3"
if [ -n "${4-}" ]; then
  if ! [[ "$4" =~ ^[0-9]{1,3}$ ]] || ! ((10#$4 >= 1 && 10#$4 <= 200)); then
    echo "limit must be between 1 and 200" >&2
    exit 1
  fi
  order_query_add limit "$4"
fi
[ -z "${5-}" ] || order_query_add next "$5"
"$(dirname "$0")/../opensea-get.sh" "/api/v2/offers/collection/${slug}/nfts/${token_id}" "$query"
