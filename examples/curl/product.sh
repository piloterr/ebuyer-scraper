#!/usr/bin/env bash
# Ebuyer Product API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./product.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/ebuyer/product" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.ebuyer.com/steelseries-rival-3-gen-2-gaming-mouse-727344
