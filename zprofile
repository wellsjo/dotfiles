# Login-shell setup. Puts Homebrew on PATH (Apple Silicon or Intel) before
# zshrc runs, so `brew` and Homebrew-installed tools are always available.

if [ -x /opt/homebrew/bin/brew ]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
elif [ -x /usr/local/bin/brew ]; then
  eval "$(/usr/local/bin/brew shellenv)"
fi

if command -v mise >/dev/null 2>&1; then
  eval "$(mise activate zsh --shims)"
fi

[ -f ~/.localprofile.login ] && source ~/.localprofile.login
