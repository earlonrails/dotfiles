# wfull www.cnn.com/full cnn.com
function wfull --description 'Mirror a site: wfull url domain'
    wget \
        --recursive \
        --no-clobber \
        --page-requisites \
        --html-extension \
        --convert-links \
        --restrict-file-names=windows \
        --domains $argv[2] \
        --no-parent \
        $argv[1]
end
