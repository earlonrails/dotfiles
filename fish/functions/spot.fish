function spot --description 'spot pattern [dir] - find files by name'
    set -l where .
    set -q argv[2]; and set where $argv[2]
    find $where -name $argv[1] -print
end
