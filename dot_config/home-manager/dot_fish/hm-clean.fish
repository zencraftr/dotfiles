# Clean old Nix store and Home Manager generations.
function hm-clean
    set -l usage "Usage: hm-clean [OPTIONS] [DAYS]"
    set -l help "$usage

Clean Nix store and Home Manager generations older than DAYS (default: 14).

Options:
  -h, --help      Show this help and exit."

    argparse --max-args 1 h/help -- $argv
    or begin
        echo $usage >&2
        return 2
    end

    if set -q _flag_help
        echo $help
        return 0
    end

    set -l days 14
    set -q argv[1]; and set days $argv[1]

    if not string match -qr '^[1-9][0-9]*$' -- $days
        gum log --structured --level error "DAYS must be a positive integer."
        return 2
    end

    if not gum confirm "Deleting generations older than $days days?"
        gum log --structured --level info "Deleting generations aborted."
        return 0
    end

    gum spin --show-output \
        --title "Cleaning Nix and Home Manager generations older than $days days..." \
        -- sh -c '
            home-manager expire-generations "-$1 days" &&
            nix-collect-garbage --delete-older-than "$1d"
        ' hm-clean "$days"
    or return

    gum log --structured --level info "Generations older than $days days cleaned."
end
