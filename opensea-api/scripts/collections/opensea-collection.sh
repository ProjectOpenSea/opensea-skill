#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -ne 1 ]; then
  echo "Usage: opensea-collection.sh <collection_slug>" >&2
  exit 1
fi

# shellcheck source=_collection-url.sh disable=SC1091
source "$(dirname "$0")/_collection-url.sh"
slug="$(collection_slug "$1")"

"$(dirname "$0")/../opensea-get.sh" "/api/v2/collections/${slug}"
