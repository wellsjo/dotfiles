# zmodload zsh/zprof   # uncomment (with `zprof` at the bottom) to profile startup

# One zshrc for macOS and Linux/WSL. Platform differences live in the case
# block below. Machine-specific settings and secrets go in ~/.localprofile.

ZSH_DISABLE_COMPFIX=true
export ZSH="$HOME/.oh-my-zsh"

# Display red dots whilst waiting for completion.
COMPLETION_WAITING_DOTS="true"

plugins=(
  git
  alias-finder
  colored-man-pages
  colorize
  command-not-found
  copybuffer
  docker
  encode64
  extract
  git-extras
  golang
  httpie
  jsontools
  npm
  pip
  tmux
)

case "$(uname -s)" in
  Darwin) plugins+=(brew macos) ;;
esac

if [ -f "$ZSH/oh-my-zsh.sh" ]; then
  source "$ZSH/oh-my-zsh.sh"
else
  echo "oh-my-zsh not found at $ZSH. Run ./setup in your dotfiles repo." >&2
fi

export LANG=en_US.UTF-8
export EDITOR='vim'

# ---- Platform-specific -------------------------------------------------------

case "$(uname -s)" in
  Darwin)
    if command -v gls >/dev/null 2>&1; then
      alias l="gls -lhG --group-directories-first --color=auto"
      alias la="gls -lhaG --group-directories-first --color=auto"
    else
      alias l="ls -lhG"
      alias la="ls -lhaG"
    fi
    pure_fpath="${HOMEBREW_PREFIX:-/opt/homebrew}/share/zsh/site-functions"
    fzf_dir="${HOMEBREW_PREFIX:-/opt/homebrew}/opt/fzf/shell"
    ;;
  *)
    alias l="ls -lh --color=auto"
    alias la="ls -lha --color=auto"
    pure_fpath="$HOME/.zsh/pure"
    fzf_dir="/usr/share/doc/fzf/examples"
    ;;
esac

# fzf key bindings (Ctrl-R history, Ctrl-T files) and completion
[ -f "$fzf_dir/key-bindings.zsh" ] && source "$fzf_dir/key-bindings.zsh"
[ -f "$fzf_dir/completion.zsh" ] && source "$fzf_dir/completion.zsh"

# ---- Aliases -----------------------------------------------------------------

alias t="tmux"
alias ag="rg"

alias gs="git status"
alias gb="git branch"
alias ga="git add -p"
alias gd="git icdiff"
alias gl="git --no-pager log --oneline -n 5"
alias gll="git --no-pager log --oneline -n 25"
alias gc="git commit -m"

# delete every local branch except master or main
git-delete-branches() {
  git branch --format="%(refname:short)" \
    | grep -Ev '^(master|main)$' \
    | xargs -r git branch -D
}

# Make it so that git autocomplete never makes remote calls for auto-complete
__git_heads_remote() {}

# ---- Language toolchains (mise) ----------------------------------------------

if command -v mise >/dev/null 2>&1; then
  eval "$(mise activate zsh)"
fi

# ---- Node (nvm, optional) ----------------------------------------------------

export NVM_DIR="${NVM_DIR:-$HOME/.nvm}"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"

# ---- Prompt: https://github.com/sindresorhus/pure ----------------------------

fpath+=("$pure_fpath")
autoload -U promptinit
promptinit

PURE_CMD_MAX_EXEC_TIME=10
zstyle :prompt:pure:path color white
zstyle :prompt:pure:git:branch color yellow
zstyle ':prompt:pure:prompt:*' color cyan
zstyle :prompt:pure:git:stash show yes

prompt pure 2>/dev/null || echo "pure prompt not found. Run ./setup in your dotfiles repo." >&2

unset pure_fpath fzf_dir

# ---- Machine-local overrides (never committed) -------------------------------
# Loaded last so it can override anything above.
[ -f ~/.localprofile ] && source ~/.localprofile

# ~/.local/bin on PATH (uv and other user-level installers put tools there)
if [ -f "$HOME/.local/bin/env" ]; then
  . "$HOME/.local/bin/env"
elif [ -d "$HOME/.local/bin" ]; then
  case ":${PATH}:" in
    *:"$HOME/.local/bin":*) ;;
    *) export PATH="$HOME/.local/bin:$PATH" ;;
  esac
fi
