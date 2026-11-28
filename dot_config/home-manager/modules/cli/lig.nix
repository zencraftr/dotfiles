{ inputs, ... }:
{
  imports = [ inputs.lig.homeModules.default ];

  programs.lig = {
    enable = true;

    settings = {
      ui = {
        theme = "catppuccin";
        icons = "nerd";
        height = "40%";
      };
    };
  };
}
