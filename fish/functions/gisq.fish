function gisq --description 'Squash the current branch onto the default branch as one uncommitted change'
    set -l current_branch (git rev-parse --abbrev-ref HEAD)
    set -l old_branch gisq-old-branch
    set -l base (git_default_branch)
    git branch -m $old_branch
    git checkout $base; and git pull origin $base
    git checkout -b $current_branch
    git merge --squash $old_branch
    git branch -D $old_branch
end
