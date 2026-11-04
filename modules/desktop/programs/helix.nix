{ pkgs, ... }: {
  hm.programs.helix = {
    enable = true;
    defaultEditor = true;
    extraPackages = with pkgs; [
      marksman                     # markdown
      nixd                         # nix 
      kotlin-language-server       # kotlin
      ruff                         # python
      gopls                        # go
      typescript-language-server   # js/ts
      rust-analyzer                # rust
      jdtls                        # java
      zls                          # zig
      lua-language-server          # lua
      vscode-css-languageserver    # css
      superhtml                    # html
      bash-language-server         # bash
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
