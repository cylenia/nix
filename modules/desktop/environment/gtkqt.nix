{ pkgs, ... }: {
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

  qt.platformTheme = "qt5ct";
  hm.home.packages = with pkgs; [
    qt5ct
    qt6ct
  ];
}
