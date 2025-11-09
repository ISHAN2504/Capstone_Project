#!/usr/bin/env bash
set -euo pipefail

# Load env if present
if [[ -f ".env" ]]; then
  # shellcheck disable=SC1091
  source ".env"
fi

banner() {
  echo "==============================================="
  echo "      System Maintenance Suite (Bash)          "
  echo "==============================================="
}

pause() {
  read -rp "Press Enter to continue..." _
}

check_tools() {
  local missing=()
  for tool in rsync awk date; do
    command -v "$tool" >/dev/null 2>&1 || missing+=("$tool")
  done
  if (( ${#missing[@]} )); then
    echo "Note: the following tools are optional/missing: ${missing[*]}"
    echo "The scripts will attempt fallbacks where possible."
  fi
}

menu() {
  clear || true
  banner
  echo "Config:"
  echo "  BACKUP_SOURCE=${BACKUP_SOURCE:-$HOME/Documents}"
  echo "  BACKUP_DEST=${BACKUP_DEST:-$HOME/backup}"
  echo "  LOG_FILE=${LOG_FILE:-/var/log/syslog}"
  echo
  echo "Choose an option:"
  echo "  1) Run Backup"
  echo "  2) System Update & Cleanup"
  echo "  3) Start Log Monitor"
  echo "  4) Show Help"
  echo "  5) Exit"
  echo
  read -rp "Enter choice [1-5]: " choice
  case "${choice}" in
    1) ./backup.sh; pause ;;
    2) ./update_cleanup.sh; pause ;;
    3) ./log_monitor.sh; pause ;;
    4) ./menu.sh --help; pause ;;
    5) exit 0 ;;
    *) echo "Invalid choice"; pause ;;
  esac
}

if [[ "${1:-}" == "--help" ]]; then
  cat <<'EOF'
Usage: ./menu.sh

Interactive menu for:
  1) Backup
  2) System update & cleanup
  3) Log monitoring

Edit .env to customize paths and log file.
EOF
  exit 0
fi

check_tools
while true; do
  menu
done
