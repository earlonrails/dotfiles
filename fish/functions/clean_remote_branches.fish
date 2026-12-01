function clean_remote_branches --description 'Delete remote branches merged into the default branch (asks for each)'
    set -l base (git_default_branch)
    git branch -r --merged origin/$base \
        | string trim \
        | string match 'origin/*' \
        | string match -v -e HEAD -e "origin/$base" \
        | string replace 'origin/' '' \
        | xargs -pn1 git push origin --delete
end
