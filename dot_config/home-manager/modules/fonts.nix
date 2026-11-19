{ pkgs, ... }:

{
  home.packages = with pkgs; [
    # Serif fonts
    merriweather

    # Nerd fonts
    nerd-fonts.jetbrains-mono
  ];
}
