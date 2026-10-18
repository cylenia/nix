{ ... }: {
  imports = [
    ./audio.nix
    ./xdg.nix
    ./environment
    ./programs
  ];

  services.power-power-profiles-daemon.enable = true;
  services.upower.enable = true;
  services.gnome.gnome-keyring.enable = true;
  services.logind.settings.Login.HandleLidSwitch = "ignore";
}
