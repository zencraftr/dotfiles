{ pkgs, ... }:

{
  programs.git = {
    enable = true;

    settings = {
      user.name = "Adam Bisinella";
      user.email = "adam.bisinella@icloud.com";

      init.defaultBranch = "main";
    };
  };

  home.packages = with pkgs; [
    lazygit
  ];
}
