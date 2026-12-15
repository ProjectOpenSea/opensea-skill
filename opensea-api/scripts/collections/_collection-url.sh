#!/usr/bin/env bash

# shellcheck source=../_url.sh disable=SC1091
source "$(dirname "${BASH_SOURCE[0]}")/../_url.sh"

collection_slug() {
  if [ -z "$1" ] || [ "$1" = "." ] || [ "$1" = ".." ]; then
    echo "Invalid collection slug" >&2
    return 1
  fi
  url_encode "$1"
}

collection_query() {
  url_query "$@"
}
