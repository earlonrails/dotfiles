function known_cut --description 'Remove a host from known_hosts: known_cut hostname'
    ssh-keygen -R $argv[1]
end
