{ ... }: {
  imports = [
    ./audio.nix
    ./xdg.nix
    ./environment
    ./programs
  ];

  services.upower.enable = true;
  services.gnome.gnome-keyring.enable = true;
  services.logind.settings.Login.HandleLidSwitch = "ignore";
}
