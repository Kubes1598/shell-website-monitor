#!/usr/bin/env bash
# Generate daily uptime summary from log file
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/../config.sh"

TODAY=$(date '+%Y-%m-%d')

echo "=== Uptime Report: $TODAY ==="
echo ""

for site in "${SITES[@]}"; do
  total=$(grep "$site" "$LOG_FILE" | grep "$TODAY" | wc -l)
  up=$(grep "$site" "$LOG_FILE" | grep "$TODAY" | grep " UP " | wc -l)

  if [[ $total -gt 0 ]]; then
    pct=$(echo "scale=1; $up * 100 / $total" | bc)
    echo "$site: $pct% uptime ($up/$total checks)"
  else
    echo "$site: no data for today"
  fi
done
