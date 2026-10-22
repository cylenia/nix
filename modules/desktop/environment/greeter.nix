{ ... }: {
  services.displayManager.noctalia-greeter = {
    enable = true;
    passwordlessSyncUsers = [ "cylenia" ];
  };
}
