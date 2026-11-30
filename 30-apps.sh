#!/usr/bin/env bash
set -Eeuo pipefail
# shellcheck source=common.sh
. "$(dirname -- "${BASH_SOURCE[0]}")/common.sh"
require_ubuntu
require_interactive

say 'GNOME desktop tools'
apt_install gnome-tweaks gnome-shell-extensions

say 'Snap apps seen on the old PC'
if ! command -v snap >/dev/null 2>&1; then
  apt_install snapd
fi
snap_install code classic
snap_install postman
snap_install brave
snap_install firefox
snap_install teams-for-linux

say 'Flatpak apps seen on the old PC'
if ! command -v flatpak >/dev/null 2>&1; then
  apt_install flatpak
fi
if command -v flatpak >/dev/null 2>&1 && ! flatpak remotes --columns=name | grep -qx flathub; then
  if ask 'Add Flathub as a user-level Flatpak remote?'; then
    flatpak remote-add --user --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo
  fi
fi
flatpak_install com.google.Chrome
flatpak_install app.zen_browser.zen

say 'Other apps from the old PC'
cat <<'LIST'
These need a vendor-specific installer or an in-app sign-in. Ask Codex to
check the current official source, review the command, and install only your picks:
  Editors: Cursor, WebStorm/JetBrains Toolbox, Zed, Antigravity
  AI: Claude Desktop/CLI, Codex CLI, Gemini CLI, LM Studio
  Data: MongoDB Compass, RedisInsight
  Other: Android React Native DevTools, Junie CLI
Do not paste tokens or passwords into this script or a Codex chat.
LIST
