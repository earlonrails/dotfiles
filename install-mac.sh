#!/bin/bash
# Sourced by install.sh, which defines link().

# Homebrew
if ! [ -x /opt/homebrew/bin/brew ]; then
  xcode-select --install
  bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi
eval "$(/opt/homebrew/bin/brew shellenv)"

# Install everything in the Brewfile. No --cleanup: that would uninstall
# anything installed outside the Brewfile.
brew update
brew bundle --file="$DOTFILES/Brewfile"

link ghostty    "$HOME/.config/ghostty"
link ai/.claude "$HOME/.claude"

# Set macOS preferences (prompts for sudo and restarts apps; run by hand)
# source "$DOTFILES/.macos"
