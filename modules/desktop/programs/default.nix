{ pkgs, ... }: {
  imports = [
    ./git.nix
    ./gpg.nix
    ./ssh.nix
    ./helix.nix
    ./kitty.nix
    ./neomutt.nix
    ./fastfetch.nix
    ./tealdeer.nix
    ./firefox.nix
    ./senpai.nix
    ./libreoffice.nix
    ./direnv.nix
    ./steam.nix
  ];
  
  environment.systemPackages = with pkgs; [
    xdg-user-dirs
    sops
  ];

  hm.home.packages = with pkgs; [
    libqalculate # Probably no config necessary?
    bluetui
    fluxer-canary # Config is not nix
    fjordlauncher # Config is not nix
    gamescope
    netcat-openbsd
    android-tools
    pulsemixer
    # Swap one of the following two out eventually!
    nocturne # Config is not nix
    gelly # Config is not nix
    unar
    file
    xxd
    jq
  ];
}
