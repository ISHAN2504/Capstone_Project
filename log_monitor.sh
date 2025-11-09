#!/usr/bin/env bash
set -euo pipefail

if [[ -f ".env" ]]; then
  # shellcheck disable=SC1091
  source ".env"
fi

LOG_FILE="${LOG_FILE:-/var/log/syslog}"
PATTERN="${1:-error}"

if [[ ! -f "$LOG_FILE" ]]; then
  echo "[LogMonitor] Log file not found: $LOG_FILE"
  echo "Try editing .env (LOG_FILE=/var/log/auth.log, for example)."
  exit 1
fi

echo "[LogMonitor] Watching: $LOG_FILE"
echo "[LogMonitor] Pattern : $PATTERN"
echo "Press Ctrl+C to stop."

# Use tail -F for robust following of rotated logs
# Print alerts when the pattern appears (case-insensitive)
tail -F "$LOG_FILE" |   awk -v pat="$PATTERN" '
    BEGIN { IGNORECASE=1 }
    index($0, pat) {
      ts = strftime("%Y-%m-%d %H:%M:%S")
      print "[ALERT] " ts " :: " $0
      fflush()
    }
  '
