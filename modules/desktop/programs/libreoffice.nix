{ pkgs, ... }: {
  hm.home.packages = with pkgs; [
    libreoffice-qt
    hunspell
    hunspellDicts.en_AU
    hunspellDicts.en_US
    hyphenDicts.en_AU
    hyphenDicts.en_US
  ];
}
