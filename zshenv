# Loaded on every zsh invocation (including non-login, non-interactive shells
# used by coding agents and scripts). Keep this minimal and fast.

if [ -d "$HOME/.local/share/mise/shims" ]; then
  case ":${PATH}:" in
    *:"$HOME/.local/share/mise/shims":*) ;;
    *) export PATH="$HOME/.local/share/mise/shims:$PATH" ;;
  esac
fi
