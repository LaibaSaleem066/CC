#!/usr/bin/env bash
# Backend Health Monitoring Script for Assignment 02
LOG_FILE="/var/log/backend_health.log"
BACKENDS=("10.0.10.141:web-1" "10.0.10.214:web-2" "10.0.10.234:web-3")

log_msg() {
  echo "$(date -u '+%Y-%m-%d %H:%M:%S UTC') | $1" | tee -a "$LOG_FILE"
}

check_backends() {
  for entry in "${BACKENDS[@]}"; do
    IP="${entry%%:*}"
    NAME="${entry##*:}"
    STATUS=$(curl -s -o /dev/null -w "%{http_code}" --connect-timeout 3 --max-time 5 "http://${IP}/")
    if [[ "$STATUS" == "200" ]]; then
      log_msg "OK    | $NAME ($IP) HTTP $STATUS"
    else
      log_msg "ALERT | $NAME ($IP) UNHEALTHY (HTTP ${STATUS:-000}) - Action required"
    fi
  done
}

# Run continuously every 30 seconds (pass --once for a single check)
if [[ "$1" == "--once" ]]; then
  check_backends
else
  log_msg "INFO  | Starting backend health monitoring (interval: 30s)"
  while true; do
    check_backends
    sleep 30
  done
fi
