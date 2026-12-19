# Clean old Nix store and Home Manager generations.
function hm-clean
    argparse 'h/help' 'v/verbose' -- $argv
    or return 2

    if set -q _flag_help
        printf 'Usage: hm-clean [OPTIONS] [DAYS]\n\n'
        printf 'Clean Nix store and Home Manager generations older than DAYS (default: 14).\n\n'
        printf 'Options:\n'
        printf '  -h, --help      Show this help and exit.\n'
        printf '  -v, --verbose   Show the full cleanup output.\n'
        return 0
    end

    if test (count $argv) -gt 1
        printf 'Usage: hm-clean [OPTIONS] [DAYS]\n' >&2
        return 2
    end

    set -l days 14

    if test (count $argv) -eq 1
        set days $argv[1]

        if not string match -rq '^[0-9]+$' -- $days; or string match -rq '^0+$' -- $days
            gum log --structured --level error "DAYS must be a positive integer."
            return 2
        end
    end

    if set -q _flag_verbose
        nix-collect-garbage --delete-older-than "$days"d
        or return
        home-manager expire-generations "-$days days"
        or return
        return 0
    end

    set -l log_file (mktemp)
    or return

    gum spin \
        --title "Cleaning Nix and Home Manager generations older than $days days..." \
        -- sh -c '
            {
                nix-collect-garbage --delete-older-than "${1}d" &&
                home-manager expire-generations "-${1} days"
            } >"$2" 2>&1
        ' hm-clean "$days" "$log_file"
    set -l cleanup_status $status

    if test $cleanup_status -ne 0
        cat "$log_file" >&2
    end
    rm -f "$log_file"

    if test $cleanup_status -ne 0
        return $cleanup_status
    end

    gum log --structured --level info "nix-store generations older than $days days cleaned."
    gum log --structured --level info "home-manager generations older than $days days cleaned."
end
