#!/usr/bin/env bash
set -Eeuo pipefail
# shellcheck source=common.sh
. "$(dirname -- "${BASH_SOURCE[0]}")/common.sh"
require_ubuntu

say 'Ubuntu and hardware'
printf 'OS: %s %s\n' "$PRETTY_NAME" "${VERSION_ID:-}"
printf 'Architecture: %s\n' "$(dpkg --print-architecture)"
printf 'Shell: %s\n' "${SHELL:-unknown}"
printf 'User: %s\n' "$USER"

say 'Available package managers and tools'
for tool in sudo apt-get snap flatpak git curl zsh node npm docker gh uv code cursor; do
  if command -v "$tool" >/dev/null 2>&1; then
    printf '%-12s %s\n' "$tool" "$(command -v "$tool")"
  else
    printf '%-12s missing\n' "$tool"
  fi
done

say 'Connectivity and privileges'
if curl -IsS --connect-timeout 4 --max-time 8 https://github.com >/dev/null 2>&1; then
  printf 'GitHub: reachable\n'
else
  printf 'GitHub: not reachable now; network installs may fail\n'
fi
if sudo -n true 2>/dev/null; then
  printf 'sudo: available without a password prompt\n'
else
  printf 'sudo: may ask for your password during selected installs\n'
fi
printf '\nNo changes were made.\n'
