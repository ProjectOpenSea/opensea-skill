#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -lt 1 ] || [ "$#" -gt 5 ]; then
  echo "Usage: opensea-best-listings-collection.sh <collection_slug> [limit] [next] [traits_json] [include_private_listings]" >&2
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
[ -z "${4-}" ] || order_query_add traits "$4"
if [ -n "${5-}" ]; then
  case "$5" in
    true|false) order_query_add include_private_listings "$5" ;;
    *) echo "include_private_listings must be true or false" >&2; exit 1 ;;
  esac
fi
"$(dirname "$0")/../opensea-get.sh" "/api/v2/listings/collection/${slug}/best" "$query"
