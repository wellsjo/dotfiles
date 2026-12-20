# Global instructions for AI agents

Applies to every agent (Claude Code, Codex, Antigravity/Gemini) across all
projects on this machine. Edit `~/src/dotfiles/agents/AGENTS.md`; the agent
config files symlink here.

## How I like to work

- Keep replies short. Do the thing, then say what happened in a line or two.
- Use the command line, not a browser. For GitHub, use `gh`.
- Don't ask me to sign in to things in a browser pane.
- Check what is actually installed with `command -v <tool>` rather than assuming.
- Never offer, ask about, or turn on Auto-fix (the app's PR CI watcher).

## Local environment & dotfiles

- Machine setup lives in `~/src/dotfiles` (source of truth).
- Whenever we change local macOS/DevOps setup—installing CLI tools, GUI apps,
  language toolchains (`mise`), shell `PATH`/config, or macOS settings—read
  `~/src/dotfiles/AGENTS.md`, update the dotfiles repo first, apply from the
  repo, and verify with `~/src/dotfiles/bin/doctor`.
- For CLI/toolchain changes, verify they work in non-login shells (`zsh -c`),
  not just interactive terminals.

## Rules

- Ask before anything that needs `sudo`, installs a GUI app, or changes macOS
  settings.
- Never put names, emails, tokens, or keys in a repo. Machine-local values go
  in `~/.gitconfig.local`, `~/.localprofile`, and `~/.local.vim`.
- Commit or push only when asked.
