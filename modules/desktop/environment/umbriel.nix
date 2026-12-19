{ lib, pkgs, isLaptop, ... }: {
  environment.systemPackages = [ pkgs.xwayland-satellite ];
  programs.umbriel.enable = true;

  hm.programs.umbriel = {
    enable = true;

    settings = {
      include.optional.files = [ "noctalia.toml" ];
    
      general = {
        autostart = [ "noctalia" ];
        xwayland = true;
        show_cheatsheet = false;
        focus_on_activate = false;
        honor_restored_maximize = false;
      };
    
      environment.QT_QPA_PLATFORMTHEME = "qt6ct";

      workspaces = {
        back_and_forth = false;
        empty_above = true;
      };

      appearance = {
        prefer_no_csd = true;
        border_width = 2;
        outer_border_width = 0;
        corner_radius = 15;
        drag_opacity = 0.8;

        blur = {
          enabled = true;
          optimized = true;
          passes = 3;
          radius = 3;
          noise = 0.02;
          brightness = 0.9;
          contrast = 0.9;
          saturation = 1.1;
        };
      };

      layout = {
        mode = "scrolling";
        gap = 8;
        extent_presets = [ 0.25 0.5 0.75 ];
        new_exits_fullscreen = [];

        struts = {
          left = 0;
          right = 0;
          top = 0;
          bottom = 0;
        };

        scrolling = {
          default_extent_fraction = 0.5;
          center_underfull_strip = true;
          center_focused = "never";
        };

        master = {
          position = "left";
          default_width_fraction = 0.6;
          new_on_top = true;
          new_becomes_master = false;
        };
      };

      overview = {
        zoom = 0.5;
        scroll_factor_horizontal = 1.0;
        scroll_factor_vertical = 1.0;
        background_blur = true;
        workspace_wallpaper = true;
      };

      input = {
        middle_click_paste = false;
        window_drag_toggle = "none";

        keyboard = {
          repeat_rate = 25;
          repeat_delay = 600;
          numlock_toggle = true;
          track_layout = "global";
        };

        mouse = {
          sensitivity = 0.0;
        };

        cursor = {
          hardware_cursor = true;
          follows_focus = false;
          hide_when_typing = false;
          hide_timeout_ms = 0;
        };

        focus.follows_mouse = "off";
      };

      keybinds = {
        "Mod+T" = "spawn kitty";
        "Mod+S" = "spawn noctalia msg screenshot-region";
        "Mod+D" = "spawn noctalia msg panel-toggle launcher";
        "Mod+V" = "spawn noctalia msg panel-toggle clipboard";

        "Mod+Q" = "window-close";
        "Mod+Left" = "window-focus-left";
        "Mod+Down" = "window-focus-down";
        "Mod+Up" = "window-focus-up";
        "Mod+Right" = "window-focus-right";
        "Mod+Shift+Left" = "column-move-left";
        "Mod+Shift+Down" = "window-move-down";
        "Mod+Shift+Up" = "window-move-up";
        "Mod+Shift+Right" = "column-move-right";
        "Mod+Shift+T" = "window-toggle-floating";

        "Mod+Tab" = { action = "overview-toggle"; repeat = false; };

        "Mod+Escape" = "session-quit";
        "Mod+F" = "window-toggle-maximize";
        "Mod+Shift+F" = "window-toggle-fullscreen";
        "Mod+R" = "window-cycle-primary-extent";
        "Mod+Comma" = "window-consume-left";
        "Mod+Period" = "window-consume-right";

        "Mod+1" = "workspace-switch --index 1";
        "Mod+2" = "workspace-switch --index 2";
        "Mod+3" = "workspace-switch --index 3";
        "Mod+4" = "workspace-switch --index 4";
        "Mod+5" = "workspace-switch --index 5";
        "Mod+6" = "workspace-switch --index 6";
        "Mod+7" = "workspace-switch --index 7";
        "Mod+8" = "workspace-switch --index 8";
        "Mod+9" = "workspace-switch --index 9";
        "Mod+Shift+1" = "window-move-to-workspace --index 1";
        "Mod+Shift+2" = "window-move-to-workspace --index 2";
        "Mod+Shift+3" = "window-move-to-workspace --index 3";
        "Mod+Shift+4" = "window-move-to-workspace --index 4";
        "Mod+Shift+5" = "window-move-to-workspace --index 5";
        "Mod+Shift+6" = "window-move-to-workspace --index 6";
        "Mod+Shift+7" = "window-move-to-workspace --index 7";
        "Mod+Shift+8" = "window-move-to-workspace --index 8";
        "Mod+Shift+9" = "window-move-to-workspace --index 9";

        "Mod+Page_Up" = "workspace-previous";
        "Mod+Page_Down" = "workspace-next";
        "Mod+Shift+Page_Up" = "window-move-to-workspace-previous";
        "Mod+Shift+Page_Down" = "window-move-to-workspace-next";
        "Mod+Ctrl+T" = "workspace-set-layout toggle";
      } // lib.optionalAttrs isLaptop {
        "XF86MonBrightnessUp" = "spawn noctalia msg brightness-up";
        "XF86MonBrightnessDown" = "spawn noctalia msg brightness-down";
      };

      window_rule = [
        {
          blur = true;
          blur_optimized = false;
        }
        {
          match.app_id = "^dev.noctalia.UmbrielSharePicker$";
          default_floating = true;
          default_floating_size_px = { width = 800; height = 600; };
        }
        {
          match.title = "^(Picture-in-Picture|Picture in picture)$";
          default_floating = true;
          default_maximize = false;
          default_position = { x = 30; y = 30; anchor = "bottom_right"; };
        }
        {
          match.title = "^notificationtoasts_.+_desktop";
          default_position = { x = 0; y = 0; anchor = "bottom_right"; };
          default_focused = false;
          default_pinned = true;
        }
        {
          match.is_alone = true;
          default_maximize = true;
        }
      ];

      layer_rule = [{
        match.namespace = "^noctalia-(bar-[^\"]+|notification|dock|panel|attached-panel|osd|desktop-widget-[\"]*)$";
        blur = true;
        blur_ignore_alpha = 0.5;
        blur_popups = true;
        blur_optimized = true;
      }];

      animation = {
        enabled = true;
        duration_ms = 250;
        curve = "easeout";

        windows_in = {
          enabled = true;
          curve = "easeout";
          style = "popin";
        };

        windows_out = {
          enabled = true;
          curve = "easeout";
          style = "fade";
        };

        windows_move = {
          enabled = true;
          curve = "snappy";
        };

        workspaces = {
          enabled = true;
          curve = "easeout";
        };

        overview = {
          enabled = true;
          curve = "easeout";
          workspace_curve = "spring:1,1000";
        };

        scratchpad = {
          enabled = true;
          curve = "easeout";
          dim = 0.5;
        };

        border = {
          enabled = false;
          duration_ms = 250;
          curve = "easeout";
        };

        dim_unfocused = {
          enabled = false;
          duration_ms = 250;
          curve = "easeout";
          dim = 0.0;
        };

        layers = {
          enabled = false;
          duration_ms = 250;
          curve = "easeout";
        };
      };
    };
  };
}
