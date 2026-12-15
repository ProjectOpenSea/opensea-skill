#!/usr/bin/env bash
set -euo pipefail

# shellcheck source=_response-markers.sh disable=SC1091
source "$(dirname "$0")/_response-markers.sh"
# shellcheck source=_curl-auth.sh disable=SC1091
source "$(dirname "$0")/_curl-auth.sh"

if [ "$#" -lt 2 ]; then
  echo "Usage: opensea-post.sh <path> <json_body>" >&2
  echo "Example: opensea-post.sh /api/v2/listings/fulfillment_data '{\"listing\":{...}}'" >&2
  exit 1
fi

path="$1"
body="$2"

if [[ "$path" != /* ]]; then
  echo "opensea-post.sh: path must start with /" >&2
  exit 1
fi
base="${OPENSEA_BASE_URL:-https://api.opensea.io}"
key="${OPENSEA_API_KEY:-}"
key_file="${OPENSEA_CONFIG_DIR:-${HOME:-}/.opensea}/api_key"
if [ -z "$key" ] && [ -r "$key_file" ]; then
  key=$(tr -d '[:space:]' <"$key_file")
fi

if [ -z "$key" ]; then
  echo "OPENSEA_API_KEY is required (or a key cached in ~/.opensea/api_key)" >&2
  exit 1
fi

validate_curl_auth "$key" "${OPENSEA_AUTH_TOKEN:-}"

url="$base$path"

tmp_body=$(mktemp)
trap 'rm -f "$tmp_body"' EXIT

http_code=$(write_curl_auth_config "$key" "${OPENSEA_AUTH_TOKEN:-}" | curl -sS --connect-timeout 10 --max-time 30 -X POST \
  --config - \
  -H "User-Agent: opensea-skill/1.0" \
  -H "Content-Type: application/json" \
  -d "$body" \
  -w '%{http_code}' \
  -o "$tmp_body" \
  "$url") || {
  echo "opensea-post.sh: curl transport error (exit $?)" >&2
  exit 1
}

if [[ "$http_code" =~ ^2 ]]; then
  emit_response "$tmp_body"
  exit 0
fi

echo "opensea-post.sh: HTTP $http_code error" >&2
emit_response "$tmp_body" >&2
exit 1
