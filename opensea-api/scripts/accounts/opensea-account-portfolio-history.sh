#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -lt 1 ]; then
  echo "Usage: opensea-account-portfolio-history.sh <address> [timeframe]" >&2
  echo "Get portfolio net-worth history. Timeframes: HOUR, DAY, WEEK, MONTH" >&2
  exit 1
fi

address="$(node "$(dirname "$0")/_account-path.cjs" "$1")"
timeframe="${2:-}"

query=$(node -e '
  const [timeframe] = process.argv.slice(1)
  const params = new URLSearchParams()
  if (timeframe) params.set("timeframe", timeframe)
  process.stdout.write(params.toString())
' -- "$timeframe")

"$(dirname "$0")/../opensea-get.sh" "/api/v2/account/${address}/portfolio/history" "$query"
