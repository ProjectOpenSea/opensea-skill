#!/usr/bin/env bash
set -euo pipefail

# Usage: opensea-token-groups.sh [limit] [cursor]
# Example: opensea-token-groups.sh 25

limit="${1-}"
cursor="${2-}"

query=$(node -e '
  const [limit, cursor] = process.argv.slice(1)
  const params = new URLSearchParams()
  if (limit) params.set("limit", limit)
  if (cursor) params.set("cursor", cursor)
  process.stdout.write(params.toString())
' -- "$limit" "$cursor")

"$(dirname "$0")/../opensea-get.sh" "/api/v2/token-groups" "$query"
