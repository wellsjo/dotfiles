# What the configs in this repo depend on. `./setup` runs `brew bundle` on it.
# Keep this to dependencies, not a list of every app; optional GUI apps go in
# Brewfile.apps (see AGENTS.md).

brew "git"
brew "git-lfs"
brew "vim"         # newer than the macOS system vim
brew "tmux"
brew "ripgrep"     # `ag` alias
brew "fzf"
brew "coreutils"   # `gls` for the `l` / `la` aliases
brew "icdiff"      # `gd` alias
brew "pure"        # zsh prompt
brew "gitleaks"    # pre-commit secret scan for this repo

# Tools coding agents rely on
brew "gh"          # PRs, issues and CI from the command line; needs `gh auth login` once
brew "jq"          # read and edit JSON
brew "fd"          # fast file search
brew "shellcheck"  # lint the shell scripts in this repo
brew "mise"        # per-project language toolchains (node, python, go, ...)
brew "uv"          # fast Python version and virtual environment manager

cask "rectangle"                  # window snapping
cask "font-monaspice-nerd-font"   # MonaspaceNe Nerd Font Mono
