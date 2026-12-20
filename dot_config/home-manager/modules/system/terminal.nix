{ pkgs, ... }:
{
  home.packages = with pkgs; [
    kitty-bin
  ];
}
