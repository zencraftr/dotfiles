{ pkgs, ... }:

{
  home.packages = with pkgs; [
    atuin
    btop
    eza
    fastfetch
    gomi
    gum
    starship
    tldr
    unzip
    wget
    zoxide
  ];
}
