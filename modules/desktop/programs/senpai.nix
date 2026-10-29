{ config, ... }: {
  sops.secrets.soju_password.owner = "cylenia";
  hm.programs.senpai = {
    enable = true;
    config = {
      address = "ircs+insecure://10.0.1.116";
      nickname = "cyllie";
      password-cmd = [ "cat" "${config.sops.secrets.soju_password.path}" ];
    };
  };
}
