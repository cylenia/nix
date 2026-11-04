{ pkgs, ... }: {
  hm.programs.helix = {
    enable = true;
    defaultEditor = true;
    extraPackages = with pkgs; [
      marksman                     # markdown
      nixd                         # nix 
      kotlin-language-server       # kotlin
      pyright                      # python
      gopls                        # go
      typescript-language-server   # js/ts
      rust-analyzer                # rust
      clangd                       # c/cxx
      zls                          # zig
      lua-language-server          # lua
      vscode-css-languageserver    # css
      vscode-html-languageserver   # html
      bash-language-server         # bash
      vscode-json-languageserver   # json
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
