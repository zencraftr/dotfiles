alias hm 'home-manager'
alias hm-update 'nix flake update --flake ~/.config/home-manager/'
alias hm-switch 'home-manager switch --flake ~/.config/home-manager/#zencraftr'
function hm-build
    hm-update && hm-switch
end

alias ls 'eza --color=always --icons=auto --group-directories-first'
alias ll 'ls --long'
alias la 'ls --all'
alias tree 'eza --tree --git-ignore --color=always --icons=auto'
alias tree4 'tree --level=4'

alias cat 'bat'
alias man 'batman'
alias diff 'batdiff'

alias cd 'z'

alias rm 'gomi'

alias cm 'chezmoi'

alias oc 'opencode'

alias lg 'lazygit'

alias fa 'fastfetch --logo-type kitty-icat --logo ~/.config/fastfetch/logo.gif'

alias skills 'npx skills'
