{ pkgs, ... }:
{
  home.packages = with pkgs; [
    just

    # .exe runner
    mono
  ];
}
