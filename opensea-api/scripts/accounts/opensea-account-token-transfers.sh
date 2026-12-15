#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -lt 3 ]; then
  echo "Usage: opensea-account-token-transfers.sh <address> <contract_address> <chain> [limit] [next]" >&2
  echo "Get the token transfers contributing to a wallet's position in a currency" >&2
  exit 1
fi

address="$(node "$(dirname "$0")/_account-path.cjs" "$1")"
contract_address="$2"
chain="$3"
limit="${4:-20}"
next="${5:-}"

query=$(node -e '
  const [contractAddress, chain, limit, next] = process.argv.slice(1)
  const params = new URLSearchParams({ contract_address: contractAddress, chain, limit })
  if (next) params.set("next", next)
  process.stdout.write(params.toString())
' -- "$contract_address" "$chain" "$limit" "$next")

"$(dirname "$0")/../opensea-get.sh" "/api/v2/account/${address}/pnl/token-transfers" "$query"
