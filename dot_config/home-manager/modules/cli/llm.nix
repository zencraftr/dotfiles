{ config, pkgs, ... }:

let
  lms = "${config.home.homeDirectory}/.lmstudio/bin/lms";
  startLlmStudio = pkgs.writeShellScript "start-llmstudio" ''
    set -e
    ${lms} daemon up
    ${lms} server start
  '';
in
{
  home.packages = with pkgs; [
    opencode
  ];

  launchd.agents.llmstudio = {
    enable = pkgs.stdenv.hostPlatform.isDarwin;
    config = {
      ProgramArguments = [ "${startLlmStudio}" ];
      RunAtLoad = true;
      EnvironmentVariables.HOME = config.home.homeDirectory;
      StandardOutPath = "${config.home.homeDirectory}/Library/Logs/llmstudio.log";
      StandardErrorPath = "${config.home.homeDirectory}/Library/Logs/llmstudio.log";
    };
  };
}
