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
    libqalculate
    tenacity
    bluetui
    fluxer-canary-bin # Config is not nix, unthemed
    vesktop # Config is nox nix, unthemed
    fjordlauncher # Config is not nix
    qbittorrent # Config is not nix
    blockbench # Config is not nix, unthemed
    obs-studio # Config is not nix, unthemed
    godot # Config is not nix, unthemed
    intellij-idea # Config is not nix, unthemed
    gimp # Config is not nix, unthemed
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
