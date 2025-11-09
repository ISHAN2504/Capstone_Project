#!/usr/bin/env bash
set -euo pipefail

# Load env if present
if [[ -f ".env" ]]; then
  # shellcheck disable=SC1091
  source ".env"
fi

SOURCE="${BACKUP_SOURCE:-$HOME/Documents}"
DEST="${BACKUP_DEST:-$HOME/backup}"
TS="$(date +'%Y-%m-%d_%H-%M-%S')"
DEST_TS="${DEST}/backup-${TS}"

mkdir -p "$DEST"

echo "[Backup] Source: $SOURCE"
echo "[Backup] Destination: $DEST_TS"
if [[ ! -d "$SOURCE" ]]; then
  echo "[Error] Source directory not found: $SOURCE" >&2
  exit 1
fi

if command -v rsync >/dev/null 2>&1; then
  echo "[Backup] Using rsync..."
  rsync -a --human-readable --info=progress2 "$SOURCE"/ "$DEST_TS"/
else
  echo "[Backup] rsync not found. Falling back to cp -a (no progress shown)."
  mkdir -p "$DEST_TS"
  cp -a "$SOURCE"/. "$DEST_TS"/
fi

echo "[Backup] Completed: $DEST_TS"
