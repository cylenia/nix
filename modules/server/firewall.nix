{ ... }: {
  networking.firewall.allowedTCPPorts = [
    22   # ssh
    8081 # navidrome
  ];
}
