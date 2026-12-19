# Prioritise nixpkgs programs (e.g. git)
fish_add_path --prepend $HOME/.nix-profile/bin

# Aliases

alias hm 'home-manager'
alias hm-update 'nix flake update --flake ~/.config/home-manager/'
alias hm-switch 'home-manager switch --flake ~/.config/home-manager/#zencraftr'
function hm-build
    hm-update && hm-switch
end

source "$HOME/.config/home-manager/.fish/hm-clean.fish"

# Run an ephemeral shell with one or more nixpkgs packages.
function hm-package
    if test (count $argv) -eq 0
        echo "Usage: hm-package <package> [package package ...]" >&2
        return 2
    end

    set -l packages
    for package in $argv
        set -a packages "nixpkgs#$package"
    end

    nix shell $packages --command fish -i
end
