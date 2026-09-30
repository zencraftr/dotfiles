{ pkgs, ... }:

{
  home.packages = with pkgs; [
    ruff
    ty
    uv

    marimo
    pandoc
  ];
}
