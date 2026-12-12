# dotfiles

My macOS setup: zsh with oh-my-zsh and the [pure](https://github.com/sindresorhus/pure)
prompt, git, vim, tmux and Ghostty. Also works on WSL. Ghostty advertises
`xterm-256color` and keeps a block cursor, so paste and cursor movement
still work when `xterm-ghostty` terminfo is missing.

## Install

```bash
git clone https://github.com/wellsjo/dotfiles.git ~/.dotfiles
cd ~/.dotfiles
./setup
```

On a fresh Mac this installs the Xcode Command Line Tools and Homebrew if
needed, installs the packages in the [`Brewfile`](Brewfile), installs
oh-my-zsh, links the config files into your home folder, and asks for your git
name and email. Existing files are backed up before they're replaced, and
it's safe to run again.

Options:

- `./setup --minimal`: only vim, tmux, Ghostty and the global gitignore. Your shell and git config stay as they are. A good way to try it out.
- `./setup --macos`: also apply the macOS settings in [`macos/defaults.sh`](macos/defaults.sh) (fast key repeat, Finder tweaks, screenshot folder).
- `./setup --apps`: also install GUI apps from `Brewfile.apps`, if you've made one.
- `./setup --force`: replace existing files without asking.

Then run `bin/doctor` any time to check that the machine matches the repo.

## Using an AI agent

The repo includes [`AGENTS.md`](AGENTS.md), which tells coding agents
(Claude Code, Codex, Cursor and others) how to set up a machine, check it for
drift and keep the repo up to date. From the repo folder, try:

- "Set up this machine with these dotfiles."
- "I just want the vim and tmux config. Set that up without touching my shell."
- "Check this machine for drift."

## Your personal settings

Nothing personal is stored in the repo. Put machine-specific settings in
these files in your home folder; setup creates them and they're never
committed:

| File | For |
| --- | --- |
| `~/.gitconfig.local` | Git name, email, signing key, work overrides |
| `~/.localprofile` | Shell aliases, exports, secrets |
| `~/.local.vim` | Vim settings, such as API tokens for plugins |

## After installing

- Install vim plugins: `vim +PlugInstall +qall`
- Install tmux plugins: start tmux and press `prefix + I`
- Open Rectangle once and allow it under Accessibility in System Settings
- Set your terminal font to **MonaspaceNe Nerd Font Mono**
- If this machine has no SSH key for GitHub:
  ```bash
  ssh-keygen -t ed25519
  pbcopy < ~/.ssh/id_ed25519.pub   # then add it at github.com/settings/keys
  ```
  and add this to `~/.ssh/config` so macOS remembers the passphrase:
  ```
  Host *
    AddKeysToAgent yes
    UseKeychain yes
  ```

## WSL

See [`wsl/README.md`](wsl/README.md).
