function git_default_branch --description 'Default branch of origin, falling back to main'
    set -l ref (git symbolic-ref --quiet --short refs/remotes/origin/HEAD 2>/dev/null)
    and string replace 'origin/' '' -- $ref
    or echo main
end
