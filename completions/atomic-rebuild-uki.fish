function __atomic_ruki_esp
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

function __atomic_ruki_gens
    set -l esp (__atomic_ruki_esp)
    for f in $esp/EFI/Linux/arch-*.efi
        test -f $f; or continue
        set -l name (string replace -r '^.*/' '' -- $f)
        set name (string replace -r '^arch-' '' -- $name)
        set name (string replace -r '\.efi$' '' -- $name)
        echo $name
    end
end

complete -c atomic-rebuild-uki -f
complete -c atomic-rebuild-uki -s h -l help -d 'Show help'
complete -c atomic-rebuild-uki -s V -l version -d 'Show version'
complete -c atomic-rebuild-uki -s l -l list -d 'List subvolumes and UKI status'
complete -c atomic-rebuild-uki -n 'not __fish_seen_argument -s l -l list' \
    -a '(__atomic_ruki_gens)' -d 'Generation ID'
