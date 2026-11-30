#!/bin/bash

# Check for Homebrew and install if we don't have it
if ! [ -x "$(command -v brew)" ]; then
  xcode-select --install
  bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  ln -s $HOME/.dotfiles/git/gitconfig.work $HOME/.gitconfig || echo ".gitconfig exists"
  sudo ln -s $HOME/.dotfiles/newsyslog.d/development.conf /etc/newsyslog.d/development.conf
fi

mkdir -p $HOME/.config/ghostty
ln -s $HOME/.dotfiles/ghostty $HOME/.config/ghostty || echo ".config/ghostty exists"
ln -s $HOME/.dotfiles/ai/.claude $HOME/.claude || echo ".claude exists"

brew update
brew bundle --cleanup

if [ "$(uname)" = "Darwin" ]; then
  ln -s $HOME/.dotfiles/iterm/profile $HOME/Library/Preferences/com.googlecode.iterm2.plist || echo "iterm profile exists"
fi

# Set macOS preferences
# We will run this last because this will reload the shell
# if [ "$(uname)" = "Darwin" ]; then
#   source .macos
# fi
