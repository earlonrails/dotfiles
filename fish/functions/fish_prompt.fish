# Port of bash_it/themes/powerline-plus/powerline-plus.theme.bash
#   [ user ][ ⓔ venv ][ ⎇  branch ✓/✗ ][ ~/cwd ] 🐠   (🦈 after a failed command)

function __pp_color --description 'set 256-color fg/bg; "-" leaves one unchanged'
    set -l codes
    test "$argv[1]" != - ; and set -a codes "38;5;$argv[1]"
    test "$argv[2]" != - ; and set -a codes "48;5;$argv[2]"
    printf '\e[%sm' (string join ';' $codes)
end

function __pp_reset
    printf '\e[0m'
end

function __pp_bold_white
    printf '\e[1;37m'
end

function fish_prompt
    set -l last_status $status

    # user (orange user@host over ssh)
    __pp_bold_white
    if set -q SSH_CLIENT
        __pp_color - 208
        printf ' %s@%s ' $USER (prompt_hostname)
    else
        __pp_color - 32
        printf ' %s ' $USER
    end
    __pp_reset

    # virtualenv
    if set -q VIRTUAL_ENV
        __pp_color - 35
        printf ' ⓔ %s ' (path basename $VIRTUAL_ENV)
        __pp_reset
    end

    # git
    if set -l git_status (command git status --porcelain -b 2>/dev/null)
        set -l header (string replace -r '^## ' '' -- $git_status[1])
        set -l branch (string replace -r '\.\.\..*|\s.*' '' -- $header)
        switch $header
            case 'No commits yet on *' 'Initial commit on *'
                set branch (string replace -r '.* on ' '' -- $header)
            case 'HEAD (no branch)*'
                set branch (command git rev-parse --short HEAD 2>/dev/null)
        end
        set -l ahead (string match -rg 'ahead (\d+)' -- $header)
        set -l behind (string match -rg 'behind (\d+)' -- $header)
        test -n "$ahead"; and set branch "$branch ↑$ahead"
        test -n "$behind"; and set branch "$branch ↓$behind"

        if test (count $git_status) -gt 1
            __pp_color 220 238
            printf ' ⎇  %s' $branch
            __pp_color 124 238
            printf ' ✗ '
        else
            __pp_color 231 238
            printf ' ⎇  %s' $branch
            __pp_color 82 238
            printf ' ✓ '
        end
        __pp_reset
    end

    # cwd (full path, ~ for $HOME)
    __pp_bold_white
    __pp_color - 240
    printf ' %s ' (string replace -r "^$HOME" '~' -- $PWD)
    __pp_reset

    if test $last_status -eq 0
        printf ' 🐠  '
    else
        printf ' 🦈  '
    end
end
