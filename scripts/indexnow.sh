#!/usr/bin/env bash
# Submit all URLs from sitemap.xml to IndexNow (Bing, Yandex, Seznam, Naver).
# Run this once after each deployment: bash scripts/indexnow.sh

KEY="8c4c9915ea3147afb5458d50360fe3d8"
HOST="xiaoli-lian.github.io"
KEY_LOCATION="https://${HOST}/${KEY}.txt"
SITEMAP="https://${HOST}/sitemap.xml"

# Fetch URLs from sitemap
URLS=$(curl -sS "$SITEMAP" | grep -oE '<loc>[^<]+</loc>' | sed 's|<loc>||;s|</loc>||')

# Build JSON array
URL_ARRAY=$(echo "$URLS" | python3 -c "
import sys, json
urls = [l.strip() for l in sys.stdin if l.strip()]
print(json.dumps(urls))
")

PAYLOAD=$(python3 -c "
import json, sys
print(json.dumps({
  'host': '${HOST}',
  'key': '${KEY}',
  'keyLocation': '${KEY_LOCATION}',
  'urlList': ${URL_ARRAY}
}, indent=2))
")

echo "Submitting to IndexNow:"
echo "$PAYLOAD"
echo

curl -sS -X POST "https://api.indexnow.org/indexnow" \
  -H "Content-Type: application/json; charset=utf-8" \
  -d "$PAYLOAD" \
  -w "\nHTTP status: %{http_code}\n"
