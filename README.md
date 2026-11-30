# New Ubuntu laptop setup kit

This kit reflects a read-only inventory of the old Ubuntu 24.04 PC on
2026-11-30. It is a menu, not a command to reproduce every installed package.
The scripts are independent, interactive, and intended to run **on the new PC**
as your normal user. They do not transfer projects, settings files, credentials,
or private data from the old PC.

## First steps on the new PC

1. Copy this `setup/new-laptop` folder to the new PC by your preferred method.
   A fresh clone of the old PC's repository may not contain this uncommitted kit.
2. Read [CODEX-PROMPT.md](CODEX-PROMPT.md) and give its prompt to Codex on the
   new PC. Let Codex inspect the new environment and ask which groups you want.
3. Run `bash 00-preflight.sh` to see what is already present. The other scripts
   require an interactive terminal and ask before each change group.
4. Run only the selected scripts: `bash 10-base.sh`, `bash 20-shell-node.sh`,
   `bash 30-apps.sh`, `bash 40-extensions.sh`, then `bash 90-verify.sh`.

Running the scripts with `bash` avoids a need to change executable permissions.
The `10-base` script needs sudo for system packages. A newly added Docker group
membership and a changed login shell take effect after signing out and back in.

## What each script covers

| Script | Purpose |
| --- | --- |
| `00-preflight.sh` | Read-only OS, tool, network, and privilege report |
| `10-base.sh` | Ubuntu packages, official GitHub CLI and Docker repositories, uv |
| `20-shell-node.sh` | NVM, latest stable Node, Zimfw modules, optional Zsh login shell |
| `30-apps.sh` | Snap and Flatpak apps; list of vendor apps for Codex review |
| `40-extensions.sh` | VS Code and Cursor extensions; settings review checklist |
| `90-verify.sh` | Read-only version, Docker, and extension report |

Each choice defaults to **No**. The scripts skip existing installations and
can be rerun. They do not perform system-wide upgrades, delete existing
configuration, or ask for passwords and API tokens. Zsh setup backs up an
existing `~/.zshrc` before appending its marked block. The kit does not
automatically overwrite editor or GNOME settings; Codex should show an exact
diff and ask you first.

Latest stable Node is the default requested for the new PC. The old
`valt-nest-monorepo` has `.nvmrc` set to Node 22, so Codex should verify that
project separately if you later use it on the new PC.

## Install references

The scripts use the official instructions for [NVM](https://github.com/nvm-sh/nvm),
[Docker Engine on Ubuntu](https://docs.docker.com/engine/install/ubuntu/),
[GitHub CLI](https://github.com/cli/cli/blob/trunk/docs/install_linux.md),
[uv](https://docs.astral.sh/uv/getting-started/installation/), and
[Zimfw](https://github.com/zimfw/zimfw). Codex should recheck these sources
on the new PC before running the scripts because release and package details
can change.
