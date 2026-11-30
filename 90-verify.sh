#!/usr/bin/env bash
set -Eeuo pipefail
# shellcheck source=common.sh
. "$(dirname -- "${BASH_SOURCE[0]}")/common.sh"
require_ubuntu

say 'Installed tool versions'
for tool in git zsh node npm python3 uv java docker gh code cursor; do
  if command -v "$tool" >/dev/null 2>&1; then
    version=$("$tool" --version 2>&1 | head -n 1 || true)
    printf '%-10s %s\n' "$tool" "$version"
  else
    printf '%-10s missing\n' "$tool"
  fi
done
if [[ -s $HOME/.nvm/nvm.sh ]]; then printf 'NVM: installed\n'; else printf 'NVM: missing\n'; fi
if [[ -s $HOME/.zim/zimfw.zsh ]]; then printf 'Zimfw: installed\n'; else printf 'Zimfw: missing\n'; fi

say 'Docker access'
if command -v docker >/dev/null 2>&1; then
  if docker info >/dev/null 2>&1; then printf 'Docker daemon: accessible\n'
  else printf 'Docker daemon: unavailable; a sign-out may be needed after joining the docker group\n'; fi
fi

say 'Editor extension counts'
for editor in code cursor; do
  if command -v "$editor" >/dev/null 2>&1; then
    count=$("$editor" --list-extensions 2>/dev/null | wc -l || true)
    printf '%s: %s extensions reported\n' "$editor" "$count"
  fi
done

printf '\nProject compatibility: valt-nest-monorepo specifies Node 22 in .nvmrc.\n'
printf 'If you use the latest Node globally, ask Codex to test this repo before changing its Node requirement.\n'
printf 'This report does not inspect sign-in status, secrets, or project files.\n'
