function gush --description 'Push the current branch'
    git push origin (git rev-parse --abbrev-ref HEAD)
end
