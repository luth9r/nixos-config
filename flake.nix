{
  description = "Unified Minimalist NixOS & Home Manager Monorepo (Hyprland Lua, Wayle, Matugen, Zap)";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    zap = {
      url = "github:luth9r/zap";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    antigravity-nix = {
      url = "github:jacopone/antigravity-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nix-flatpak = {
      url = "github:gmodena/nix-flatpak";
    };
  };

  outputs = { self, nixpkgs, home-manager, zap, antigravity-nix, nix-flatpak, ... }@inputs:
    let
      system = "x86_64-linux";
      vars = import ./vars.nix;
    in {
      nixosConfigurations = {
        ${vars.hostname} = nixpkgs.lib.nixosSystem {
          inherit system;
          specialArgs = { inherit inputs vars; };
          modules = [
            ./hosts/nixos
            nix-flatpak.nixosModules.nix-flatpak
            home-manager.nixosModules.home-manager
            {
              home-manager.useGlobalPkgs = true;
              home-manager.useUserPackages = true;
              home-manager.backupFileExtension = "backup";
              home-manager.extraSpecialArgs = { inherit inputs vars; };
              home-manager.sharedModules = [
                zap.homeManagerModules.default
              ];
              home-manager.users.${vars.username} = import ./home/luther;
            }
          ];
        };
      };

      # Reusable modules for external/secondary hosts if ever needed
      nixosModules.default = import ./hosts/common;

      homeManagerModules.default = { ... }: {
        imports = [
          zap.homeManagerModules.default
          (import ./home/luther)
        ];
      };
    };
}
