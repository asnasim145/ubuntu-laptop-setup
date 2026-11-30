#!/usr/bin/env bash
set -Eeuo pipefail
# shellcheck source=common.sh
. "$(dirname -- "${BASH_SOURCE[0]}")/common.sh"
require_ubuntu
require_interactive

install_extension() {
  local editor=$1 ext=$2
  if ! command -v "$editor" >/dev/null 2>&1; then
    printf '%s is unavailable; skipping %s.\n' "$editor" "$ext"
    return 0
  fi
  if "$editor" --list-extensions 2>/dev/null | grep -iqx "$ext"; then
    printf 'Already installed in %s: %s\n' "$editor" "$ext"
  elif ask "Install $ext in $editor?"; then
    "$editor" --install-extension "$ext"
  fi
}

say 'VS Code extensions'
for ext in openai.chatgpt atlassian.atlascode redhat.vscode-yaml vscodevim.vim vshulcz.deja-status; do
  install_extension code "$ext"
done

say 'Cursor extensions'
for ext in anthropic.claude-code anysphere.remote-containers anysphere.remote-ssh vscodevim.vim vshulcz.deja-status; do
  install_extension cursor "$ext"
done

say 'Settings to review with Codex'
cat <<'SETTINGS'
Cursor on the old PC had Vim keybindings, system clipboard integration,
auto-save, minimap and line-number preferences, and custom sidebar placement.
VS Code had a chat session orientation preference. WebStorm had IdeaVim,
GitToolBox, GitHub Copilot, and other plugins. GNOME used a dark theme and
Dash to Panel, Clipboard Indicator, Magic Lamp, User Themes, Tiling Assistant,
Blur My Shell, and Search Light extensions.

Ask Codex to inspect your new PC, show an exact settings diff, and ask which
of these you still want. This script does not overwrite editor or GNOME settings.
SETTINGS
