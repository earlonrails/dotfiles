function nc_port_scan --description 'Scan ports 1-9999 on a host'
    nc -z $argv[1] 1-9999
end
