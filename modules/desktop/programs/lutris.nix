{ config, pkgs, ... }: {
  hm.programs.lutris = {
    enable = true;
    winePackages = with pkgs; [ wineWow64Packages.full proton-ge-bin ];
    defaultWinePackage = pkgs.proton-ge-bin;
    steamPackage = config.programs.steam.package;
  };
}
