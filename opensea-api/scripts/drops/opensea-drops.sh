#!/usr/bin/env bash
set -euo pipefail

# Usage: opensea-drops.sh [type] [limit] [chains] [cursor]
# Example: opensea-drops.sh featured 20 ethereum,base

type="${1:-featured}"
limit="${2-}"
chains="${3-}"
cursor="${4-}"

script_dir="$(dirname "$0")"
# shellcheck source=../_url.sh disable=SC1091
source "$script_dir/../_url.sh"

query=$(url_query type "$type" limit "$limit" chains "$chains" cursor "$cursor")

"$script_dir/../opensea-get.sh" "/api/v2/drops" "$query"
