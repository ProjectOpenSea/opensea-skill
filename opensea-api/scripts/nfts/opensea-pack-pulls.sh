#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -gt 1 ]; then
  echo "Usage: opensea-pack-pulls.sh [url-encoded-query]" >&2
  echo "Example: opensea-pack-pulls.sh 'window=week&category=cards&limit=10'" >&2
  exit 1
fi

"$(dirname "$0")/../opensea-get.sh" "/api/v2/packs/pulls" "${1:-}"
