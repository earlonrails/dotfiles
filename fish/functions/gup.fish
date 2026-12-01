function gup --description 'Switch to the default branch and update it'
    set -l branch (git_default_branch)
    git checkout $branch; and git pull origin $branch
end
