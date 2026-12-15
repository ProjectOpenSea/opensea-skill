#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -lt 1 ]; then
  echo "Usage: opensea-assets-transfer.sh <body_json>" >&2
  echo 'Returns ordered unsigned transfer actions. This script does not sign or send them.' >&2
  echo 'Body shape: {"from_address":"0x...","to_address":"0x...","assets":[{"chain":"base","contract":"0x...","token_id":"42","quantity":"1"}]}' >&2
  echo 'quantity is a string in raw units ("1" for ERC-721).' >&2
  exit 1
fi

body="$1"

"$(dirname "$0")/../opensea-post.sh" "/api/v2/assets/transfer" "$body"
