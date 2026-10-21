{ pkgs, ... }: {
  hm.home.packages = with pkgs; [
    kdePackages.kleopatra
  ];
  
  hm.programs.gpg = {
    enable = true;
    mutableKeys = true;
    mutableTrust = true;
  };
}
