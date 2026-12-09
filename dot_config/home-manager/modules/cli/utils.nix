{ pkgs, ... }:

{
  home.packages = with pkgs; [
    atuin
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
