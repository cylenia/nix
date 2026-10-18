{ ... }: {
  hm.programs.fastfetch = {
    enable = true;
    settings = {
      display ={
        separator = " -> ";
      };
      modules = [
        {
          type = "break";
        }
        {
          type = "cpu";
          key = "  CPU";
        }
        {
          type = "gpu";
          key = "  GPU";
        }
        {
          type = "memory";
          key = "  RAM";
        }
        {
          type = "disk";
          key = "  DISK";
        }
        {
          type = "os";
          key = "  OS";
        }
        {
          type = "kernel";
          key = "  KRNL";
        }
        {
          type = "shell";
          key = "  SH";
        }
        {
          type = "wm";
          key = "  WM";
        }
        {
          type = "command";
          key = "  AGE";
          text = "birth_install=$(stat -c %W /); current=$(date +%s); time_progression=$((current - birth_install)); days_difference=$((time_progression / 86400)); echo $days_difference days";
        }
        {
          type = "uptime";
          key = "  UP";
        }
      ];
    };
  };
}
