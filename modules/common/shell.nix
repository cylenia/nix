{ lib, ... }: {
  hm.home.shell.enableBashIntegration = true;

  hm.programs.bash = {
    enable = true;
    enableCompletion = true;
  };

  hm.programs.starship = {
    enable = true;
    enableBashIntegration = true;
    settings = {
      add_newline = false;
      format = lib.concatStrings [
        "$hostname"
        "$directory"
        "$nix_shell"
        "$character"
        " "
      ];
      hostname = {
        style = "bold red";
      };
      directory = {
        style = "bold green";
        truncate_to_repo = false;
        truncation_length = 1337;
        read_only = " *RO*";
      };
      nix_shell = {
        format = "[via $symbol$state]($style) ";
        style = "bold blue";
        symbol = "nix-shell ";
      };
      character = {
        style = "bold yellow";
      };
    };
  };
}
