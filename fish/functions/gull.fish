# Fast-forward if possible, otherwise merge (never rebase); stashes local changes around it
function gull --description 'Merge the default branch into the current branch'
    git pull --no-rebase --ff --no-edit --autostash origin (git_default_branch)
end
