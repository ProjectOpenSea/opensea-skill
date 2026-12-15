#!/usr/bin/env bash
set -euo pipefail

echo "opensea-listings-nft.sh: the old NFT listings endpoint is not in the public API spec; use opensea-best-listing.sh <collection_slug> <token_id> [contract_address] [include_private_listings] for the best listing" >&2
exit 1
