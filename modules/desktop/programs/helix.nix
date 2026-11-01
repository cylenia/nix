{ pkgs, ... }: {
  hm.programs.helix = {
    enable = true;
    defaultEditor = true;
    extraPackages = with pkgs; [
      marksman                     # markdown
      nixd                         # nix 
      kotlin-language-server       # kotlin
      gopls                        # go
    ];
    settings.theme = "noctalia";
    languages.language = [
      {
        name = "markdown";
        soft-wrap = {
          enable = true;
          max-wrap = 25;
          wrap-indicator = "↪ ";
        };
      }
      {
        name = "qml";
        indent = {
          tab-width = 2;
          unit = "  ";
        };
      }
    ];
  };
}
