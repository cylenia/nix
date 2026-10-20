{ pkgs, ... }: {
  imports = [
    ./git.nix
    ./ssh.nix
    ./helix.nix
    ./kitty.nix
    ./neomutt.nix
    ./fastfetch.nix
    ./librewolf.nix
    ./firefox.nix
    ./steam.nix
  ];
  
  environment.systemPackages = with pkgs; [
    gamescope
    file
    netcat-openbsd
    android-tools
    prismlauncher
    xdg-user-dirs
    p7zip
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
