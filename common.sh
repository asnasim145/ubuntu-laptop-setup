#!/usr/bin/env bash
# Shared helpers for the optional Ubuntu setup scripts. Run the numbered scripts.
set -Eeuo pipefail

kit_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)

require_ubuntu() {
  if [[ ! -r /etc/os-release ]]; then
    printf 'Cannot identify this operating system.\n' >&2
    exit 1
  fi
  # shellcheck disable=SC1091
  . /etc/os-release
  if [[ ${ID:-} != ubuntu ]]; then
    printf 'This kit targets Ubuntu; detected %s. No changes made.\n' "${ID:-unknown}" >&2
    exit 1
  fi
  if [[ $EUID -eq 0 ]]; then
    printf 'Run as your normal user, not root. The scripts use sudo when needed.\n' >&2
    exit 1
  fi
}

require_interactive() {
  if [[ ! -t 0 ]]; then
    printf 'Interactive terminal required. No changes made.\n' >&2
    exit 1
  fi
}

ask() {
  local answer
  while true; do
    read -r -p "$1 [y/N] " answer || return 1
    case ${answer,,} in
      y|yes) return 0 ;;
      n|no|'') return 1 ;;
      *) printf 'Please answer y or n.\n' ;;
    esac
  done
}

say() { printf '\n%s\n' "$*"; }

apt_install() {
  local missing=() pkg
  for pkg in "$@"; do
    if ! dpkg-query -W -f='${Status}' "$pkg" 2>/dev/null | grep -q 'install ok installed'; then
      missing+=("$pkg")
    fi
  done
  if ((${#missing[@]} == 0)); then
    printf 'Already installed: %s\n' "$*"
    return 0
  fi
  printf 'APT will install: %s\n' "${missing[*]}"
  if ask 'Install these packages?'; then
    sudo apt-get update
    sudo apt-get install -y "${missing[@]}"
  fi
}

snap_install() {
  local name=$1 mode=${2:-}
  if ! command -v snap >/dev/null 2>&1; then
    printf 'Snap is unavailable; skipping %s.\n' "$name"
    return 0
  fi
  if snap list "$name" >/dev/null 2>&1; then
    printf 'Already installed: %s\n' "$name"
  elif ask "Install $name from Snap${mode:+ ($mode)}?"; then
    if [[ $mode == classic ]]; then sudo snap install "$name" --classic
    else sudo snap install "$name"; fi
  fi
}

flatpak_install() {
  local id=$1
  if ! command -v flatpak >/dev/null 2>&1; then
    printf 'Flatpak is unavailable; skipping %s.\n' "$id"
    return 0
  fi
  if flatpak info "$id" >/dev/null 2>&1; then
    printf 'Already installed: %s\n' "$id"
    return 0
  fi
  if ask "Install $id from Flathub?"; then
    if ! flatpak remote-info flathub "$id" >/dev/null 2>&1; then
      printf 'Flathub is unavailable or this app ID is missing. Skipping %s.\n' "$id"
      return 0
    fi
    flatpak install --user -y flathub "$id"
  fi
}
