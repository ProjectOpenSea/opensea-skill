#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -lt 1 ]; then
  echo "Usage: opensea-events-collection.sh <collection_slug> [event_types] [limit] [next] [after] [before] [traits_json]" >&2
  exit 1
fi

if [ "$1" = "." ] || [ "$1" = ".." ]; then
  echo "Invalid collection slug" >&2
  exit 1
fi
slug=$(node -p 'encodeURIComponent(process.argv[1])' -- "$1")
query=$(node -e '
  const [types, limit, next, after, before, traits] = process.argv.slice(1)
  const params = new URLSearchParams()
  for (const type of types.split(",").map(x => x.trim()).filter(Boolean)) params.append("event_type", type)
  for (const [key, value] of Object.entries({ limit, next, after, before, traits })) {
    if (value) params.set(key, value)
  }
  process.stdout.write(params.toString())
' -- "${2-}" "${3-}" "${4-}" "${5-}" "${6-}" "${7-}")

"$(dirname "$0")/../opensea-get.sh" "/api/v2/events/collection/${slug}" "$query"
