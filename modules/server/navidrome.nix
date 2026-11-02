{ ... }: {
  boot.supportedFilesystems = [ "nfs" ];
  fileSystems."/mnt/music" = {
    device = "10.0.2.1:/volume1/music";
    fsType = "nfs3";
  };

  services.navidrome = {
    enable = true;
    settings = {
      # TODO: make this a Unix socket once Caddy is infront of everything on the same system
      Address = "0.0.0.0";
      Port = 8081;
      MusicFolder = "/mnt/music";
      DefaultTheme = "Nord";
    };
  };
}
