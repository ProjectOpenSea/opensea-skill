#!/usr/bin/env bash

url_encode() {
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

url_path_segment() {
  if [ -z "$1" ] || [ "$1" = "." ] || [ "$1" = ".." ]; then
    printf 'Invalid %s: expected a nonempty, non-dot path segment\n' "$2" >&2
    return 1
  fi
  url_encode "$1"
}

url_query() {
  local query="" value
  while [ "$#" -ge 2 ]; do
    if [ -n "$2" ]; then
      value=$(url_encode "$2")
      query="${query:+$query&}$1=$value"
    fi
    shift 2
  done
  printf '%s' "$query"
}
