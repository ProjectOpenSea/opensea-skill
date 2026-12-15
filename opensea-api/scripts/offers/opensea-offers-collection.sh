#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -lt 1 ] || [ "$#" -gt 4 ]; then
  echo "Usage: opensea-offers-collection.sh <collection_slug> [limit] [next] [maker]" >&2
  exit 1
fi

# shellcheck source=../_order-read.sh disable=SC1091
source "$(dirname "$0")/../_order-read.sh"
slug=$(order_segment "$1")
query=""
if [ -n "${2-}" ]; then
  if ! [[ "$2" =~ ^[0-9]{1,3}$ ]] || ! ((10#$2 >= 1 && 10#$2 <= 200)); then
    echo "limit must be between 1 and 200" >&2
    exit 1
  fi
  order_query_add limit "$2"
fi
[ -z "${3-}" ] || order_query_add next "$3"
[ -z "${4-}" ] || order_query_add maker "$4"
"$(dirname "$0")/../opensea-get.sh" "/api/v2/offers/collection/${slug}/all" "$query"
