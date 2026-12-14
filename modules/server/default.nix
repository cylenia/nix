{ pkgs, ... }: {
  imports = [
    ./openssh.nix
    ./navidrome.nix
    ./firewall.nix
  ];

  environment.systemPackages = [ pkgs.git ];
}
