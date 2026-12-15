#!/usr/bin/env bash
set -euo pipefail

# Usage: opensea-collections-trending.sh [timeframe] [limit] [chains] [category] [cursor]
# Example: opensea-collections-trending.sh one_day 20 ethereum,base pfps

timeframe="${1:-one_day}"
limit="${2-}"
chains="${3-}"
category="${4-}"
cursor="${5-}"

query=$(node -e '
  const [timeframe, limit, chains, category, cursor] = process.argv.slice(1)
  const params = new URLSearchParams({ timeframe })
  for (const [key, value] of Object.entries({ limit, chains, category, cursor })) {
    if (value) params.set(key, value)
  }
  process.stdout.write(params.toString())
' -- "$timeframe" "$limit" "$chains" "$category" "$cursor")

"$(dirname "$0")/../opensea-get.sh" "/api/v2/collections/trending" "$query"
