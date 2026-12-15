#!/usr/bin/env bash
set -euo pipefail

# Usage: opensea-collections-top.sh [sort_by] [limit] [chains] [category] [cursor]
# Example: opensea-collections-top.sh one_day_volume 50 ethereum,base art

sort_by="${1:-one_day_volume}"
limit="${2-}"
chains="${3-}"
category="${4-}"
cursor="${5-}"

query=$(node -e '
  const [sortBy, limit, chains, category, cursor] = process.argv.slice(1)
  const params = new URLSearchParams({ sort_by: sortBy })
  for (const [key, value] of Object.entries({ limit, chains, category, cursor })) {
    if (value) params.set(key, value)
  }
  process.stdout.write(params.toString())
' -- "$sort_by" "$limit" "$chains" "$category" "$cursor")

"$(dirname "$0")/../opensea-get.sh" "/api/v2/collections/top" "$query"
