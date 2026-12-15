#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -lt 4 ]; then
  echo "Usage: opensea-token-ohlcv.sh <chain> <address> <start_time> <bucket_size> [end_time] [fill_time_window]" >&2
  echo "Returns OHLCV candles. bucket_size: 1s, 1m, 5m, 15m, 1h, 4h, 1d" >&2
  exit 1
fi

chain="$(node "$(dirname "$0")/_token-path.cjs" "$1")"
address="$(node "$(dirname "$0")/_token-path.cjs" "$2")"
start_time="$3"
bucket_size="$4"
end_time="${5:-}"
fill_time_window="${6:-}"

query=$(node -e '
  const [start_time, bucket_size, end_time, fill_time_window] = process.argv.slice(1)
  const params = new URLSearchParams({ start_time, bucket_size })
  if (end_time) params.set("end_time", end_time)
  if (fill_time_window) params.set("fill_time_window", fill_time_window)
  process.stdout.write(params.toString())
' -- "$start_time" "$bucket_size" "$end_time" "$fill_time_window")

"$(dirname "$0")/../opensea-get.sh" "/api/v2/chain/${chain}/token/${address}/ohlcv" "$query"
