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
      ];
      hostname = {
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
      nix_shell = {
        format = "[via $symbol$state]($style) ";
        style = "bold blue";
        symbol = "nix-shell ";
      };
      character = {
        success_symbol = "[$](bold white)";
        error_symbol = "[$](bold white)";
        vimcmd_symbol = "[$](bold white)";
        vimcmd_replace_one_symbol = "[$](bold white)";
        vimcmd_replace_symbol = "[$](bold white)";
        vimcmd_visual_symbol = "[$](bold white)";
      };
    };
  };
}
