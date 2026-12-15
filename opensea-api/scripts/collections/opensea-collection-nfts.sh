#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -lt 1 ]; then
  echo "Usage: opensea-collection-nfts.sh <collection_slug> [limit] [next]" >&2
  exit 1
fi

# shellcheck source=_collection-url.sh disable=SC1091
source "$(dirname "$0")/_collection-url.sh"
slug="$(collection_slug "$1")"
limit="${2-}"
next="${3-}"

query="$(collection_query limit "$limit" next "$next")"

"$(dirname "$0")/../opensea-get.sh" "/api/v2/collection/${slug}/nfts" "$query"
