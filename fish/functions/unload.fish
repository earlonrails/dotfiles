function unload --description 'launchctl unload the first matching LaunchAgent'
    launchctl unload (find $HOME/Library/LaunchAgents -name "*$argv[1]*" | head -1)
end
