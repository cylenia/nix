{ ... }: {
  networking.firewall.allowedTCPPorts = [
    22   # ssh
    8081 # navidrome
    443  # caddy
    80   # caddy
    3478 # headscale stun
  ];
}
