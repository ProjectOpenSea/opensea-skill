#!/usr/bin/env bash
set -euo pipefail

usage() {
  echo "Usage: opensea-fulfill-offer.sh [--protocol <address>] [--units-to-fill <n>] [--include-optional-creator-fees] [--contract <address> --token-id <id>] <chain> <order_hash> <fulfiller_address> [<contract_address> <token_id>]" >&2
  exit 1
}

protocol="0x0000000000000068f116a894984e2db1123eb395"
units=""
fees=false
recipient=""
contract=""
token_id=""
while [ "$#" -gt 0 ]; do
  case "$1" in
    --protocol|--units-to-fill|--recipient|--contract|--token-id)
      [ "$#" -ge 2 ] || usage
      case "$1" in
        --protocol) protocol="$2" ;;
        --units-to-fill) units="$2" ;;
        --recipient) recipient="$2" ;;
        --contract) contract="$2" ;;
        --token-id) token_id="$2" ;;
      esac
      shift 2 ;;
    --include-optional-creator-fees) fees=true; shift ;;
    --*) usage ;;
    *) break ;;
  esac
done
[ "$#" -eq 3 ] || [ "$#" -eq 5 ] || usage
chain="$1"
order_hash="$2"
fulfiller="$3"
if [ "$#" -eq 5 ]; then
  [ -z "$contract" ] && [ -z "$token_id" ] && [ -n "$4" ] && [ -n "$5" ] || usage
  contract="$4"
  token_id="$5"
fi
[ -z "$recipient" ] || usage
if { [ -n "$contract" ] && [ -z "$token_id" ]; } || { [ -z "$contract" ] && [ -n "$token_id" ]; }; then usage; fi
if [ -n "$units" ] && [[ ! "$units" =~ ^[1-9][0-9]*$ ]]; then
  echo "opensea-fulfill-offer.sh: units-to-fill must be a positive integer" >&2
  exit 1
fi
if [ -n "$units" ] && ! node -e 'const n = Number(process.argv[1]); process.exit(Number.isSafeInteger(n) ? 0 : 1)' "$units"; then
  echo "opensea-fulfill-offer.sh: units-to-fill must be a safe integer" >&2
  exit 1
fi

# Format check only; the API validates chain support (see GET /api/v2/chains)
valid_chains="^[a-z0-9_]+$"
if [[ ! "$chain" =~ $valid_chains ]]; then
  echo "opensea-fulfill-offer.sh: invalid chain '$chain'" >&2
  exit 1
fi

if [[ ! "$order_hash" =~ ^0x[0-9a-fA-F]+$ ]]; then
  echo "opensea-fulfill-offer.sh: order_hash must be hex (0x...)" >&2
  exit 1
fi

if [[ ! "$fulfiller" =~ ^0x[0-9a-fA-F]{40}$ ]]; then
  echo "opensea-fulfill-offer.sh: fulfiller must be a valid Ethereum address (0x + 40 hex chars)" >&2
  exit 1
fi

if [[ ! "$protocol" =~ ^0x[0-9a-fA-F]{40}$ ]] || { [ -n "$recipient" ] && [[ ! "$recipient" =~ ^0x[0-9a-fA-F]{40}$ ]]; } || { [ -n "$contract" ] && [[ ! "$contract" =~ ^0x[0-9a-fA-F]{40}$ ]]; } || { [ -n "$token_id" ] && [[ ! "$token_id" =~ ^[0-9]+$ ]]; }; then
  echo "opensea-fulfill-offer.sh: invalid address or token id" >&2
  exit 1
fi
body=$(node -e '
const [kind, chain, hash, fulfiller, protocol, units, fees, recipient, contract, tokenId] = process.argv.slice(1)
const body = { [kind]: { hash, chain, protocol_address: protocol }, fulfiller: { address: fulfiller } }
if (units) body.units_to_fill = Number(units)
if (fees === "true") body.include_optional_creator_fees = true
if (recipient) body.recipient = recipient
if (contract) body.consideration = { asset_contract_address: contract, token_id: tokenId }
process.stdout.write(JSON.stringify(body))
' "offer" "$chain" "$order_hash" "$fulfiller" "$protocol" "$units" "$fees" "$recipient" "$contract" "$token_id")

"$(dirname "$0")/../../opensea-api/scripts/opensea-post.sh" "/api/v2/offers/fulfillment_data" "$body"
