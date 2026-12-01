function merged_branches --description 'Offer to delete each local branch already merged'
    set -l current_branch (git rev-parse --abbrev-ref HEAD)
    for branch in (git branch --merged | cut -c3-)
        echo "Branch $branch is already merged into $current_branch."
        read -P "Would you like to delete it? [Y]es/[N]o " reply
        if string match -qr '^[Yy]' -- $reply
            git branch -d $branch
        end
    end
end
