#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -lt 2 ] || [ "$#" -gt 3 ]; then
  echo "Usage: opensea-order.sh <chain> <order_hash> [protocol_address]" >&2
  echo "Example: opensea-order.sh ethereum 0x1234..." >&2
  exit 1
fi

# shellcheck source=_order-path.sh disable=SC1091
source "$(dirname "$0")/_order-path.sh"
chain=$(order_path_segment "$1")
order_hash=$(order_path_segment "$2")
protocol=$(order_path_segment "${3-0x0000000000000068f116a894984e2db1123eb395}")

"$(dirname "$0")/../opensea-get.sh" "/api/v2/orders/chain/${chain}/protocol/${protocol}/${order_hash}"
