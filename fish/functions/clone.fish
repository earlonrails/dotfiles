function clone --description 'git clone and cd into the directory'
    git clone $argv[1]; and cd (basename $argv[1] .git)
end
