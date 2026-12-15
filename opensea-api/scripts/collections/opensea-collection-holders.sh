#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -lt 1 ] || [ "$#" -gt 5 ]; then
  echo "Usage: opensea-collection-holders.sh <collection_slug> [limit] [cursor] [sort_direction] [owned_by]" >&2
  echo "Get holders of a collection ranked by quantity owned" >&2
  exit 1
fi

# shellcheck source=_collection-url.sh disable=SC1091
source "$(dirname "$0")/_collection-url.sh"
slug="$(collection_slug "$1")"
limit="${2:-20}"
cursor="${3:-}"
sort_direction="${4:-}"
owned_by="${5:-}"

query="$(collection_query limit "$limit" cursor "$cursor" sort_direction "$sort_direction" owned_by "$owned_by")"

"$(dirname "$0")/../opensea-get.sh" "/api/v2/collections/${slug}/holders" "$query"
