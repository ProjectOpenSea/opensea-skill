#!/usr/bin/env bash

order_path_segment() {
  local LC_ALL=C value="$1" char encoded="" hex i
  if [ -z "$value" ] || [ "$value" = "." ] || [ "$value" = ".." ]; then
    echo "invalid empty or dot order path segment" >&2
    return 1
  fi
  for ((i = 0; i < ${#value}; i++)); do
    char="${value:i:1}"
    case "$char" in
      [a-zA-Z0-9.~_-]) encoded+="$char" ;;
      *) printf -v hex '%%%02X' "'$char"; encoded+="$hex" ;;
    esac
  done
  printf '%s' "$encoded"
}
