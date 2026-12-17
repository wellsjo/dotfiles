# Instructions for AI agents

This is a personal dotfiles repo for macOS (zsh, git, vim, tmux), with WSL
support. It's shared publicly so other people can try the setup. You may be
asked to do one of three things: **set up a machine**, **check a machine for
drift**, or **change the setup**. Each is described below.

## Rules that always apply

1. **No personal info in the repo.** Names, emails, hostnames, tokens, API
   keys, work-specific aliases and paths go in machine-local files in the home
   folder, never in tracked files:
   - `~/.gitconfig.local`: git identity and per-machine git settings (included by `gitconfig`)
   - `~/.localprofile`: shell aliases, exports, secrets (sourced last by `zshrc`)
   - `~/.local.vim`: vim settings such as tokens (sourced by `vimrc`)

   The pre-commit hook in `.githooks/` enforces this; don't bypass it.
2. **Never destroy existing config.** `./setup` backs files up before
   replacing them. If you change files by hand, do the same.
3. **The repo is the source of truth.** Desired state lives in files:
   `Brewfile` (packages), `macos/defaults.sh` (macOS settings), and the
   symlinks in `setup`. Change those files, then run the scripts. Don't fix a
   machine by hand in a way that isn't captured in the repo.
4. **Keep scripts idempotent.** Every step in `setup` must be safe to re-run.
5. **Verify with `bin/doctor`.** Run it after any change to the machine and
   report what's still failing.
6. **Ask before** installing GUI apps, changing macOS settings, changing the
   login shell, or anything that needs `sudo`.

## Layout

| Path | What it is |
| --- | --- |
| `setup` | Installs dependencies and links config. `./setup --help` for options |
| `bin/doctor` | Checks the machine against the repo |
| `Brewfile` | CLI tools and fonts the configs depend on. Keep it to dependencies |
| `Brewfile.apps` | Optional GUI apps (`./setup --apps`) |
| `macos/defaults.sh` | macOS settings (`./setup --macos`) |
| `zshenv`, `zshrc`, `zprofile` | Shell config, one set of files for macOS and WSL (see the `case` blocks) |
| `gitconfig`, `gitignore_global` | Git config, no identity |
| `vimrc`, `vim/` | Vim config. Plugins via vim-plug (`vim/autoload/plug.vim`) |
| `tmux/tmux.conf` | tmux config. Plugins via TPM |
| `ghostty/config` | Ghostty config, linked to `~/.config/ghostty/config` |
| `mise/config.toml` | Global mise toolchains (Node LTS, etc.), linked to `~/.config/mise/config.toml` |
| `agents/AGENTS.md` | Global AI agent instructions, linked to `~/.claude/CLAUDE.md`, `~/.codex/AGENTS.md`, and `~/.gemini/config/GEMINI.md` |
| `sol/config.json` | Sol launcher config (macOS), copied to `~/.config/sol/config.json` (Sol replaces symlinks on write) |
| `wsl/README.md` | Extra steps for WSL |

## Task: set up a machine

1. Find out who it's for.
   - **The repo owner**: run `./setup` (add `--macos` if they want the macOS
     settings, `--apps` for GUI apps).
   - **Someone trying it out**: ask whether they want everything or just
     part of it (vim, tmux and Ghostty is `./setup --minimal`). Before linking,
     look at their existing `~/.zshrc`, `~/.gitconfig` and `~/.vimrc` and tell
     them what will be replaced. Offer to move anything personal from those
     files (identity, aliases, PATH entries) into the machine-local files
     above, so they don't lose it.
2. `setup` prompts for a git name and email. If it's running without a
   terminal, ask the user and write them with
   `git config --file ~/.gitconfig.local user.name/user.email`.
3. Run `bin/doctor` and fix anything that fails.
4. Tell the user about the steps that can't be scripted: vim and tmux plugin
   installs, terminal font, SSH key for GitHub, signing in to apps, and
   granting app permissions in System Settings.

## Task: check for drift

The goal is for every machine to match the repo, and for useful changes made
on one machine to get back into the repo. Check each of these, report what
differs, and propose a change for each difference. Don't apply changes
without asking.

1. **Links and tools**: run `bin/doctor`.
2. **Packages**: compare `brew bundle dump --file=- --formula --cask --tap`
   with `Brewfile` and `Brewfile.apps`.
   - Missing locally: offer to run `brew bundle`.
   - Installed but not in the repo: ask whether each belongs in `Brewfile`
     (a config depends on it), `Brewfile.apps` (a GUI app they want
     everywhere), or nowhere (one-off). Create `Brewfile.apps` the first
     time it's needed. This is how the app list gets maintained, so the
     owner doesn't have to.
3. **macOS settings**: for each key in `macos/defaults.sh`, compare the value
   with `defaults read`. If the user mentions settings they changed by hand,
   find the key (`defaults read` before and after is the usual way) and offer
   to add it.
4. **Edited config**: since config is symlinked, edits made on the machine
   are already in the repo. Run `git status` and `git diff` in the repo,
   and check that the changes contain no personal info before suggesting a
   commit.
5. **Stray local config**: look for things that should be in the repo but
   ended up in `~/.localprofile`, and personal things that ended up in the
   repo.

## Task: change the setup

- New dependency of a config: add it to `Brewfile`, with a comment saying
  what uses it.
- New dotfile: add it to the repo, link it in `setup`, check it in
  `bin/doctor`, and list it in the layout table above.
- Platform-specific shell code: use the `case "$(uname -s)"` blocks in
  `zshrc`. Don't create a second zshrc.
- Keep the README short and user-facing. Agent procedures belong here.
- Test with `bash -n setup bin/doctor macos/defaults.sh` and by running
  `bin/doctor`. CI (`.github/workflows/macos.yml`) runs the full setup on a
  clean macOS machine.
