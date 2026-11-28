{ inputs, ... }: {
  nixpkgs.config.allowUnfree = true;
  # TODO: fix this, it's cringe
  nixpkgs.config.problems.handlers = {
    "gtk+".broken = "warn";
  };   
  nixpkgs.overlays = [
    inputs.fluxer.overlays.default
    inputs.fjordlauncher.overlays.default
    inputs.onelauncher.overlays.default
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
    extra-substituters = [
      "https://noctalia.cachix.org"
      "https://umbriel.cachix.org"
      "https://unmojang.cachix.org"
    ];
    extra-trusted-public-keys = [
      "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
      "umbriel.cachix.org-1:JfNq/2yg2S6D6z4Z2dVSZrZlDPQTKtexB6GAVLD98nw="
      "unmojang.cachix.org-1:OfHnbBNduZ6Smx9oNbLFbYyvOWSoxb2uPcnXPj4EDQY="
    ];
  };
}
