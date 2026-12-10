{ pkgs, ... }:

{
  home.packages = with pkgs; [
    atuin
    btop
    eza
    fastfetch
    gomi
    kitty
    starship
    tldr
    unzip
    wget
    zoxide
  ];
}
