#!/usr/bin/env bash

order_encode() {
  local LC_ALL=C value="$1" char encoded="" hex i
  for ((i = 0; i < ${#value}; i++)); do
    char="${value:i:1}"
    case "$char" in
      [a-zA-Z0-9.~_-]) encoded+="$char" ;;
      *) printf -v hex '%%%02X' "'$char"; encoded+="$hex" ;;
    esac
  done
  printf '%s' "$encoded"
}

order_segment() {
  if [ -z "$1" ] || [ "$1" = "." ] || [ "$1" = ".." ]; then
    echo "invalid empty or dot path segment" >&2
    return 1
  fi
  order_encode "$1"
}

order_query_add() {
  local value
  value=$(order_encode "$2")
  query="${query:+$query&}$1=$value"
}
