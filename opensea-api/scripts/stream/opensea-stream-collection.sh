#!/usr/bin/env bash
set -euo pipefail

if [ "$#" -lt 1 ] || [ "$#" -gt 2 ]; then
  echo "Usage: opensea-stream-collection.sh <collection_slug[,slug...]|*> [event_type[,event_type...]]" >&2
  exit 1
fi

slugs="$1"
events="${2:-}"

if [ "$slugs" != "*" ] && [[ ! "$slugs" =~ ^[a-zA-Z0-9._~-]+(,[a-zA-Z0-9._~-]+)*$ ]]; then
  echo "opensea-stream-collection.sh: pass '*' or comma-separated collection slugs (letters, digits, '.', '_', '~', '-')" >&2
  exit 1
fi

if [ "$slugs" != "*" ]; then
  IFS=, read -r -a slug_list <<<"$slugs"
  if [ "${#slug_list[@]}" -gt 50 ]; then
    echo "opensea-stream-collection.sh: at most 50 collections per socket (got ${#slug_list[@]})" >&2
    exit 1
  fi
fi

if [ -n "$events" ] && [[ ! "$events" =~ ^[a-z_]+(,[a-z_]+)*$ ]]; then
  echo "opensea-stream-collection.sh: event types must be comma-separated, e.g. item_sold,item_listed" >&2
  exit 1
fi

key="${OPENSEA_API_KEY:-}"
key_file="${OPENSEA_CONFIG_DIR:-${HOME:-}/.opensea}/api_key"
if [ -z "$key" ] && [ -r "$key_file" ]; then
  key=$(tr -d '[:space:]' <"$key_file")
fi

if [ -z "$key" ]; then
  echo "OPENSEA_API_KEY is required (or a key cached in ~/.opensea/api_key)" >&2
  exit 1
fi

url="wss://stream-api.opensea.io/subscribe"
if [ "$slugs" != "*" ]; then
  url="${url}/${slugs}"
fi
if [ -n "$events" ]; then
  url="${url}?events=${events}"
fi
keepalive='{"type":"ping"}'

if command -v websocat >/dev/null 2>&1; then
  while sleep 25; do
    printf '%s\n' "$keepalive"
  done | websocat -t --protocol os.v2.jsonl -H "X-API-KEY: ${key}" "$url"
  exit 0
fi

if command -v wscat >/dev/null 2>&1; then
  cat <<INFO
wscat is installed, but it does not send the keepalive on its own.
Run: wscat -s os.v2.jsonl -H "X-API-KEY: \$OPENSEA_API_KEY" -c "$url"
Then send this at least every 30 seconds:
$keepalive
INFO
  exit 0
fi

echo "Install websocat (preferred) or wscat to use the Stream API." >&2
exit 1
