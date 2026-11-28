{
  description = "Very awesome NixOS configuration";
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    firefox-addons.url = "gitlab:rycee/nur-expressions?dir=pkgs/firefox-addons";
    umbriel.url = "github:noctalia-dev/umbriel/cachix";
    noctalia.url = "github:noctalia-dev/noctalia/cachix";
    sops-nix.url = "github:Mic92/sops-nix";
    fluxer.url = "github:Hy4ri/fluxer-flake";
    fjordlauncher.url = "github:unmojang/FjordLauncher";
    home-manager.url = "github:nix-community/home-manager";
    onelauncher.url = "github:Polyfrost/OneLauncher";
  };
  outputs = { nixpkgs, home-manager, ... }@inputs: {
    nixosConfigurations.jane = nixpkgs.lib.nixosSystem {
      specialArgs = { inherit inputs; isLaptop = true; };
      system = "x86_64-linux";
      modules = [
        ./hosts/jane.nix
        inputs.sops-nix.nixosModules.sops
        inputs.umbriel.nixosModules.default
        home-manager.nixosModules.default {
          home-manager = {
            useGlobalPkgs = true;
            useUserPackages = true;
            backupFileExtension = "bkp";
            sharedModules = [
              inputs.umbriel.homeModules.default
              inputs.noctalia.homeModules.default
            ];
          };
        }
      ];
    };

    nixosConfigurations.rick = nixpkgs.lib.nixosSystem {
      specialArgs = { inherit inputs; isLaptop = false; };
      system = "x86_64-linux";
      modules = [
        ./hosts/rick.nix
        inputs.sops-nix.nixosModules.sops
        inputs.umbriel.nixosModules.default
        home-manager.nixosModules.default {
          home-manager = {
            useGlobalPkgs = true;
            useUserPackages = true;
            backupFileExtension = "bkp";
            sharedModules = [
              inputs.umbriel.homeModules.default
              inputs.noctalia.homeModules.default
            ];
          };
        }
      ];
    };

    nixosConfigurations.jack = nixpkgs.lib.nixosSystem {
      specialArgs = { inherit inputs; };
      system = "x86_64-linux";
      modules = [
        ./hosts/jack.nix
        inputs.sops-nix.nixosModules.sops
        home-manager.nixosModules.default {
          home-manager = {
            useGlobalPkgs = true;
            useUserPackages = true;
            backupFileExtension = "bkp";
          };
        }
      ];
    };
  };
}
