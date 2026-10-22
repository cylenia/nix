{ pkgs, ... }: {
  services.gnome.gnome-keyring.enable = true;
  services.gnome.gcr-ssh-agent.enable = false;
  security.pam.services.greetd.enableGnomeKeyring = true;

  hm.home.packages = with pkgs; [
    seahorse
  ];
}
