#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -lt 1 ] || [ "$#" -gt 5 ]; then
  echo "Usage: opensea-collection-offer-aggregates.sh <collection_slug> [limit] [cursor] [sort_direction] [include_depth]" >&2
  echo "Get top offers for a collection grouped by price level" >&2
  exit 1
fi

# shellcheck source=_collection-url.sh disable=SC1091
source "$(dirname "$0")/_collection-url.sh"
slug="$(collection_slug "$1")"
limit="${2:-20}"
cursor="${3:-}"
sort_direction="${4:-}"
include_depth="${5-}"
if [ -n "$include_depth" ] && [[ "$include_depth" != true && "$include_depth" != false ]]; then
  echo "include_depth must be true or false" >&2
  exit 1
fi

query="$(collection_query limit "$limit" cursor "$cursor" sort_direction "$sort_direction" include_depth "$include_depth")"

"$(dirname "$0")/../opensea-get.sh" "/api/v2/collections/${slug}/offer_aggregates" "$query"
