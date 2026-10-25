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
    gamescope
    file
    netcat-openbsd
    android-tools
    prismlauncher
    xdg-user-dirs
    p7zip-rar
    vesktop
    fluxer-canary
    pulsemixer
    bluetui
    sops
    libqalculate
    qbittorrent
    jq
  ];
}
