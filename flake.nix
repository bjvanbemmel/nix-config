{
  description = "Flake containing stable system packages";

  inputs = {
    nixpkgs = {
      url = "nixpkgs/nixos-26.05";
    };
    nixpkgs-unstable = {
      url = "nixpkgs/nixos-unstable";
    };
    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
    };
    nixvim = {
      url = "github:nix-community/nixvim/nixos-26.05";
    };
    nixos-hardware = {
      url = "github:NixOS/nixos-hardware/master";
    };
    lanzaboote = {
      url = "github:nix-community/lanzaboote/v0.4.2";
    };
    claude-desktop-nix = {
      url = "github:numtide/llm-agents.nix";
    };
    minifox = {
      # Local checkout for now; switch to the forgejo URL once pushed.
      url = "git+file:///home/beauv/Documents/programming/minifox";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, nixpkgs-unstable, home-manager, nixvim, nixos-hardware, lanzaboote, claude-desktop-nix, minifox, ... }:
  let
    lib = nixpkgs.lib;
    system = "x86_64-linux";
    profile = "framework";
    pkgs = nixpkgs.legacyPackages.${system};
    pkgs-unstable = import nixpkgs-unstable { inherit system; config.allowUnfree = true; };
  in
  {
    nixosConfigurations = {
      "bjvanbemmel" = lib.nixosSystem {
        inherit system;
	        modules = [
            ./profiles/${profile}/configuration.nix
            ./system/service/streamkeep/streamkeep.nix
            ./system/service/wakey/wakey.nix
            ./system/service/rmfakecloud/rmfakecloud.nix
          ];
      };
      "storage" = lib.nixosSystem {
        inherit system;
	        modules = [
            ./profiles/${profile}/configuration.nix
          ];
      };
      "framework" = lib.nixosSystem {
        inherit system;
	        modules = [
            ./profiles/${profile}/configuration.nix
            nixos-hardware.nixosModules.framework-13-7040-amd
            lanzaboote.nixosModules.lanzaboote
          ];
      };
      "desktop" = lib.nixosSystem {
        inherit system;
        modules = [
          ./profiles/${profile}/configuration.nix
          lanzaboote.nixosModules.lanzaboote
        ];
      };
    };
    homeConfigurations = {
      "beauv" = home-manager.lib.homeManagerConfiguration {
        inherit pkgs;
        extraSpecialArgs = {
          inherit claude-desktop-nix pkgs-unstable;
        };
	      modules = [
	        ./profiles/${profile}/home.nix
	        nixvim.homeModules.nixvim
	        minifox.homeManagerModules.default
        ];
      };
    };
  };
}
