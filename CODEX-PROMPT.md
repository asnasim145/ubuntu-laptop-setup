# Prompt for Codex on the new Ubuntu laptop

Copy the text below into a new Codex conversation on the new laptop. Put this
entire `setup/new-laptop` folder in Codex's working directory or tell Codex
where you copied it.

---

I am setting up a new Ubuntu laptop. I have an optional setup kit containing
`00-preflight.sh`, `10-base.sh`, `20-shell-node.sh`, `30-apps.sh`,
`40-extensions.sh`, `90-verify.sh`, and `common.sh`. Read these scripts and
their README before running or modifying them. You may adapt them for this
new PC, but show me the proposed changes before you apply them.

My old PC had Ubuntu 24.04, Zsh with Zimfw and Powerlevel10k, NVM with several
Node versions, npm, Docker, Python, uv, Java, Git, GitHub CLI, VS Code, Cursor,
WebStorm, Zed, Antigravity, Claude Desktop/CLI, Codex, Gemini CLI, LM Studio,
MongoDB Compass, RedisInsight, Postman, Android adb, GNOME Tweaks, Chrome,
Firefox, Brave, Zen Browser, and Teams for Linux. Its VS Code extensions were
ChatGPT/Codex, Atlascode, YAML, Vim, and Déjà Status. Cursor had Claude Code,
Remote Containers, Remote SSH, Vim, and Déjà Status. WebStorm had IdeaVim,
GitToolBox, GitHub Copilot, and other plugins. GNOME used a dark theme and
Dash to Panel, Clipboard Indicator, Magic Lamp, User Themes, Tiling Assistant,
Blur My Shell, and Search Light.

Treat this inventory as a menu, not an instruction to install it all. I want
the latest stable releases by default, subject to compatibility checks. The
old `valt-nest-monorepo` specifies Node 22; do not change that project's
`.nvmrc` merely to match my global Node version. I do not want a project-file
or private-data transfer workflow as part of this setup.

Please work in these stages:

1. **Inspect first.** Identify Ubuntu version and architecture, desktop
   environment, existing packages, package managers, tools, editors, shells,
   and extensions. Run the read-only `00-preflight.sh`. Check whether the kit's
   install commands still match current official sources and this PC's OS.
   Tell me what is already installed and any incompatibilities.
2. **Ask me what I want.** Interactively ask about each group: core development
   tools; shell and prompt; Node, Python, Java, and Docker; browsers and desktop
   apps; editors and AI tools; editor extensions; GNOME appearance and
   extensions. For each, let me say keep, install, skip, replace, or customize.
   Ask which old tools I no longer use and what new tools or settings I want.
   Bundle related questions, but do not assume I want every item on the old PC.
3. **Show a concrete proposal.** Summarize my choices, exact packages and
   sources, versions, settings changes, commands, and expected side effects.
   For any existing config file, show an exact diff before modifying it. Ask
   me to approve the selected group before running its script. If a command
   requires sudo or adds a repository, say so. Prefer official vendor sources
   when available; do not guess package IDs or run an unverified installer.
4. **Apply one selected group at a time.** Use the numbered scripts where they
   fit. Skip or adapt parts I declined. If a package is already installed,
   inspect its version before deciding whether an update is needed. Stop and
   explain a failed step; do not silently switch installation sources. Do not
   remove software or overwrite settings without my explicit choice.
5. **Handle accounts separately.** Tell me which accounts need sign-in, such
   as GitHub, Bitbucket, editors, AI tools, and browser sync. Never ask me to
   paste passwords, SSH private keys, access tokens, or API keys into chat.
   Guide me to sign in directly in the relevant application. Do not copy
   credential files or project `.env` files from the old PC.
6. **Verify and report.** Run `90-verify.sh`, check each selected tool or app,
   and report installed, already present, skipped, failed, and any action I
   must complete manually. Check Docker access after a fresh login if group
   membership changed. For any future project with `.nvmrc`, use and verify
   its specified Node version even if my global default is newer.

Begin with the environment inspection and then ask me the first meaningful
set of choices. Do not install anything before I choose what I want.
