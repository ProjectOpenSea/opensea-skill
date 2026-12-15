#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -lt 1 ]; then
  echo "Usage: opensea-account-collections.sh <address> [limit] [after] [chains]" >&2
  echo "Get collections owned by an account" >&2
  exit 1
fi

address="$(node "$(dirname "$0")/_account-path.cjs" "$1")"
limit="${2:-20}"
after="${3:-}"
chains="${4:-}"

query=$(node -e '
  const [limit, after, chains] = process.argv.slice(1)
  const params = new URLSearchParams({ limit })
  if (after) params.set("after", after)
  for (const chain of chains.split(",").map(value => value.trim()).filter(Boolean)) {
    params.append("chains", chain)
  }
  process.stdout.write(params.toString())
' -- "$limit" "$after" "$chains")

"$(dirname "$0")/../opensea-get.sh" "/api/v2/account/${address}/collections" "$query"
