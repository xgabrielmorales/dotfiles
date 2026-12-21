{
  description = "NixOS";
  inputs = {
    nixpkgs = {
      url = "github:nixos/nixpkgs?ref=nixos-unstable";
    };
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      inputs = {
        nixpkgs.follows = "nixpkgs";
        home-manager.follows = "home-manager";
      };
    };
    sops-nix = {
      url = "github:Mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    ironbar = {
      url = "github:JakeStanger/ironbar";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    disko = {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    preservation = {
      url = "github:nix-community/preservation";
    };
    lanzaboote = {
      url = "github:nix-community/lanzaboote/v1.2.0";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };
  outputs =
    {
      nixpkgs,
      zen-browser,
      home-manager,
      sops-nix,
      ironbar,
      disko,
      preservation,
      lanzaboote,
      ...
    }:
    let
      mkHost =
        name:
        nixpkgs.lib.nixosSystem {
          specialArgs = {
            mainUser = name;
            inherit zen-browser;
          };
          modules = [
            ./hosts/${name}
            home-manager.nixosModules.home-manager
            sops-nix.nixosModules.sops
            disko.nixosModules.disko
            preservation.nixosModules.default
            lanzaboote.nixosModules.lanzaboote
            {
              nixpkgs.hostPlatform = "x86_64-linux";
              nixpkgs.overlays = [
                (import ./overlays)
                (final: prev: { ironbar = ironbar.packages.${final.stdenv.hostPlatform.system}.default; })
              ];
            }
          ];
        };
    in
    {
      nixosConfigurations.xgm = mkHost "xgm";
      nixosConfigurations.xgm-work = mkHost "xgm-work";
    };
}
