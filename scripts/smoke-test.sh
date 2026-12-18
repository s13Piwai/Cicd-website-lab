#!/usr/bin/env bash

set -euo pipefail

URL="${1:-http://127.0.0.1:18080}"
EXPECTED="Welcome to our CI/CD Pipeline"

echo "Testing $URL"

body=$(curl --fail --silent --show-error \
  --retry 10 --retry-connrefused --retry-delay 1 \
  --retry-max-time 30 --max-time 5 "$URL")

if grep -Fq "$EXPECTED" <<< "$body"; then
    echo "PASS: expected website content found"
else
    echo "FAIL: expected website content missing" >&2
    exit 1
fi