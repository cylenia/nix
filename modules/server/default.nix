{ pkgs, ... }: {
  imports = [
    ./openssh.nix
  ];

  environment.systemPackages = [ pkgs.git ];
}
