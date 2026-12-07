set fish_greeting
set -Ux fish_color_scheme "Catppuccin Mocha"

# command not found
function fish_command_not_found
    set_color red
    echo -n "Command not found: "
    set_color --bold --underline red
    echo $argv
    set_color normal
end

source $HOME/.config/fish/aliases.fish
source $HOME/.config/fish/variables.fish

# starship
if type -q starship
  source $HOME/.config/fish/starship.fish
end

# zoxide
if type -q zoxide
  zoxide init fish | source
end

# zellij
if test -e $HOME/.config/zellij/init.fish
    source $HOME/.config/zellij/init.fish
end

# priritise nixpkgs programs
fish_add_path --prepend $HOME/.nix-profile/bin

# uv and python
fish_add_path $HOME/.local/bin
