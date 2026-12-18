#!/usr/bin/env bash

set -euo pipefail

URL="${1:-http://127.0.0.1:18080}"
EXPECTED="Welcome to our CI/CD Pipeline"

echo "Waiting for application to become ready..."

for attempt in {1..12}; do

    echo "Connection attempt $attempt"

    if body=$(curl -fsS --max-time 5 "$URL"); then

        if grep -Fq "$EXPECTED" <<< "$body"; then
            echo "PASS: Application is working correctly"
            exit 0
        else
            echo "FAIL: Expected website content not found"
            exit 1
        fi

    fi

    sleep 2

done

echo "FAIL: Application did not become ready"
exit 1