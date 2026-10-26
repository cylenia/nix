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
    ./libreoffice.nix
    ./direnv.nix
    ./steam.nix
  ];
  
  environment.systemPackages = with pkgs; [
    xdg-user-dirs
    sops
  ];

  hm.home.packages = with pkgs; [
    feishin
    qbittorrent
    libqalculate
    bluetui
    vesktop
    fluxer-canary
    gamescope
    netcat-openbsd
    android-tools
    pulsemixer
    p7zip-rar
    unar
    file
    xxd
    jq
  ];
}
