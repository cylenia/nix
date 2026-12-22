{ inputs, pkgs, ... }: {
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
    fluxer-canary-bin # Config is not nix, unthemed
    vesktop # Config is nox nix, unthemed
    fjordlauncher # Config is not nix
    qbittorrent # Config is not nix
    blockbench # Config is not nix, unthemed
    obs-studio # Config is not nix, unthemed
    gamescope
    netcat-openbsd
    android-tools
    libarchive # bsdtar
    gimp
    inputs.ferrosonic.packages.${pkgs.stdenv.hostPlatform.system}.default
    radicle-node
    cava
    mpv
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
