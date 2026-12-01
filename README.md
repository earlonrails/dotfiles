# Earl's Dotfiles

## Install

```
git clone git@github.com:earlonrails/dotfiles.git $HOME/.dotfiles
cd $HOME/.dotfiles
./install.sh
```

`install.sh` runs `install-mac.sh` or `install-linux.sh`, then symlinks the configs
into `$HOME`. Any real file it would replace is moved aside to `<name>.backup`.

After installing, create `~/.gitconfig.local` with your git identity:

```
[user]
  name = Your Name
  email = you@example.com
```

## Layout

| Path | Linked to |
|---|---|
| `system/bash_profile` | `~/.bash_profile` (main shell) |
| `fish/` | `~/.config/fish` (`config.fish` + one function per file in `functions/`) |
| `git/gitconfig` | `~/.gitconfig` (includes `~/.gitconfig.local`) |
| `git/gitignore_global`, `git/git-hooks` | `~/.gitignore_global`, `~/.git-hooks` |
| `bash_it/themes/powerline-plus` | `~/.bash_it/themes/powerline-plus` (bash prompt) |
| `ghostty/` | `~/.config/ghostty` (macOS) |
| `ai/.claude` | `~/.claude` (macOS) |
| `Brewfile` / `Brewfile.linux` | Homebrew packages per OS |
| `Packages.config` | Chocolatey packages (Windows) |
| `.macos` | macOS defaults; run by hand |

Machine-only secrets and env vars go in `~/.private_profile`, which both shells source.
