# clean_branches regex_matching_branch_names [test]
function clean_branches --description 'Delete local branches matching a regex (pass a 2nd arg to dry-run)'
    if test (count $argv) -ne 2
        git branch | cut -c3- | grep -E $argv[1] | xargs git branch -d
    else
        git branch | cut -c3- | grep -E $argv[1]
    end
end
