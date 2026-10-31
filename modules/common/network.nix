{ lib, ... }: {
  networking.networkmanager.enable = lib.mkDefault true;
  networking.firewall.enable = true;
  networking.nameservers = [
    "10.0.1.100"
    "1.1.1.1"
    "1.0.0.1"
  ];
}
