{  ... }:
let
  myKeys = [ "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIMhWjB6iM36JEuMGKfcr/qLf3zTUJxuwmaE2tkOIPL9U openpgp:0x571A393A" ];
in {
  services.openssh = {
    enable = true;
    openFirewall = false;
    authorizedKeysInHomedir = false;
  };

  users.users.cylenia.openssh.authorizedKeys.keys = myKeys;
  users.users.root.openssh.authorizedKeys.keys = myKeys;
}
