{ pkgs, ... }:
let
  jdkWithFX = pkgs.openjdk.override {
    # JavaFX
    enableJavaFX = true;
    # Adds Webkit support
    openjfx_jdk = pkgs.openjfx.override { withWebKit = true; };
  };
in
{
  programs.java = {
    enable = true;
    package = jdkWithFX;
  };
}
