#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/../config.sh"

mkdir -p "$(dirname "$LOG_FILE")"

send_alert() {
  local url=$1
  local code=$2
  local msg="ALERT: $url returned $code at $(date '+%Y-%m-%d %H:%M:%S')"

  case "$ALERT_METHOD" in
    email)
      echo "$msg" | mail -s "Site Down: $url" "$ALERT_EMAIL"
      ;;
    webhook)
      curl -s -X POST "$WEBHOOK_URL" \
        -H 'Content-type: application/json' \
        -d "{\"text\": \"$msg\"}" > /dev/null
      ;;
    both)
      echo "$msg" | mail -s "Site Down: $url" "$ALERT_EMAIL"
      curl -s -X POST "$WEBHOOK_URL" \
        -H 'Content-type: application/json' \
        -d "{\"text\": \"$msg\"}" > /dev/null
      ;;
  esac
}

check_site() {
  local url=$1
  local response

  response=$(curl -s -o /dev/null -w "%{http_code} %{time_total}" \
    --max-time 10 "$url" 2>/dev/null || echo "000 10.000")

  local code time
  read -r code time <<< "$response"

  local ts
  ts=$(date '+%Y-%m-%d %H:%M:%S')

  if [[ $code =~ ^2 ]]; then
    echo "$ts UP   $url  HTTP/$code  ${time}s" >> "$LOG_FILE"
  elif [[ $code == "000" ]]; then
    echo "$ts DOWN $url  TIMEOUT     ${time}s" >> "$LOG_FILE"
    send_alert "$url" "TIMEOUT"
  else
    echo "$ts DOWN $url  HTTP/$code  ${time}s" >> "$LOG_FILE"
    send_alert "$url" "$code"
  fi

  # Slow response alert
  if (( $(echo "$time > $MAX_RESPONSE_TIME" | bc -l) )); then
    send_alert "$url" "SLOW (${time}s)"
  fi
}

# Prune logs older than 30 days
find "$(dirname "$LOG_FILE")" -name "*.log" -mtime +30 -delete 2>/dev/null || true

for site in "${SITES[@]}"; do
  check_site "$site"
done
