#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -lt 1 ]; then
  echo "Usage: opensea-account-portfolio.sh <address> [timeframe] [chains]" >&2
  echo "Get portfolio stats (net worth, P&L). Timeframes: HOUR, DAY, WEEK, MONTH" >&2
  exit 1
fi

address="$(node "$(dirname "$0")/_account-path.cjs" "$1")"
timeframe="${2:-}"
chains="${3:-}"

query=$(node -e '
  const [timeframe, chains] = process.argv.slice(1)
  const params = new URLSearchParams()
  if (timeframe) params.set("timeframe", timeframe)
  if (chains) params.set("chains", chains)
  process.stdout.write(params.toString())
' -- "$timeframe" "$chains")

"$(dirname "$0")/../opensea-get.sh" "/api/v2/account/${address}/portfolio" "$query"
