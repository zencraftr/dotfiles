{ pkgs, ... }:

{
  programs.yazi = {
    enable = true;
    flavors = { };
    plugins = {
      git = pkgs.yaziPlugins.git;
      starship = pkgs.yaziPlugins.starship;
      full-border = pkgs.yaziPlugins.full-border;
    };
  };
}
