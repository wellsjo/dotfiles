# WSL

`./setup` detects WSL and installs the same shell, git, vim and tmux config
as on macOS. It clones oh-my-zsh and pure itself, but it doesn't install
system packages, so do that first.

1. Install dependencies

   ```bash
   sudo apt update
   sudo apt install zsh vim tmux git curl ripgrep fzf icdiff
   ```

2. Clone and run setup

   ```bash
   git clone https://github.com/wellsjo/dotfiles.git ~/.dotfiles
   cd ~/.dotfiles
   ./setup
   ```

3. Make zsh your shell, then open a new terminal

   ```bash
   chsh -s "$(which zsh)"
   ```

4. Install vim plugins (`vim +PlugInstall +qall`) and tmux plugins (start tmux, press `prefix + I`).

5. Install a Nerd Font in Windows Terminal. `MonaspaceNe Nerd Font Mono` is the expected default.

Run `bin/doctor` to check the result. Machine-specific settings go in
`~/.localprofile` and `~/.gitconfig.local`, as on macOS.
