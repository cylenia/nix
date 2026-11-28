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
    ./steam.nix
    ./lutris.nix
  ];
  
  environment.systemPackages = with pkgs; [
    xdg-user-dirs
    distrobox
    sops
  ];

  # TODO: Iron out all the below comments
  hm.home.packages = with pkgs; [
    libqalculate # Probably no config necessary
    tenacity # Probably no config necessary
    bluetui
    fluxer-canary # Config is not nix, unthemed
    vesktop # Config is nox nix, unthemed
    fjordlauncher # Config is not nix
    qbittorrent # Config is not nix
    blockbench # Config is not nix, unthemed
    obs-studio # Config is not nix, unthemed
    onelauncher # Config is not nix, unthemed
    gamescope
    netcat-openbsd
    android-tools
    pulsemixer
    libarchive # bsdtar
    dig # alias to BIND, for clarity
    ipinfo
    file
    xxd
    jq
  ];

  virtualisation.podman = {
    enable = true;
    dockerCompat = true;
  };
}
