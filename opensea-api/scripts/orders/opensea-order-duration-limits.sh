#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -ne 1 ]; then
  echo "Usage: opensea-order-duration-limits.sh <item_offer|collection_offer|trait_offer|listing>" >&2
  exit 1
fi
case "$1" in
  item_offer|collection_offer|trait_offer|listing) ;;
  *) echo "Invalid order type: $1" >&2; exit 1 ;;
esac

"$(dirname "$0")/../opensea-get.sh" "/api/v2/orders/duration_limits" "order_type=$1"
