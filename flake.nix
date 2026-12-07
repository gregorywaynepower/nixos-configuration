{
  description = "initial flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
    nixpkgs-master.url = "github:NixOS/nixpkgs/master";
    home-manager.url = "github:nix-community/home-manager";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs = inputs: {

    nixosConfigurations.bonobo-ws = inputs.nixpkgs.lib.nixosSystem {
      specialArgs = {
        inherit inputs;
      };
      modules = [
        ./configuration.nix

        {
          nixpkgs.overlays = [
            (final: prev: {
              discord =
                (import inputs.nixpkgs-master {
                  inherit (final.stdenv.hostPlatform) system;
                  config.allowUnfree = true;
                }).discord;
            })
          ];
        }
      ];
    };
  };
}
