#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -lt 1 ]; then
  echo "Usage: opensea-account-pack-rips.sh <address> [outcome] [categories] [limit] [cursor]" >&2
  echo "Requires a wallet token with read:packs for an owned address" >&2
  exit 1
fi

address="$(node "$(dirname "$0")/_account-path.cjs" "$1")"
query=$(node -e '
  const [outcome, categories, limit, cursor] = process.argv.slice(1)
  const params = new URLSearchParams()
  if (outcome) params.set("outcome", outcome)
  for (const category of categories.split(",").map(value => value.trim()).filter(Boolean)) {
    params.append("category", category)
  }
  if (limit) params.set("limit", limit)
  if (cursor) params.set("cursor", cursor)
  process.stdout.write(params.toString())
' -- "${2:-}" "${3:-}" "${4:-}" "${5:-}")

"$(dirname "$0")/../opensea-get.sh" "/api/v2/account/${address}/pack_rips" "$query"
