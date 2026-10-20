{ pkgs, ... }: {
  hm.programs.kitty = {
    enable = true;
    shellIntegration.enableBashIntegration = true;
    extraConfig = "include ./themes/noctalia.conf";
    font = {
      name = "Hack Nerd Font Mono";
      package = pkgs.nerd-fonts.hack;
      size = 12;
    };
    settings = {
      single_window_margin_width = 20;
      confirm_os_window_close = 0;
    };
  };
}
