#!/usr/bin/env bash
set -Eeuo pipefail
# shellcheck source=common.sh
. "$(dirname -- "${BASH_SOURCE[0]}")/common.sh"
require_ubuntu
require_interactive

say 'NVM and latest stable Node.js'
if [[ -s $HOME/.nvm/nvm.sh ]]; then
  printf 'NVM already installed.\n'
elif ask 'Install NVM from its latest GitHub release?'; then
  command -v git >/dev/null || { printf 'Install Git with 10-base.sh first.\n'; exit 1; }
  tag=$(git ls-remote --tags --refs https://github.com/nvm-sh/nvm.git 'v*' | awk -F/ '{print $3}' | grep -E '^v[0-9]+\.[0-9]+\.[0-9]+$' | sort -V | tail -n 1)
  [[ $tag =~ ^v[0-9]+\.[0-9]+\.[0-9]+$ ]] || { printf 'Could not identify a stable NVM release.\n'; exit 1; }
  printf 'NVM release: %s\n' "$tag"
  installer=$(mktemp)
  trap 'rm -f "$installer"' EXIT
  curl -fsSL "https://raw.githubusercontent.com/nvm-sh/nvm/$tag/install.sh" -o "$installer"
  NVM_DIR="$HOME/.nvm" PROFILE=/dev/null bash "$installer"
fi
if [[ -s $HOME/.nvm/nvm.sh ]]; then
  if ! grep -Fq '# BEGIN laptop-setup NVM' "$HOME/.zshrc" 2>/dev/null; then
    say 'The following block will be appended to ~/.zshrc:'
    cat <<'BLOCK'
# BEGIN laptop-setup NVM
export NVM_DIR="$HOME/.nvm"
[[ -s "$NVM_DIR/nvm.sh" ]] && source "$NVM_DIR/nvm.sh"
# END laptop-setup NVM
BLOCK
    if ask 'Append this NVM block?'; then
      if [[ -f $HOME/.zshrc ]]; then cp -p "$HOME/.zshrc" "$HOME/.zshrc.bak.$(date +%Y%m%d%H%M%S)"; fi
      cat >> "$HOME/.zshrc" <<'BLOCK'

# BEGIN laptop-setup NVM
export NVM_DIR="$HOME/.nvm"
[[ -s "$NVM_DIR/nvm.sh" ]] && source "$NVM_DIR/nvm.sh"
# END laptop-setup NVM
BLOCK
    fi
  fi
  # shellcheck disable=SC1091
  . "$HOME/.nvm/nvm.sh"
  if ask 'Install the latest stable Node.js and make it the NVM default?'; then
    nvm install node
    nvm alias default node
    printf 'For projects with .nvmrc, ask Codex to verify compatibility before using this default.\n'
  fi
fi

say 'Zsh, Zimfw, and Powerlevel10k'
if ! command -v zsh >/dev/null 2>&1; then
  printf 'Zsh is missing. Install it with 10-base.sh first.\n'
  exit 1
fi
if [[ -e $HOME/.zimrc ]]; then
  printf 'Existing ~/.zimrc found; leaving it unchanged.\n'
elif ask 'Create a Zimfw module list matching the old PC?'; then
  cat > "$HOME/.zimrc" <<'ZIMRC'
zmodule zimfw/utility
zmodule zimfw/environment
zmodule zimfw/input
zmodule zimfw/termtitle
zmodule zimfw/git
zmodule zimfw/completion
zmodule zsh-users/zsh-autosuggestions
zmodule zsh-users/zsh-completions --fpath src
zmodule zsh-users/zsh-history-substring-search
zmodule zsh-users/zsh-syntax-highlighting
zmodule romkatv/powerlevel10k
ZIMRC
fi
if [[ ! -s $HOME/.zim/zimfw.zsh ]] && ask 'Download the latest Zimfw manager?'; then
  mkdir -p "$HOME/.zim"
  curl -fsSL https://github.com/zimfw/zimfw/releases/latest/download/zimfw.zsh -o "$HOME/.zim/zimfw.zsh"
fi
if [[ -s $HOME/.zim/zimfw.zsh && -e $HOME/.zimrc ]] && ! grep -Fq '# BEGIN laptop-setup Zimfw' "$HOME/.zshrc" 2>/dev/null; then
  say 'The following block will be appended to ~/.zshrc:'
  cat <<'BLOCK'
# BEGIN laptop-setup Zimfw
ZIM_HOME="${ZDOTDIR:-$HOME}/.zim"
if [[ ! "$ZIM_HOME/init.zsh" -nt "${ZDOTDIR:-$HOME}/.zimrc" ]]; then
  source "$ZIM_HOME/zimfw.zsh" init -q
fi
source "$ZIM_HOME/init.zsh"
# END laptop-setup Zimfw
BLOCK
  if ask 'Append this Zimfw block?'; then
    if [[ -f $HOME/.zshrc ]]; then cp -p "$HOME/.zshrc" "$HOME/.zshrc.bak.$(date +%Y%m%d%H%M%S)"; fi
    cat >> "$HOME/.zshrc" <<'BLOCK'

# BEGIN laptop-setup Zimfw
ZIM_HOME="${ZDOTDIR:-$HOME}/.zim"
if [[ ! "$ZIM_HOME/init.zsh" -nt "${ZDOTDIR:-$HOME}/.zimrc" ]]; then
  source "$ZIM_HOME/zimfw.zsh" init -q
fi
source "$ZIM_HOME/init.zsh"
# END laptop-setup Zimfw
BLOCK
  fi
fi
if [[ -s $HOME/.zim/zimfw.zsh && -e $HOME/.zimrc ]] && ask 'Install or refresh the selected Zimfw modules now?'; then
  ZIM_HOME="$HOME/.zim" zsh -c 'source "$ZIM_HOME/zimfw.zsh" init -q'
fi
if [[ $SHELL != "$(command -v zsh)" ]] && ask 'Make Zsh your login shell? (Takes effect after logging in again.)'; then
  chsh -s "$(command -v zsh)"
fi
printf '\nRun p10k configure in Zsh if you want to customize the prompt.\n'
