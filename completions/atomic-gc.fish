function __atomic_gc_esp
    set -l esp /efi
    if test -r /etc/atomic.conf
        while read -l line
            string match -qr '^[[:space:]]*ESP[[:space:]]*=' -- $line; or continue
            set -l val (string replace -r '^[[:space:]]*ESP[[:space:]]*=[[:space:]]*' '' -- $line)
            set val (string replace -r ' #.*$' '' -- $val)
            set val (string trim -- $val)
            set val (string trim -c '"' -- $val)
            set val (string trim -c "'" -- $val)
            test -n "$val"; and set esp $val
            break
        end < /etc/atomic.conf
    end
    echo $esp
end

function __atomic_gc_gens
    set -l esp (__atomic_gc_esp)
    for f in $esp/EFI/Linux/arch-*.efi $esp/EFI/Linux/0-active-arch-*.efi
        test -f $f; or continue
        set -l name (string replace -r '^.*/' '' -- $f)
        set name (string replace -r '^(0-active-)?arch-' '' -- $name)
        set name (string replace -r '\.efi$' '' -- $name)
        echo $name
    end
end

function __atomic_gc_no_subcommand
    not __fish_seen_subcommand_from list rm activate deactivate protect unprotect
end

complete -c atomic-gc -f

complete -c atomic-gc -s h -l help -d 'Show help'
complete -c atomic-gc -s V -l version -d 'Show version'
complete -c atomic-gc -s n -l dry-run -d 'Show what would be done'
complete -c atomic-gc -s y -l yes -n '__fish_seen_subcommand_from rm' -d 'Skip confirmation'

complete -c atomic-gc -n __atomic_gc_no_subcommand -a list -d 'List all generations'
complete -c atomic-gc -n __atomic_gc_no_subcommand -a rm -d 'Delete specific generation(s)'
complete -c atomic-gc -n __atomic_gc_no_subcommand -a activate -d 'Mark generation as active'
complete -c atomic-gc -n __atomic_gc_no_subcommand -a deactivate -d 'Remove active marker'
complete -c atomic-gc -n __atomic_gc_no_subcommand -a protect -d 'Protect generation from GC'
complete -c atomic-gc -n __atomic_gc_no_subcommand -a unprotect -d 'Remove protection from generation'

complete -c atomic-gc -n '__fish_seen_subcommand_from rm activate deactivate protect unprotect' \
    -a '(__atomic_gc_gens)'
