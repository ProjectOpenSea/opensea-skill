#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -lt 6 ]; then
  echo "Usage: opensea-drop-deploy.sh <chain> <contract_name> <contract_symbol> <drop_type> <token_type> <sender>" >&2
  echo "Returns ready-to-sign transaction data for deploying a new drop contract" >&2
  echo "Example: opensea-drop-deploy.sh ethereum 'My NFT Collection' MNFT seadrop_v1_erc721 erc721_standard 0xd8dA6BF26964aF9D7eEd9e03E53415D37aA96045" >&2
  exit 1
fi

chain="$1"
name="$2"
symbol="$3"
drop_type="$4"
token_type="$5"
sender="$6"

# Validate Ethereum address
if [[ ! "$sender" =~ ^0x[0-9a-fA-F]{40}$ ]]; then
  echo "opensea-drop-deploy.sh: sender must be a valid Ethereum address" >&2
  exit 1
fi

json_string() {
  local LC_ALL=C value="$1" char i
  printf '"'
  for ((i = 0; i < ${#value}; i++)); do
    char="${value:i:1}"
    case "$char" in
      '"'|\\) printf '\\%s' "$char" ;;
      [[:cntrl:]]) printf '\\u%04x' "'$char" ;;
      *) printf '%s' "$char" ;;
    esac
  done
  printf '"'
}

body=$(printf '{"chain":%s,"contract_name":%s,"contract_symbol":%s,"drop_type":%s,"token_type":%s,"sender":%s}' \
  "$(json_string "$chain")" "$(json_string "$name")" "$(json_string "$symbol")" \
  "$(json_string "$drop_type")" "$(json_string "$token_type")" "$(json_string "$sender")")

"$(dirname "$0")/../opensea-post.sh" "/api/v2/drops/deploy" "$body"
