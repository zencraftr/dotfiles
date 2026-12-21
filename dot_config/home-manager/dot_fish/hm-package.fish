# Run an ephemeral shell with one or more nixpkgs packages.
function hm-package
    set -l usage "Usage: hm-package PACKAGE [PACKAGE...]"
    set -l help "$usage

Run an ephemeral fish shell with one or more nixpkgs packages.

Options:
  -h, --help      Show this help and exit.

Example:
  hm-package ripgrep fd"

    argparse h/help -- $argv
    or begin
        echo $usage >&2
        return 2
    end

    if set -q _flag_help
        echo $help
        return 0
    else if not set -q argv[1]
        echo $usage >&2
        return 2
    end

    set -l packages
    for package in $argv
        set -a packages "nixpkgs#$package"
    end

    nix shell $packages --command fish -i
end
