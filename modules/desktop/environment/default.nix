{ pkgs, ... }: {
  imports = [
    ./clipboard.nix
    ./greeter.nix
    ./umbriel.nix
    ./boot.nix
    ./noctalia.nix
    ./gtkqt.nix
    ./gnome-keyring.nix
  ];

  environment.systemPackages = [ pkgs.nerd-fonts.hack ];

  hm.home.pointerCursor = {
    enable = true;
    gtk.enable = true;
    package = pkgs.bibata-cursors;
    name = "Bibata-Modern-Classic";
    size = 24;
  };

  services.power-profiles-daemon.enable = true;
  services.upower.enable = true;
  services.logind.settings.Login.HandleLidSwitch = "ignore";
}
