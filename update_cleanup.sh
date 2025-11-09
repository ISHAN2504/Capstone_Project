#!/usr/bin/env bash
set -euo pipefail

detect_pkg_mgr() {
  if command -v apt >/dev/null 2>&1; then echo "apt"
  elif command -v dnf >/dev/null 2>&1; then echo "dnf"
  elif command -v yum >/dev/null 2>&1; then echo "yum"
  elif command -v pacman >/dev/null 2>&1; then echo "pacman"
  else echo "unknown"; fi
}

confirm() {
  read -rp "This will update system packages and remove unused ones. Continue? (y/N): " ans
  [[ "${ans:-N}" =~ ^[Yy]$ ]]
}

pkg_mgr=$(detect_pkg_mgr)
echo "[Update] Detected package manager: $pkg_mgr"

if ! confirm; then
  echo "[Update] Aborted by user."
  exit 0
fi

case "$pkg_mgr" in
  apt)
    sudo apt update
    sudo apt upgrade -y
    sudo apt autoremove -y
    sudo apt autoclean -y
    ;;
  dnf)
    sudo dnf upgrade --refresh -y
    sudo dnf autoremove -y || true
    ;;
  yum)
    sudo yum update -y
    ;;
  pacman)
    sudo pacman -Syu --noconfirm
    # pacman doesn't have direct autoremove; use paccache if available
    command -v paccache >/dev/null 2>&1 && sudo paccache -r || true
    ;;
  *)
    echo "[Error] Unsupported or unknown package manager."
    echo "Please update your system manually."
    exit 1
    ;;
esac

echo "[Update] Completed."
