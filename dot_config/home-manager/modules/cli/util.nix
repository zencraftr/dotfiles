{ pkgs, ... }:

{
  home.packages = with pkgs; [
    eza
    fastfetch
    gomi
    starship
    tldr
    unzip
    zoxide
  ];
}
