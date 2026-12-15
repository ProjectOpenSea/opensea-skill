#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -lt 3 ]; then
  echo "Usage: opensea-token-price-history.sh <chain> <address> <start_time> [end_time] [bucket_size]" >&2
  echo "start_time/end_time are ISO 8601. bucket_size: 1s, 1m, 5m, 15m, 1h, 4h, 1d" >&2
  exit 1
fi

chain="$(node "$(dirname "$0")/_token-path.cjs" "$1")"
address="$(node "$(dirname "$0")/_token-path.cjs" "$2")"
start_time="$3"
end_time="${4:-}"
bucket_size="${5:-}"

query=$(node -e '
  const [start_time, end_time, bucket_size] = process.argv.slice(1)
  const params = new URLSearchParams({ start_time })
  if (end_time) params.set("end_time", end_time)
  if (bucket_size) params.set("bucket_size", bucket_size)
  process.stdout.write(params.toString())
' -- "$start_time" "$end_time" "$bucket_size")

"$(dirname "$0")/../opensea-get.sh" "/api/v2/chain/${chain}/token/${address}/price_history" "$query"
