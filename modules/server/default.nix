{ pkgs, ... }: {
  imports = [
    ./openssh.nix
    ./navidrome.nix
    ./firewall
  ];

  environment.systemPackages = [ pkgs.git ];
}
