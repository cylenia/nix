{ ... }: {
  hm.programs.ssh = {
    enable = true;
    enableDefaultConfig = false;
    settings = {
      jack = {
        HostName = "10.0.1.200";
        User = "cylenia";
        Port = 22;
      };
      dora = {
        HostName = "203.57.114.227"; # for some cheeky motherfucker thats snooping, this is NOT my home IP, this is my edge node. it's public via DNS anyway :p
        User = "root";
        Port = 2267;
      };
      "Host *" = {
        SetEnv.TERM = "xterm-256color";
      };
    };
  };
}
