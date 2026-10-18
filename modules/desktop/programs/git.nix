{ ... }: {
  hm.programs.git = {
    enable = true;
    signing = {
      format = "ssh";
      key = "~/.ssh/id_ed25519";
      signByDefault = true;
    };
    settings = {
      user = {
        name = "Cylenia";
        email = "me@cylenia.dev";
      };
    };
  };
}
