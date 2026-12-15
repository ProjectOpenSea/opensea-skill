#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -ne 1 ]; then
  echo "Usage: opensea-drop.sh <collection_slug>" >&2
  echo "Example: opensea-drop.sh cool-cats" >&2
  exit 1
fi

script_dir="$(dirname "$0")"
# shellcheck source=../_url.sh disable=SC1091
source "$script_dir/../_url.sh"

slug=$(url_path_segment "$1" "collection slug")

"$script_dir/../opensea-get.sh" "/api/v2/drops/${slug}"
