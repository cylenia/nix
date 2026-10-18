{ lib, ... }: {
  hm.home.shell.enableBashIntegration = true;

  hm.programs.bash = {
    enable = true;
    enableCompletion = true;
    shellAliases = {
      nrs = "sudo nixos-rebuild switch --flake /home/cylenia/nixos";
      nr = "sudo nixos-rebuild --flake /home/cylenia/nixos";
    };
  };

  hm.programs.starship = {
    enable = true;
    enableBashIntegration = true;
    settings = {
      add_newline = false;
      format = lib.concatStrings [
        "$directory"
        "$nix_shell"
        "[>](bold #cba6f7)"
        " "
      ];
      directory = {
        style = "bold #cba6f7";
        truncate_to_repo = false;
        truncation_length = 1337;
        read_only = " *RO*";
      };
      nix_shell = {
        format = "[via $symbol$state]($style) ";
        style = "bold #cba6f7";
        symbol = "nix-shell ";
      };
    };
  };
}
