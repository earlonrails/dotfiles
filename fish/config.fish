# config.fish — kept in step with system/bash_profile

# Paths
# Homebrew (sets PATH, MANPATH, INFOPATH, HOMEBREW_PREFIX)
if test -x /opt/homebrew/bin/brew
  /opt/homebrew/bin/brew shellenv fish | source
else if test -x /home/linuxbrew/.linuxbrew/bin/brew
  /home/linuxbrew/.linuxbrew/bin/brew shellenv fish | source
end

set -q ASDF_DATA_DIR; or set -gx ASDF_DATA_DIR $HOME/.asdf
if test (uname) = Darwin
  set -gx PNPM_HOME $HOME/Library/pnpm
else
  set -q XDG_DATA_HOME; and set -gx PNPM_HOME $XDG_DATA_HOME/pnpm; or set -gx PNPM_HOME $HOME/.local/share/pnpm
end

# Android SDK (Linux machine; skipped where it isn't installed)
if test -d $HOME/Android/sdk
  set -gx ANDROID_HOME $HOME/Android/sdk
  fish_add_path -gm $ANDROID_HOME/emulator $ANDROID_HOME/platform-tools $ANDROID_HOME/tools $ANDROID_HOME/tools/bin $ANDROID_HOME/cmdline-tools/latest/bin
end

# fish_add_path keeps the given order and skips missing dirs; -m moves already-present
# dirs to the front (nested login shells get reordered by macOS path_helper)
fish_add_path -gm $HOME/.local/bin $HOME/bin $PNPM_HOME/bin $ASDF_DATA_DIR/shims $HOME/.cargo/bin

# Go: sets GOROOT/GOPATH/GOBIN for the asdf-selected version (on each prompt)
test -f $ASDF_DATA_DIR/plugins/golang/set-env.fish; and source $ASDF_DATA_DIR/plugins/golang/set-env.fish

# Java: JAVA_HOME from asdf, if the java plugin is installed
test -f $ASDF_DATA_DIR/plugins/java/set-java-home.fish; and source $ASDF_DATA_DIR/plugins/java/set-java-home.fish

# Environment
set -gx EDITOR 'code --wait'

# Load private stuff - keys and such
test -f $HOME/.private_profile; and source $HOME/.private_profile

if not status is-interactive
  return
end

command -q zoxide; and zoxide init fish | source

# ls
abbr -a l ls
abbr -a ll ls -lAh
abbr -a la ls -a
abbr -a ls command ls -la

# tmux
abbr -a tnew tmux new -s
abbr -a tlist tmux ls
abbr -a tat tmux attach -t

# git
abbr -a ga git add .
abbr -a gc git commit -m
abbr -a gco git checkout
abbr -a gp git push
abbr -a gs git status -sb
abbr -a got git
abbr -a gut git
abbr -a glog git log --oneline --decorate
abbr -a lsg 'git tag -l [0-9]*'
abbr -a commits git shortlog -s -n

# docker
abbr -a doc docker
abbr -a dc docker compose
abbr -a deef 'docker compose stop && docker compose rm -svf && docker compose up --build'
abbr -a drmi 'docker rmi -f (docker images -f "dangling=true" -q)'
abbr -a dvol 'docker volume rm (docker volume ls -qf dangling=true)'
abbr -a dclean 'docker rmi -f (docker images -f "dangling=true" -q); docker volume rm (docker volume ls -qf dangling=true)'
abbr -a dprune docker system prune -a
abbr -a dcon 'docker container prune --filter "until=12h"'

# misc
abbr -a mem sudo htop --sort-key PERCENT_MEM
abbr -a bup source ~/.config/fish/config.fish
abbr -a bedit code ~/.config/fish/config.fish
abbr -a ttop top -U $USER
abbr -a hosts sudo code /etc/hosts
abbr -a agy antigravity
abbr -a tf terraform
abbr -a pingoo ping -c 3 www.google.com
abbr -a litellm claude --settings ~/.claude/litellm.json

if test (uname) != Darwin
  abbr -a pbcopy xclip -selection clipboard
  abbr -a pbpaste xclip -selection clipboard -o
end

# Functions live in fish/functions/ (one per file, loaded on first use).
# Run `functions -n` to list them, or `funced name` to edit one.
