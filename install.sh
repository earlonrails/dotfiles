#!/bin/bash
# Usage: cd ~/.dotfiles && ./install.sh

set -u
DOTFILES="$HOME/.dotfiles"

# link <source in repo> <target>
# Replaces existing symlinks; moves a real file/dir aside to <target>.backup first.
link() {
  local src="$DOTFILES/$1" dest="$2"
  mkdir -p "$(dirname "$dest")"
  if [ -e "$dest" ] && [ ! -L "$dest" ]; then
    echo "backing up $dest -> $dest.backup"
    mv "$dest" "$dest.backup"
  fi
  ln -sfn "$src" "$dest"
  echo "linked $dest -> $src"
}

echo "Setting up your Computer..."

if [ "$(uname)" = "Darwin" ]; then
  source "$DOTFILES/install-mac.sh"
else
  source "$DOTFILES/install-linux.sh"
fi

# asdf version manager (the Homebrew build; the old git-clone install is obsolete)
command -v asdf >/dev/null || brew install asdf

link system/bash_profile   "$HOME/.bash_profile"
link git/gitconfig         "$HOME/.gitconfig"
link git/gitignore_global  "$HOME/.gitignore_global"
link git/git-hooks         "$HOME/.git-hooks"
link fish                  "$HOME/.config/fish"

if [ ! -f "$HOME/.gitconfig.local" ]; then
  echo "Create ~/.gitconfig.local with your [user] name and email."
fi

# bash-it (prompt theme)
[ -d "$HOME/.bash_it" ] || git clone --depth=1 https://github.com/Bash-it/bash-it.git "$HOME/.bash_it"
link bash_it/themes/powerline-plus "$HOME/.bash_it/themes/powerline-plus"

echo "Done. Open a new shell to pick up the changes."
