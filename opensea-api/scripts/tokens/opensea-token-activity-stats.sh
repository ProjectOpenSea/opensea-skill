#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -lt 2 ] || [ "$#" -gt 3 ]; then
  echo "Usage: opensea-token-activity-stats.sh <chain> <address> [windows]" >&2
  exit 1
fi

path=$(node -e 'const [chain, address] = process.argv.slice(1).map(encodeURIComponent); process.stdout.write("/api/v2/chain/" + chain + "/token/" + address + "/activity/stats")' "$1" "$2")
query=""
if [ "$#" -eq 3 ]; then
  query=$(node -e 'const p = new URLSearchParams({ windows: process.argv[1] }); process.stdout.write(p.toString())' "$3")
fi
"$(dirname "$0")/../opensea-get.sh" "$path" "$query"
