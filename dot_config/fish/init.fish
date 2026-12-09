set fish_greeting
set -Ux fish_color_scheme "Catppuccin Mocha"

source $HOME/.config/fish/aliases.fish
source $HOME/.config/fish/variables.fish

# Command not found
function fish_command_not_found
    set_color red
    echo -n "Command not found: "
    set_color --bold --underline red
    echo $argv
    set_color normal
end

# Zoxide
if type -q zoxide
  zoxide init fish | source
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

# Atuin
if type -q atuin
    atuin init fish | source
end

# Python and uv
fish_add_path $HOME/.local/bin

# Prioritise nixpkgs programs (e.g. git)
fish_add_path --prepend $HOME/.nix-profile/bin

# Multiplexer to run only on ghostty, avoids terminal editors (e.g Zed).
if type -q tmux
    and status is-interactive
    and test "$TERM_PROGRAM" = "ghostty"
    and not set -q TMUX

    exec tmux new-session
end
