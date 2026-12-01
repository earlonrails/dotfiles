function backupToUsb --description 'Tar Documents, code, Downloads and Work to /Volumes/BACKUPUSB'
    set -l directory /Volumes/BACKUPUSB
    set -l machine (uname)
    if not test -d $directory
        echo "$directory not found"
        return 1
    end
    for dir in Documents code Downloads Work
        tar --exclude='.git' --exclude='*.log' -cvpzf $directory/$machine-$dir.tar.gz $HOME/$dir
    end
end
