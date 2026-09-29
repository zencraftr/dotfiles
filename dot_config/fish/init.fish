set fish_greeting
set -Ux fish_color_scheme "Catppuccin Mocha"


function fish_command_not_found
    set_color red
    echo -n "Command not found: "
    set_color --bold --underline red
    echo $argv
    set_color normal
end

source ~/.config/fish/aliases.fish
source ~/.config/fish/variables.fish

if type -q starship
  source ~/.config/fish/starship.fish
end

# Prefer packages installed by Home Manager over system commands (e.g. git).
fish_add_path --prepend $HOME/.nix-profile/bin

if type -q zoxide
  zoxide init fish | source
end

if type -q atuin
  atuin init fish | source
end

# uv
fish_add_path $HOME/.local/bin

# lmstudio
if test -d $HOME/.lmstudio/bin
    fish_add_path $HOME/.lmstudio/bin
end
