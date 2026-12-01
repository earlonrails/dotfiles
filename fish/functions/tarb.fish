function tarb --description 'Create a bzip2 tarball: tarb dir'
    tar -cjf "$argv[1].tbz" $argv[1]
end
