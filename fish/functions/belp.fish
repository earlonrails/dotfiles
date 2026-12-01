# search this config: belp [grep options...] pattern
function belp --description 'Search config.fish'
    set -l file $HOME/.config/fish/config.fish
    if test (count $argv) -gt 1
        command grep $argv[1..-2] -- $argv[-1] $file
    else
        command grep -- $argv[1] $file
    end
end
