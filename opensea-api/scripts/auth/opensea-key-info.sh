#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -ne 0 ]; then
  echo "Usage: opensea-key-info.sh" >&2
  exit 1
fi

"$(dirname "$0")/../opensea-get.sh" "/api/v2/auth/keys/info"
