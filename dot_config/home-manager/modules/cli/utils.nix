{ pkgs, ... }:

{
  home.packages = with pkgs; [
    btop
    eza
    fastfetch
    gomi
    starship
    tldr
    unzip
    wget
    zoxide
  ];
}
