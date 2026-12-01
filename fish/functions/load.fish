function load --description 'launchctl load the first matching LaunchAgent'
    launchctl load (find $HOME/Library/LaunchAgents -name "*$argv[1]*" | head -1)
end
