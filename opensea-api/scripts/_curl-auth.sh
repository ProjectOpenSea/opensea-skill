#!/usr/bin/env bash

validate_curl_auth() {
  local value
  for value in "$1" "$2"; do
    if [[ "$value" == *$'\n'* || "$value" == *$'\r'* ]]; then
      echo "API credentials must not contain newlines" >&2
      return 1
    fi
  done
}

write_curl_auth_config() {
  local value="$1" token="$2"
  value=${value//\\/\\\\}
  value=${value//\"/\\\"}
  printf 'header = "x-api-key: %s"\n' "$value"
  if [ -n "$token" ]; then
    value=${token//\\/\\\\}
    value=${value//\"/\\\"}
    printf 'header = "Authorization: Bearer %s"\n' "$value"
  fi
}
