{ ... }: {
  hm.programs.git = {
    enable = true;
    signing = {
      format = "openpgp";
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
