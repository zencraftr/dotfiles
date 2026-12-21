# Prioritise nixpkgs programs (e.g. git)
fish_add_path --prepend $HOME/.nix-profile/bin

# Aliases

alias hm 'home-manager'
alias hm-update 'nix flake update --flake ~/.config/home-manager/'
alias hm-switch 'home-manager switch --flake ~/.config/home-manager/#zencraftr'
function hm-build
    hm-update && hm-switch
end

# Functions
source "$HOME/.config/home-manager/.fish/hm-clean.fish"
source "$HOME/.config/home-manager/.fish/hm-package.fish"
