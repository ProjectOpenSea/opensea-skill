#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -lt 1 ]; then
  echo "Usage: opensea-account-token-activity.sh <address> [chains] [tokens] [types] [limit] [next]" >&2
  exit 1
fi

address="$(node "$(dirname "$0")/_token-path.cjs" "$1")"
query=$(node -e '
  const [chains, tokens, types, limit, next] = process.argv.slice(1)
  const params = new URLSearchParams()
  for (const [key, value] of [["chains", chains], ["tokens", tokens], ["type", types]]) {
    for (const item of value.split(",").map(x => x.trim()).filter(Boolean)) params.append(key, item)
  }
  if (limit) params.set("limit", limit)
  if (next) params.set("next", next)
  process.stdout.write(params.toString())
' -- "${2-}" "${3-}" "${4-}" "${5-}" "${6-}")

"$(dirname "$0")/../opensea-get.sh" "/api/v2/account/${address}/token-activity" "$query"
