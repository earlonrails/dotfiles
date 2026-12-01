# getsrc http://www.cnn.com/
function getsrc --description 'Print the source of a page'
    wget $argv[1] -O - 2>/dev/null
end
