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

if type -q zoxide
  zoxide init fish | source
end

if type -q atuin
  atuin init fish | source
end

# if status is-interactive && not set -q TMUX && not set -q SSH_TTY && type -q tmux
#   exec tmux
# end

# uv
fish_add_path $HOME/.local/bin
