#!/usr/bin/env bash
# Copy to config.sh and fill in your values

SITES=(
  "https://example.com"
  "https://api.example.com/health"
  "https://app.example.com"
)

LOG_FILE="/var/log/site-monitor/uptime.log"
MAX_RESPONSE_TIME=3  # seconds — alerts if exceeded

# Alert method: "email", "webhook", or "both"
ALERT_METHOD="webhook"

# Email settings (if ALERT_METHOD includes email)
ALERT_EMAIL="ops@example.com"
SMTP_SERVER="smtp.example.com"

# Slack-compatible webhook URL
WEBHOOK_URL="https://hooks.slack.com/services/YOUR/WEBHOOK/URL"
