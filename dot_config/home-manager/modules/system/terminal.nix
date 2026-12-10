{ pkgs, ... }:
{
  home.packages = with pkgs; [
    kitty-bin
  ];

  programs.tmux = {
    enable = true;

    plugins = with pkgs; [
      tmuxPlugins.catppuccin
    ];

    extraConfig = ''
      source-file ~/.config/tmux/tmux.terminal.conf
      source-file ~/.config/tmux/tmux.keys.conf
      source-file ~/.config/tmux/tmux.theme.conf
    '';
  };
}
