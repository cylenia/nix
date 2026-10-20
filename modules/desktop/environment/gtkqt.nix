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
  hm.qt = {
    enable = true;
    
    qt5ctSettings = {
      Appearance = {
        color_scheme_path = "/home/cylenia/.config/qt5ct/colors/noctalia.conf";
        custom_palette = true;
        standard_dialogs = "default";
        style = "Fusion";
      };
    };

    qt6ctSettings = {
      Appearance = {
        color_scheme_path = "/home/cylenia/.config/qt6ct/colors/noctalia.conf";
        custom_palette = true;
        standard_dialogs = "default";
        style = "Fusion";
      };
    };
  };

  hm.home.packages = with pkgs; [
    libsForQt5.qt5ct
    kdePackages.qt6ct
  ];
}
