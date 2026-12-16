complete -c atomic-upgrade -f

complete -c atomic-upgrade -s h -l help -d 'Show help'
complete -c atomic-upgrade -s V -l version -d 'Show version'
complete -c atomic-upgrade -s n -l dry-run -d 'Show what would be done'
complete -c atomic-upgrade -s t -l tag -r -d 'Custom tag for snapshot'
complete -c atomic-upgrade -l no-gc -d 'Skip garbage collection'
complete -c atomic-upgrade -l separate-home -d 'Create isolated /home subvolume'
complete -c atomic-upgrade -l copy-files -r -d 'Copy files into new home'
complete -c atomic-upgrade -n 'contains -- -- (commandline -opc)' \
    -a '(__fish_complete_command)'
