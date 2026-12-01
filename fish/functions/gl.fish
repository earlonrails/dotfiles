function gl --description 'Pull the current branch'
    git pull origin (git rev-parse --abbrev-ref HEAD)
end
