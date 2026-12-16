#!/usr/bin/env bash
# Worten Product API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./product.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/worten/product" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.worten.pt/produtos/protetor-solar-rosto-antimanchas-com-cor-solare-mrkean-5600954015041
