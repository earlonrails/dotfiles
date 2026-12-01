function aux --description 'Search running processes'
    ps aux | command grep -i -- $argv[1]
end
