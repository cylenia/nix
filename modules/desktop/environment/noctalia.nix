{ lib, pkgs, inputs, isLaptop, ... }:
let
  mainDisplay = if isLaptop
    then "eDP-1"
    else "HDMI-A-1";
in {
  fonts.packages = with pkgs; [
    inter
  ];

  hm.programs.noctalia = {
    enable = true;
    settings = {
      audio.colorize_icons = true;

      bar.default = {
        capsule = true;
        margin_ends = 0;
        radius_top_left = 0;
        radius_top_right = 0;
        start = [ "control-center" "bar" "launcher" "wallpaper" "workspaces" "media" ];
        end = [ "tray" "notifications" "clipboard" "network" "bluetooth" "volume" "brightness" ]
          ++ lib.optionals isLaptop [ "battery" ]
          ++ [ "session" ];
      };

      desktop_widgets.enabled = false;
      dock.colorize_icons = true;
      location.address = "Melbourne, Australia";
      lockscreen.transition = [ "fade" ];

      lockscreen_widgets = {
        enabled = false;
        schema_version = 2;
        widget_order = [ "lockscreen-login-box@${mainDisplay}" ];

        grid = {
          cell_size = 16;
          major_interval = 4;
          visible = true;
        };

        widget."lockscreen-login-box@${mainDisplay}" = {
          box_height = 196.0;
          box_width = 810.0;
          cx = 960.0;
          cy = 1018.0;
          output = mainDisplay;
          placement_height = 1200.0;
          placement_width = 1920.0;
          rotation = 0.0;
          type = "login_box";

          settings = {
            background_color = "surface_variant";
            background_opacity = 0.88;
            background_radius = 12.0;
            center_password_text = false;
            input_opacity = 1.0;
            input_radius = 6.0;
            layout = "regular";
            show_caps_lock = true;
            show_keyboard_layout = true;
            show_login_button = true;
            show_media = true;
            show_password_reveal = true;
            show_session_buttons = true;
            show_unlock_hint = true;
            show_weather = true;
          };
        };
      };

      nightlight.enabled = true;
      notification.colorize_icons = true;

      plugins.enabled = [ "noctalia/umbriel-companion" ];

      shell = {
        app_icon_color = "on_surface";
        colorize_icons = true;
        avatar_path = "/home/cylenia/.avatar.jpg";
        clipboard_auto_paste = "off";
        font_family = "Inter";
        greeter_sync.auto_sync = true;
        password_style = "random";
        polkit_agent = true;
        polkit_colorize_icons = true;
        screen_time_colorize_icons = true;
        screen_time_enabled = true;
        show_close_buttons = false;
        time_format = "{:%H:%M:%S}";

        launcher = {
          auto_paste = "off";
          categories = false;
          colorize_icons = true;
          default_view = "all";
          fetch_exchange_rates = false;
          layout = "simple";
          show_app_origin_indicator = false;
          show_session_button = false;
          show_settings_button = false;

          panels.ignored = [ "polkit" "setup-wizard" "launcher" "test" ];
        };

        panel = {
          clipboard_placement = "attached";
          launcher_placement = "attached";
          polkit_placement = "attached";
          wallpaper_show_names = false;
        };

        screenshot = {
          annotate = true;
          directory = "/home/cylenia/media/screenshots";
        };

        session = {
          grid = true;
          grid_columns = 2;

          actions = [
            {
              action = "lock";
              countdown_seconds = 0.0;
              enabled = true;
              shortcut = "1";
              variant = "default";
            }
            {
              action = "logout";
              countdown_seconds = 0.0;
              enabled = true;
              shortcut = "2";
              variant = "default";
            }
            {
              action = "reboot";
              countdown_seconds = 0.0;
              enabled = true;
              shortcut = "3";
              variant = "default";
            }
            {
              action = "shutdown";
              countdown_seconds = 0.0;
              enabled = true;
              shortcut = "4";
              variant = "default";
            }
          ];
        };

        window_switcher.colorize_icons = true;
      };

      theme = {
        builtin = "Rosé Pine";
        community_palette = "Shinonome";
        mode = "dark";
        source = "wallpaper";
        wallpaper_scheme = "m3-tonal-spot";

        templates = {
          builtin_ids = [ "gtk3" "gtk4" "helix" "kcolorscheme" "kitty" "qt" "umbriel" ];
          community_ids = [ "pywalfox" ];
        };
      };

      wallpaper = {
        directory = "~/media/wallpapers";
        transition = [ "fade" ];

        default.path = "/home/cylenia/media/wallpapers/nixos.jpg";
      };

      widget.bar.type = "noctalia/umbriel-companion:bar";
      widget.clock.format = "{:%H:%M:%S}";
    };
  };

  hm.home.file.wallpapers = {
    source = inputs.self + /assets/wallpapers;
    target = "media/wallpapers";
  };

  hm.home.file.noctalia_avatar = {
    source = inputs.self + /assets/avatar.jpg;
    target = ".avatar.jpg";
  };
}
