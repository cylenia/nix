{ ... }: {
  networking.networkmanager.enable = true;
  networking.firewall.enable = false;
  networking.nameservers = [
    "10.0.1.100"
    "1.1.1.1"
    "1.0.0.1"
  ];
}
