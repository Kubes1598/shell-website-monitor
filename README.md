# Shell Script Website Monitor

Lightweight automated website monitoring using Bash — HTTP checks, uptime logging, failure alerts, and daily summary reports. Zero dependencies beyond `bash` and `curl`.

## Usage

```bash
# Copy config
cp config.example.sh config.sh
# Edit config.sh with your URLs and alert settings

# Run once
./scripts/monitor.sh

# Schedule with cron (every 5 minutes)
*/5 * * * * /path/to/scripts/monitor.sh
```

## Features

- HTTP status code classification (2xx up / 4xx-5xx app error / timeout infra failure)
- Response time measurement
- Structured log file with timestamps
- Email + Slack/webhook alerts on failure
- Daily summary report (uptime %)
- 30-day rolling log retention

## Results

| Metric | Value |
|--------|-------|
| Detection window | < 5 minutes |
| Dependencies | None (bash + curl) |
| Alert channels | Email + webhook |
| Log retention | 30 days rolling |
