#!/usr/bin/env bash
set -Eeuo pipefail
# shellcheck source=common.sh
. "$(dirname -- "${BASH_SOURCE[0]}")/common.sh"
require_ubuntu
require_interactive

say 'Base development tools'
apt_install ca-certificates curl wget git zsh build-essential python3 python3-dev python3-venv python3-pip default-jdk ripgrep rsync unzip vim htop ffmpeg adb

say 'GitHub CLI'
if command -v gh >/dev/null 2>&1; then
  printf 'Already installed: gh\n'
elif ask 'Add the official GitHub CLI APT repository and install gh?'; then
  sudo install -m 0755 -d /etc/apt/keyrings /etc/apt/sources.list.d
  key_tmp=$(mktemp)
  trap 'rm -f "$key_tmp"' EXIT
  curl -fsSL https://cli.github.com/packages/githubcli-archive-keyring.gpg -o "$key_tmp"
  sudo install -m 0644 "$key_tmp" /etc/apt/keyrings/githubcli-archive-keyring.gpg
  printf 'deb [arch=%s signed-by=/etc/apt/keyrings/githubcli-archive-keyring.gpg] https://cli.github.com/packages stable main\n' "$(dpkg --print-architecture)" | sudo tee /etc/apt/sources.list.d/github-cli.list >/dev/null
  sudo apt-get update
  sudo apt-get install -y gh
fi

say 'Docker Engine and Compose'
if command -v docker >/dev/null 2>&1; then
  printf 'Docker command already present; leaving its installation unchanged.\n'
elif ask 'Add the official Docker APT repository and install Docker Engine, Buildx, and Compose?'; then
  sudo install -m 0755 -d /etc/apt/keyrings /etc/apt/sources.list.d
  key_tmp=$(mktemp)
  trap 'rm -f "$key_tmp"' EXIT
  curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o "$key_tmp"
  sudo install -m 0644 "$key_tmp" /etc/apt/keyrings/docker.asc
  printf 'Types: deb\nURIs: https://download.docker.com/linux/ubuntu\nSuites: %s\nComponents: stable\nArchitectures: %s\nSigned-By: /etc/apt/keyrings/docker.asc\n' "${UBUNTU_CODENAME:-$VERSION_CODENAME}" "$(dpkg --print-architecture)" | sudo tee /etc/apt/sources.list.d/docker.sources >/dev/null
  sudo apt-get update
  sudo apt-get install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
fi
if command -v docker >/dev/null 2>&1 && ! id -nG | tr ' ' '\n' | grep -qx docker; then
  if ask 'Add your user to the docker group? (Takes effect after signing out; grants root-equivalent access.)'; then
    sudo usermod -aG docker "$USER"
  fi
fi

say 'uv Python tool'
if command -v uv >/dev/null 2>&1; then
  printf 'Already installed: uv\n'
elif ask 'Download and run the official Astral uv installer?'; then
  installer=$(mktemp)
  trap 'rm -f "$installer"' EXIT
  curl -fsSL https://astral.sh/uv/install.sh -o "$installer"
  sh "$installer"
fi
