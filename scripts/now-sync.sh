#!/usr/bin/env bash
set -euo pipefail

now_page="content/now.md"
api_url="https://api.omg.lol/address/dakota/now"

if [ -z "${OMG_KEY:-}" ]; then
  echo "Error: OMG_KEY is not set." >&2
  exit 1
fi

if ! command -v jq >/dev/null 2>&1; then
  echo "Error: jq is required." >&2
  exit 1
fi

if [ ! -f "$now_page" ]; then
  echo "Error: Could not read $now_page." >&2
  exit 1
fi

if ! body=$(awk '
  NR == 1 {
    if ($0 !~ /^\+\+\+[[:space:]]*$/) exit 1
    infm = 1
    next
  }
  infm && /^\+\+\+[[:space:]]*$/ { infm = 0; found = 1; next }
  found && !started && /^[[:space:]]*$/ { next }
  found { started = 1; print }
  END { if (!found) exit 1 }
' "$now_page"); then
  echo "Error: Could not parse front matter in $now_page." >&2
  exit 1
fi

body=$(printf '%s\n' "$body" \
  | sed -E '/^\{\{[<%][[:space:]]*now-updated[[:space:]]*[>%]\}\}[[:space:]]*$/d' \
  | sed -e '/./,$!d')

body=$(printf '%s\n' "$body" | awk '
  { lines[NR] = $0 }
  END {
    cut = 0
    for (i = 1; i <= NR; i++) {
      if (lines[i] ~ /^---[[:space:]]*$/ && i + 2 <= NR && lines[i + 1] ~ /^[[:space:]]*$/ && tolower(lines[i + 2]) ~ /^(p\.?s\.?|\*p\.?s\.?\*|_p\.?s\.?_)[[:space:]]*$/) {
        cut = i
      }
    }
    for (i = 1; i < (cut ? cut : NR + 1); i++) print lines[i]
  }
')

bt=$(printf '\140')
header=$(printf '%s\n' \
  '{profile-picture}' \
  '' \
  '# {address}' \
  '' \
  '{last-updated}' \
  '' \
  "This page is a mirror of my ${bt}/now${bt} page at https://chambers.io/now" \
  '' \
  '--- Now ---')

footer=$(printf '%s\n' \
  '---' \
  '' \
  "*P.S.* - you can view the [history of this page in GitHub](https://github.com/dcchambers/blog/commits/main/content/now.md) if you're interested." \
  '' \
  '(This is a [now page](https://nownownow.com/about). If you have your own site, you should make one too!)' \
  '' \
  '[Explore the omg.lol now garden.](https://now.garden/)' \
  '' \
  '[Back to my omg.lol page!](https://dakota.omg.lol)')

content=$(printf '%s\n\n%s\n\n%s' "$header" "$body" "$footer")
payload=$(jq -n --arg content "$content" '{content: $content}')

response_file=$(mktemp)
trap 'rm -f "$response_file"' EXIT

if ! http_code=$(curl -sS -o "$response_file" -w '%{http_code}' \
  -X POST "$api_url" \
  -H "Authorization: Bearer ${OMG_KEY}" \
  -H 'Content-Type: application/json' \
  --data-binary "$payload"); then
  echo "Error syncing now page: request failed." >&2
  exit 1
fi

if ! jq -e . "$response_file" >/dev/null 2>&1; then
  echo "Error syncing now page (HTTP ${http_code}): Invalid JSON response." >&2
  exit 1
fi

request_success=$(jq -r '.request.success // false' "$response_file")
if [ "$request_success" != "true" ] || [ "$http_code" -lt 200 ] || [ "$http_code" -ge 300 ]; then
  message=$(jq -r '.response.message // empty' "$response_file")
  [ -n "$message" ] || message="Unknown error"
  echo "Error syncing now page (HTTP ${http_code}): ${message}" >&2
  exit 1
fi

jq -r '.response.message // empty' "$response_file"
