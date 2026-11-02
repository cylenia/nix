{ pkgs, ... }: {
  imports = [
    ./openssh.nix
    ./navidrome.nix
    ./firewall.nix
    ./headscale.nix
    ./caddy.nix
  ];

  environment.systemPackages = [ pkgs.git ];
}
