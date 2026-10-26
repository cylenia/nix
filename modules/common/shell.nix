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
        "$character"
      ];
      hostname = {
        format = "[$ssh_symbol$hostname]($style) ";
        ssh_only = false;
        ssh_symbol = "";
        style = "bold purple";
      };
      directory = {
        style = "bold green";
        truncate_to_repo = false;
        truncation_length = 1337;
        read_only = " *RO*";
        read_only_style = "bold red";
      };
      character = {
        success_symbol = "[\\$](bold yellow)";
        error_symbol = "[\\$](bold yellow)";
      };
    };
  };
}
