{ config, pkgs, ... }: {
  hm.programs.lutris = {
    enable = true;
    extraPackages = with pkgs; [ mangohud winetricks protontricks gamescope umu-launcher gamemode ];
    protonPackages = with pkgs; [ proton-ge-bin ];
    defaultWinePackage = pkgs.proton-ge-bin;
    steamPackage = config.programs.steam.package;
  };
}
