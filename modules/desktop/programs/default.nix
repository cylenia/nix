{ inputs, isLaptop, pkgs, ... }: {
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
    qbittorrent # Config is not nix
    blockbench # Config is not nix, unthemed
    obs-studio # Config is not nix, unthemed
    gamescope
    netcat-openbsd
    android-tools
    libarchive # bsdtar
    gimp
    inputs.ferrosonic.packages.${pkgs.stdenv.hostPlatform.system}.default
    cava
    mpv
    dig # alias to BIND, for clarity
    ipinfo
    file
    xxd
    jq
  ] ++ lib.optionals (!isLaptop) [
    inputs.pengvin.packages.${pkgs.stdenv.hostPlatform.system}.pengvin # Config is not nix
    fjordlauncher # Config is not nix
  ];

  virtualisation.podman = {
    enable = true;
    dockerCompat = true;
  };
}
