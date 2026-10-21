{ pkgs, ... }: {
  services.gnome.gnome-keyring.enable = true;
  security.pam.services.login.enableGnomeKeyring = true;

  hm.home.packages = with pkgs; [
    seahorse
  ];
}
