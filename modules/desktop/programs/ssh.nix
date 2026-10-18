{ ... }: {
  hm.programs.ssh = {
    enable = true;
    enableDefaultConfig = false;
    matchBlocks = {
      dora = {
        hostname = "203.57.114.227"; # for some cheeky motherfucker thats snooping, this is NOT my home IP, this is my edge node. it's public via DNS anyway :p
        user = "root";
        port = 2267;
      };
      "*" = {
        setEnv.TERM = "xterm-256color";
      };
    };
  };
}
