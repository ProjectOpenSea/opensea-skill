#!/usr/bin/env bash
set -euo pipefail

usage() {
  echo "Usage: opensea-fulfill-listing-actions.sh [--recipient <address>] [--contract <address> --token-id <id>] [--units-to-fill <n>] [--include-optional-creator-fees] <chain> <order_identifier> <protocol_address> <fulfiller>" >&2
  exit 1
}

recipient=""
contract=""
token_id=""
units_to_fill=""
include_optional_creator_fees=false
while [ "$#" -gt 0 ]; do
  case "$1" in
    --recipient)
      [ "$#" -ge 2 ] || usage
      recipient="$2"
      shift 2
      ;;
    --contract|--token-id)
      [ "$#" -ge 2 ] || usage
      if [ "$1" = "--contract" ]; then contract="$2"; else token_id="$2"; fi
      shift 2
      ;;
    --units-to-fill)
      [ "$#" -ge 2 ] || usage
      units_to_fill="$2"
      shift 2
      ;;
    --include-optional-creator-fees)
      include_optional_creator_fees=true
      shift
      ;;
    --*) usage ;;
    *) break ;;
  esac
done

[ "$#" -eq 4 ] || usage
chain="$1"
order_identifier="$2"
protocol_address="$3"
fulfiller="$4"

[[ "$chain" =~ ^[a-z0-9_]+$ ]] || {
  echo "opensea-fulfill-listing-actions.sh: invalid chain '$chain'" >&2
  exit 1
}
if { [ -n "$contract" ] && [ -z "$token_id" ]; } || { [ -z "$contract" ] && [ -n "$token_id" ]; }; then
  echo "opensea-fulfill-listing-actions.sh: --contract and --token-id must be provided together" >&2
  exit 1
fi
if [ -n "$units_to_fill" ] && [[ ! "$units_to_fill" =~ ^[1-9][0-9]*$ ]]; then
  echo "opensea-fulfill-listing-actions.sh: units-to-fill must be a positive integer" >&2
  exit 1
fi
if [ -n "$units_to_fill" ] && ! node -e 'process.exit(Number.isSafeInteger(Number(process.argv[1])) ? 0 : 1)' "$units_to_fill"; then
  echo "opensea-fulfill-listing-actions.sh: units-to-fill must be a safe integer" >&2
  exit 1
fi
command -v jq >/dev/null || {
  echo "opensea-fulfill-listing-actions.sh: jq is required" >&2
  exit 1
}

body=$(jq -n \
  --arg hash "$order_identifier" \
  --arg chain "$chain" \
  --arg protocol_address "$protocol_address" \
  --arg fulfiller "$fulfiller" \
  --arg recipient "$recipient" \
  --arg contract "$contract" \
  --arg token_id "$token_id" \
  --arg units_to_fill "$units_to_fill" \
  --argjson include_optional_creator_fees "$include_optional_creator_fees" \
  '{
    listing: {hash: $hash, chain: $chain, protocol_address: $protocol_address},
    fulfiller: {address: $fulfiller},
    include_optional_creator_fees: $include_optional_creator_fees
  }
  + (if $recipient == "" then {} else {recipient: $recipient} end)
  + (if $contract == "" then {} else {consideration: {asset_contract_address: $contract, token_id: $token_id}} end)
  + (if $units_to_fill == "" then {} else {units_to_fill: ($units_to_fill | tonumber)} end)')

OPENSEA_AUTH_TOKEN='' "$(dirname "$0")/../../opensea-api/scripts/opensea-post.sh" \
  "/api/v2/listings/fulfillment/actions" "$body"
