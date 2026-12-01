function untarb --description 'Extract a bzip2 tarball'
    tar -xjf $argv[1] --exclude="._*"
end
