function dkill --description 'Stop and remove containers matching a name'
    set -l docker_hex (docker ps -aqf "name=$argv[1]")
    docker stop $docker_hex; and docker rm $docker_hex
end
