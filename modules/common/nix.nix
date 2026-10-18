{ inputs, ... }: {
  nixpkgs.config.allowUnfree = true;
  nixpkgs.overlays = [
    inputs.fluxer.overlays.default
  ];

  programs.nh = {
    enable = true;
    clean.enable = true;
    clean.extraArgs = "--keep-since 4d --keep 3";
    flake = "/home/cylenia/nixos";
  };

  nix.settings = {
    experimental-features = [ "nix-command" "flakes" ];
    warn-dirty = false;
  };
}
