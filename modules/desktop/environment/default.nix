{ pkgs, ... }: {
  imports = [
    ./clipboard.nix
    ./greetd.nix
    ./kitty.nix
    ./umbriel.nix
    ./fuzzel.nix
    ./noctalia.nix
  ];

  environment.systemPackages = [ pkgs.nerd-fonts.hack ];

  hm.home.pointerCursor = {
    gtk.enable = true;
    package = pkgs.bibata-cursors;
    name = "Bibata-Modern-Classic";
    size = 24;
  };

  hm.gtk = {
    enable = true;

    iconTheme = {
      package = pkgs.adwaita-icon-theme;
      name = "Adwaita";
    };
  };
}
