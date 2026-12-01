# The following lines were added by Docker Desktop to add commands to your PATH.
export PATH="$PATH:/Users/kevinkrauss/.docker/bin"
# End of Docker Desktop section.

# config.fish

# Paths (later calls end up first in PATH, matching the old bash_profile order)
fish_add_path -g /usr/local/sbin /usr/local/bin /opt/homebrew/bin
test -d /home/linuxbrew; and fish_add_path -g /home/linuxbrew/.linuxbrew/bin /home/linuxbrew/.linuxbrew/sbin

set -q ASDF_DATA_DIR; or set -gx ASDF_DATA_DIR $HOME/.asdf
fish_add_path -g $ASDF_DATA_DIR/shims
test -f $ASDF_DATA_DIR/plugins/golang/set-env.fish; and source $ASDF_DATA_DIR/plugins/golang/set-env.fish

set -gx ANDROID_HOME $HOME/Android/sdk
fish_add_path -g $ANDROID_HOME/emulator $ANDROID_HOME/platform-tools $ANDROID_HOME/tools $ANDROID_HOME/tools/bin $ANDROID_HOME/cmdline-tools/latest/bin

fish_add_path -g $HOME/.local/bin $HOME/bin
fish_add_path -g $HOME/.cargo/bin
fish_add_path -ga $HOME/.docker/bin
set -q GOPATH; and fish_add_path -ga $GOPATH/bin

# Environment
set -gx EDITOR code
set -gx GATLING_HOME /usr/local/opt/gatling

if test -d $ASDF_DATA_DIR/installs/java
  set -l java_version (command ls -1 $ASDF_DATA_DIR/installs/java | head -n 1)
  test -n "$java_version"; and set -gx JAVA_HOME $ASDF_DATA_DIR/installs/java/$java_version
end

if command -q pbzip2
  set -gx BZIP_BIN pbzip2
else
  set -gx BZIP_BIN bzip2
end

# Load private stuff - keys and such
test -f $HOME/.private_profile; and source $HOME/.private_profile

if not status is-interactive
  return
end

command -q zoxide; and zoxide init fish | source

# Theme (bobthefish)
set -g theme_color_scheme plus
set -g theme_nerd_fonts yes
set -g theme_newline_cursor no
set -g theme_display_git yes
set -g theme_display_git_dirty yes
set -g theme_display_git_untracked yes
set -g theme_display_git_ahead_verbose yes
set -g theme_display_git_dirty_verbose yes
set -g theme_display_git_master_branch yes
set -g theme_git_worktree_support no
set -g theme_display_vagrant yes
set -g theme_display_docker_machine yes
set -g theme_display_k8s_context yes
set -g theme_display_hg yes
set -g theme_display_virtualenv yes
set -g theme_display_ruby yes
set -g theme_display_user yes
set -g theme_display_hostname ssh
set -g theme_display_vi no
set -g theme_avoid_ambiguous_glyphs yes
set -g theme_powerline_fonts no
set -g theme_show_exit_status yes
set -g fish_prompt_pwd_dir_length 0
set -g theme_project_dir_length 1
set -g color_fish ffffff 181818 --bold

# ls
abbr -a l ls
abbr -a ll ls -lAh
abbr -a la ls -a
abbr -a ls command ls -la

# tmux
abbr -a tmux 'TERM=screen-256color-bce tmux'
abbr -a tnew tmux new -s
abbr -a tlist tmux ls
abbr -a tat tmux attach -t

# git
abbr -a ga git add .
abbr -a gc git commit -m
abbr -a gco git checkout
abbr -a gp git push
abbr -a gull git pull origin master
abbr -a gup 'git checkout master && git pull origin master'
abbr -a gs git status -sb
abbr -a got git
abbr -a gut git
abbr -a glog git log --oneline --decorate
abbr -a lsg 'git tag -l [0-9]*'
abbr -a commits git shortlog -s -n

# docker
abbr -a doc docker
abbr -a dc docker-compose
abbr -a deef 'docker-compose stop && docker-compose rm -svf && docker-compose up --build'
abbr -a drmi 'docker rmi -f (docker images -f "dangling=true" -q)'
abbr -a dvol 'docker volume rm (docker volume ls -qf dangling=true)'
abbr -a dclean 'docker rmi -f (docker images -f "dangling=true" -q); docker volume rm (docker volume ls -qf dangling=true)'
abbr -a dprune docker system prune -a
abbr -a dcon 'docker container prune --filter "until=12h"'

# Rails
abbr -a begs bundle exec guard start
abbr -a beef bundle exec foreman start
abbr -a be bundle exec
abbr -a rs bundle exec rails s
abbr -a rc bundle exec rails c
abbr -a rollback time bundle exec rake db:rollback --trace
abbr -a migrate time bundle exec rake db:migrate --trace
abbr -a reset time bundle exec rake db:reset --trace
abbr -a seed time bundle exec rake db:seed --trace
abbr -a populate time bundle exec rake db:populate --trace

# misc
abbr -a mem sudo htop --sort-key PERCENT_MEM
abbr -a grep "GREP_COLOR='31' grep -in --color=auto 2>/dev/null"
abbr -a bup source ~/.config/fish/config.fish
abbr -a bedit code ~/.config/fish/config.fish
abbr -a ttop top -U $USER
abbr -a hosts sudo code /etc/hosts
abbr -a agy antigravity
abbr -a tf terraform
abbr -a bz $BZIP_BIN
abbr -a pingoo ping -c 3 www.google.com
abbr -a litellm claude --settings ~/.claude/litellm.json

if test (uname) != Darwin
  abbr -a pbcopy xclip -selection clipboard
  abbr -a pbpaste xclip -selection clipboard -o
end

# Functions

function gush
  git push origin (git rev-parse --abbrev-ref HEAD)
end

# git pull origin current branch
function gl
  git pull origin (git rev-parse --abbrev-ref HEAD)
end

function gisq
  set -l current_branch (git rev-parse --abbrev-ref HEAD)
  set -l old_branch gisq-old-branch
  git branch -m $old_branch
  git checkout master; and git pull origin master
  git checkout -b $current_branch
  git merge --squash $old_branch
  git branch -D $old_branch
end

function dkill
  set -l docker_hex (docker ps -aqf "name=$argv[1]")
  docker stop $docker_hex; and docker rm $docker_hex
end

# search this config: belp [grep options...] pattern
function belp
  set -l file $HOME/.config/fish/config.fish
  if test (count $argv) -gt 1
    grep $argv[1..-2] -- $argv[-1] $file
  else
    grep -- $argv[1] $file
  end
end

function spot
  set -l where .
  set -q argv[2]; and set where $argv[2]
  find $where -name $argv[1] -print
end

# launchctl load - start a process
function load
  set -l plist (find $HOME/Library/LaunchAgents -name "*$argv[1]*" | head -1)
  launchctl load $plist
end

# launchctl unload - stop a running process
function unload
  set -l plist (find $HOME/Library/LaunchAgents -name "*$argv[1]*" | head -1)
  launchctl unload $plist
end

# git clone and cd into directory
function clone
  git clone $argv[1]; and cd (basename $argv[1] .git)
end

function backupToUsb
  set -l directory /Volumes/BACKUPUSB
  set -l machine (uname)
  if not test -d $directory
    echo "$directory not found"
    return 1
  end
  for dir in Documents code Downloads Work
    tar --exclude='.git' --exclude='*.log' -cvpzf $directory/$machine-$dir.tar.gz $HOME/$dir
  end
end

function tarb
  tar -cf "$argv[1].tbz" --use-compress-prog=$BZIP_BIN $argv[1]
end

function untarb
  $BZIP_BIN -dc $argv[1] | tar x --exclude="._*"
end

# clean_branches regex_matching_branch_names [test]
function clean_branches
  if test (count $argv) -ne 2
    git branch | cut -c3- | grep -E $argv[1] | xargs git branch -d
  else
    git branch | cut -c3- | grep -E $argv[1]
  end
end

function merged_branches
  set -l current_branch (git rev-parse --abbrev-ref HEAD)
  for branch in (git branch --merged | cut -c3-)
    echo "Branch $branch is already merged into $current_branch."
    read -P "Would you like to delete it? [Y]es/[N]o " reply
    if string match -qr '^[Yy]' -- $reply
      git branch -d $branch
    end
  end
end

function clean_remote_branches
  git branch -r --merged origin/master \
    | string trim \
    | string match 'origin/*' \
    | string match -v -e HEAD -e origin/master \
    | string replace 'origin/' '' \
    | xargs -pn1 git push origin --delete
end

# dl is directory list
function dl
  command ls -d $argv[1] */
end

# getsrc http://www.cnn.com/
function getsrc
  wget $argv[1] -O - 2>/dev/null
end

# wfull www.cnn.com/full cnn.com
function wfull
  wget \
    --recursive \
    --no-clobber \
    --page-requisites \
    --html-extension \
    --convert-links \
    --restrict-file-names=windows \
    --domains $argv[2] \
    --no-parent \
    $argv[1]
end

function hello
  set -l saythis "hello... my name is inigo montoya. You killed my father prepare to die"
  set -q argv[1]; and set saythis $argv[1]
  while true
    say $saythis
  end
end

# take a bash script and turn it into a Mac OSX app: appify myscript.sh [myapp]
function appify
  if not set -q argv[1]
    echo "Usage: appify myscript.sh [myapp]"
    return 1
  end
  set -l appname (basename $argv[1] .sh)
  set -q argv[2]; and set appname $argv[2]
  if test -e "$appname.app"
    echo "$PWD/$appname.app already exists :("
    return 1
  end
  set -l dir "$appname.app/Contents/MacOS"
  mkdir -p $dir
  cp $argv[1] "$dir/$appname"
  chmod +x "$dir/$appname"
  echo "$PWD/$appname.app"
end

# scannc 192.168.2 [lookup]
function scannc
  for ip in $argv[1].(seq 1 255)
    if nc -n -z -w 1 $ip 22 >/dev/null
      if set -q argv[2]
        echo $ip (nslookup -timeout=1 $ip; or echo '')
      else
        echo $ip
      end
    else
      echo "."
    end
  end
end

# scanping 192.168.2 [lookup]
function scanping
  for ip in $argv[1].(seq 1 255)
    if ping -c1 -t 1 $ip >/dev/null
      if set -q argv[2]
        echo $ip (nslookup -timeout=1 $ip; or echo '')
      else
        echo $ip
      end
    else
      echo "."
    end
  end
end

function nc_port_scan
  nc -z $argv[1] 1-9999
end

# add a cron entry without worrying if that entry exists already
function addCron
  set -l entry $argv[1]
  if not crontab -l | grep -qE -- $entry
    begin
      crontab -l
      echo $entry
    end | crontab -
  end
end

function known_cut
  sed -i '' "$argv[1]d" $HOME/.ssh/known_hosts
end

function aux
  ps aux | grep $argv[1]
end

function wgif
  set -l name (date '+%d-%m-%Y-%H-%M-%S')
  set -q argv[2]; and set name $argv[2]
  wget -O $HOME/Downloads/gifs/$name.gif $argv[1]
end

function kifi
  sudo pkill networkd
  sudo ifconfig en0 down
  sudo ifconfig en0 up
  ifconfig -u en0
  sudo ipconfig set en0 DHCP
end
