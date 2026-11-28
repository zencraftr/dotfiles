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

# uv and python
fish_add_path $HOME/.local/bin

# Tmux on Ghostty
if status is-interactive
    and test "$TERM_PROGRAM" = "ghostty"
    and not set -q TMUX

    exec tmux new-session
end
