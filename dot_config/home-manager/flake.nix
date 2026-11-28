{
  description = "zencraftr's home-manager configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    home-manager.url = "github:nix-community/home-manager/master";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";

    # lig (https://github.com/KevenGoncalves/lig)
    lig = {
      url = "github:KevenGoncalves/lig";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    inputs@{
      self,
      nixpkgs,
      home-manager,
      lig,
    }:
    let
      system = "aarch64-darwin";
      pkgs = import nixpkgs {
        inherit system;
        config.allowUnfree = true;
      };
    in
    {
      homeConfigurations."zencraftr" = home-manager.lib.homeManagerConfiguration {
        inherit pkgs;

        extraSpecialArgs = { inherit inputs; };

        modules = [
          {
            home.username = "zencraftr";
            home.homeDirectory = "/Users/zencraftr";
            home.stateVersion = "26.05";

            # Let home-manager handle itself.
            programs.home-manager.enable = true;

            programs.fish = {
              enable = true;
              interactiveShellInit = "source ~/.config/fish/init.fish";
            };
            home.sessionPath = [
              "$HOME/.nix-profile/bin"
              "/nix/var/nix/profiles/default/bin"
            ];

            home.packages = with pkgs; [
              # Required packages
              chezmoi
              nodejs
            ];
          }

          # System
          ./modules/system/aerospace.nix

          # Fonts
          ./modules/fonts.nix

          # Command line programs
          ./modules/cli/utils.nix
          ./modules/cli/bat.nix
          ./modules/cli/git.nix
          ./modules/cli/lig.nix
          ./modules/cli/tmux.nix
          ./modules/cli/llm.nix
          ./modules/cli/yazi.nix

          # Development programs
          ./modules/dev/utils.nix
          ./modules/dev/nix.nix
          ./modules/dev/python.nix
        ];
      };
    };
}
