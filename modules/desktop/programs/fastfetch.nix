{ inputs, ... }: {
  hm.programs.fastfetch = {
    enable = true;
    settings = {
      logo = {
        type = "file";
        source = "~/.config/fastfetch/logo.txt";
      };
      display = {
        separator = " ";
        key.width = 8;
      };
      modules = [
        {
          type = "break";
        }
        {
          type = "title";
        }
        {
          type = "separator";
        }
        {
          type = "cpu";
          key = "cpu";
        }
        {
          type = "gpu";
          key = "gpu";
        }
        {
          type = "memory";
          key = "memory";
        }
        {
          type = "disk";
          key = "disk";
        }
        {
          type = "os";
          key = "distro";
        }
        {
          type = "kernel";
          key = "kernel";
        }
        {
          type = "shell";
          key = "shell";
        }
        {
          type = "wm";
          key = "wm";
        }
        {
          type = "command";
          key = "age";
          text = "birth_install=$(stat -c %W /); current=$(date +%s); time_progression=$((current - birth_install)); days_difference=$((time_progression / 86400)); echo $days_difference days";
        }
        {
          type = "uptime";
          key = "uptime";
        }
      ];
    };
  };

  hm.home.file.noctalia_avatar = {
    source = inputs.self + /assets/logo.txt;
    target = ".config/fastfetch/logo.txt";
  };

}
