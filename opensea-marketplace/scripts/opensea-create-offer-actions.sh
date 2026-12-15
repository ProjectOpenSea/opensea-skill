#!/usr/bin/env bash
set -euo pipefail

usage() {
  echo "Usage: opensea-create-offer-actions.sh [--start-time <iso>] [--end-time <iso>] [--use-creator-fee] <chain> <contract> <token_id> <maker> <quantity> <amount> <currency_address>" >&2
  echo "  currency_address is a token mint/contract address, not a symbol; native SOL uses 11111111111111111111111111111111" >&2
  exit 1
}

start_time=""
end_time=""
use_creator_fee=false
while [ "$#" -gt 0 ]; do
  case "$1" in
    --start-time)
      [ "$#" -ge 2 ] || usage
      start_time="$2"
      shift 2
      ;;
    --end-time)
      [ "$#" -ge 2 ] || usage
      end_time="$2"
      shift 2
      ;;
    --use-creator-fee)
      use_creator_fee=true
      shift
      ;;
    --*) usage ;;
    *) break ;;
  esac
done

[ "$#" -eq 7 ] || usage
chain="$1"
contract="$2"
token_id="$3"
maker="$4"
quantity="$5"
amount="$6"
currency_address="$7"

[[ "$chain" =~ ^[a-z0-9_]+$ ]] || {
  echo "opensea-create-offer-actions.sh: invalid chain '$chain'" >&2
  exit 1
}
[[ "$quantity" =~ ^[1-9][0-9]*$ ]] || {
  echo "opensea-create-offer-actions.sh: quantity must be a positive integer" >&2
  exit 1
}
command -v jq >/dev/null || {
  echo "opensea-create-offer-actions.sh: jq is required" >&2
  exit 1
}

body=$(jq -n \
  --arg chain "$chain" \
  --arg contract "$contract" \
  --arg token_id "$token_id" \
  --arg maker "$maker" \
  --argjson quantity "$quantity" \
  --arg amount "$amount" \
  --arg currency "$currency_address" \
  --arg start_time "$start_time" \
  --arg end_time "$end_time" \
  --argjson use_creator_fee "$use_creator_fee" \
  '{
    item: {chain: $chain, contract: $contract, token_id: $token_id},
    address: $maker,
    quantity: $quantity,
    price: {amount: $amount, currency: $currency}
  }
  + (if $start_time == "" then {} else {start_time: $start_time} end)
  + (if $end_time == "" then {} else {end_time: $end_time} end)
  + (if $use_creator_fee then {use_creator_fee: true} else {} end)')

exec "$(dirname "$0")/../../opensea-api/scripts/opensea-post.sh" "/api/v2/offers/actions" "$body"
