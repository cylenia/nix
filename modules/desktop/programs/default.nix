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
    libqalculate
    bluetui
    fluxer-canary
    fjordlauncher
    gamescope
    netcat-openbsd
    android-tools
    pulsemixer
    p7zip-rar
    tenacity
    unar
    file
    xxd
    jq
  ];
}
