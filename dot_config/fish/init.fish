set fish_greeting
set -Ux fish_color_scheme "Catppuccin Mocha"

# Command not found
function fish_command_not_found
    set_color red
    echo -n "Command not found: "
    set_color --bold --underline red
    echo $argv
    set_color normal
end

# Home Manager
if type -q home-manager
    and test -e $HOME/.config/home-manager/.fish/config.fish

    source $HOME/.config/home-manager/.fish/config.fish
end

# Zoxide
if type -q zoxide
  zoxide init fish | source
end

# Atuin
if type -q atuin
    atuin init fish | source
end

# Yazi
if type -q yazi
    and test -e $HOME/.config/yazi/yazi.fish

    source $HOME/.config/yazi/yazi.fish
end

# Starship
if type -q starship
    and test -e $HOME/.config/fish/starship.fish

    source $HOME/.config/fish/starship.fish
end

source $HOME/.config/fish/aliases.fish
source $HOME/.config/fish/variables.fish
