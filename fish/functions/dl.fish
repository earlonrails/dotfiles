function dl --description 'List directories'
    set -l where .
    set -q argv[1]; and set where $argv[1]
    command ls -d $where/*/
end
