{ ... }: {
  imports = [
    ./boot.nix
    ./direnv.nix
    ./localization.nix
    ./network.nix
    ./nix.nix
    ./shell.nix
    ./sops.nix
    ./users.nix
  ];
}
