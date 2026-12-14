{ pkgs, ... }: {
  imports = [
    ./openssh.nix
    ./navidrome.nix
    ./slskd.nix
    ./firewall.nix
  ];

  environment.systemPackages = [ pkgs.git ];
}
