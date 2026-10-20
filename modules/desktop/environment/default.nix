{ pkgs, ... }: {
  imports = [
    ./clipboard.nix
    ./greetd.nix
    ./kitty.nix
    ./umbriel.nix
    ./noctalia.nix
  ];

  environment.systemPackages = [ pkgs.nerd-fonts.hack pkgs.adw-gtk3 ];

  hm.home.pointerCursor = {
    enable = true;
    gtk.enable = true;
    package = pkgs.bibata-cursors;
    name = "Bibata-Modern-Classic";
    size = 24;
  };

  hm.gtk = {
    enable = true;

    theme = {
      name = "adw-gtk3-dark";
      package = pkgs.adw-gtk3;
    };

    gtk4.theme = null;
    colorScheme = "dark";

    iconTheme = {
      package = pkgs.adwaita-icon-theme;
      name = "Adwaita";
    };

    gtk3.extraCss = "@import url(\"noctalia.css\");";
    gtk4.extraCss = "@import url(\"noctalia.css\");";
  };
}
