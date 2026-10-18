{ pkgs, ... }: {
  services.greetd = {
    enable = true;
    settings = {
      terminal.vt = 1;
      default_session = {
        command = "${pkgs.greetd}/bin/agreety --cmd /bin/sh";
        user = "greeter";
      };
      initial_session = {
        command = "start-umbriel";
        user = "cylenia";
      };
    };
  };
}
