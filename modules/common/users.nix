{ pkgs, ... }: {
  users = {
    mutableUsers = false;
    users.cylenia = {
      isNormalUser = true;
      description = "Cylenia";
      shell = pkgs.bash;
      extraGroups = [ "networkmanager" "wheel" ];
      hashedPassword = "$y$j9T$l4HGvR9QSvDxphthIBG8B0$8npU6CHI9B5veLdsIxWBZ7h/jW2fUCTqjG6asfMbDt8";
    };
    users.root = {
      hashedPassword = "$y$j9T$l4HGvR9QSvDxphthIBG8B0$8npU6CHI9B5veLdsIxWBZ7h/jW2fUCTqjG6asfMbDt8";
    };
  };
}
