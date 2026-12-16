#!/usr/bin/env bash
#
# macOS settings, applied with `./setup --macos`. Safe to re-run.
#
# Kept short on purpose: only settings that are hard to find or tedious to
# set by hand. To capture a setting you changed in System Settings, see the
# "Drift check" section of AGENTS.md.

set -euo pipefail

[[ "$(uname -s)" == Darwin ]] || { echo "Not macOS; skipping."; exit 0; }

# ---- Keyboard ----------------------------------------------------------------
# Fast key repeat (helps a lot in vim). Takes effect after logging out and in.
defaults write NSGlobalDomain KeyRepeat -int 2
defaults write NSGlobalDomain InitialKeyRepeat -int 15
# Hold a key to repeat it instead of showing the accent picker
defaults write NSGlobalDomain ApplePressAndHoldEnabled -bool false
# No smart quotes or dashes (they break code pasted into terminals)
defaults write NSGlobalDomain NSAutomaticQuoteSubstitutionEnabled -bool false
defaults write NSGlobalDomain NSAutomaticDashSubstitutionEnabled -bool false

# ---- Finder ------------------------------------------------------------------
defaults write NSGlobalDomain AppleShowAllExtensions -bool true
defaults write com.apple.finder ShowPathbar -bool true
defaults write com.apple.finder ShowStatusBar -bool true
# Search the current folder by default
defaults write com.apple.finder FXDefaultSearchScope -string "SCcf"
# Don't leave .DS_Store files on network and USB drives
defaults write com.apple.desktopservices DSDontWriteNetworkStores -bool true
defaults write com.apple.desktopservices DSDontWriteUSBStores -bool true

# ---- Screenshots -------------------------------------------------------------
mkdir -p "${HOME}/Pictures/Screenshots"
defaults write com.apple.screencapture location -string "${HOME}/Pictures/Screenshots"

# ---- Rectangle (window management) -------------------------------------------
defaults write com.knollsoft.Rectangle launchOnLogin -bool true
# Turn off macOS's own edge tiling so it doesn't fight Rectangle's snapping
# (what Rectangle's "Disable in macOS" button sets).
defaults write com.apple.WindowManager EnableTilingByEdgeDrag -bool false
defaults write com.apple.WindowManager EnableTopTilingByEdgeDrag -bool false
defaults write com.apple.WindowManager EnableTilingOptionAccelerator -bool false

# ---- Spotlight / Sol launcher ------------------------------------------------
# Free Cmd+Space (hotkey 64) for Sol instead of Spotlight.
defaults write com.apple.symbolichotkeys AppleSymbolicHotKeys -dict-add 64 \
  '<dict><key>enabled</key><false/><key>value</key><dict><key>parameters</key><array><integer>32</integer><integer>49</integer><integer>1048576</integer></array><key>type</key><string>standard</string></dict></dict>'

# ---- Apply -------------------------------------------------------------------
/System/Library/PrivateFrameworks/SystemAdministration.framework/Resources/activateSettings -u >/dev/null 2>&1 || true
killall Finder >/dev/null 2>&1 || true
killall SystemUIServer >/dev/null 2>&1 || true

echo "macOS settings applied. Keyboard changes take effect after you log out and back in."
