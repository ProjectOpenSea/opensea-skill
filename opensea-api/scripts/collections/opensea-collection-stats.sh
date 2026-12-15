#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -lt 1 ] || [ "$#" -gt 2 ]; then
  echo "Usage: opensea-collection-stats.sh <collection_slug> [volume_timeframe]" >&2
  echo "Example: opensea-collection-stats.sh boredapeyachtclub" >&2
  exit 1
fi

# shellcheck source=_collection-url.sh disable=SC1091
source "$(dirname "$0")/_collection-url.sh"
slug="$(collection_slug "$1")"
volume_timeframe="${2-}"
if [ -n "$volume_timeframe" ]; then
  case "$volume_timeframe" in
    one_hour|one_day|seven_days|thirty_days|one_year) ;;
    *) echo "Invalid volume timeframe" >&2; exit 1 ;;
  esac
fi
query="$(collection_query volume_timeframe "$volume_timeframe")"

"$(dirname "$0")/../opensea-get.sh" "/api/v2/collections/${slug}/stats" "$query"
