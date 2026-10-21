{ pkgs, ... }: {
  services.gnome.gnome-keyring.enable = true;
  security.pam.services.greetd.enableGnomeKeyring = true;

  hm.home.packages = with pkgs; [
    seahorse
  ];
}
