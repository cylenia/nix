{ pkgs, inputs, ... }: {
  hm.programs.firefox = {
    enable = true;
    languagePacks = [ "en-GB" ];
    policies = {
      Cookies = {
        Allow = [
          "https://github.com"
          "https://fluxer.com"
          "https://fluxer.app"
        ];
      };
    };
    profiles.default = {
      id = 0;
      isDefault = true;
      name = "default";
      extensions = {
        force = true;
        packages = with inputs.firefox-addons.packages.${pkgs.stdenv.hostPlatform.system}; [
          bitwarden
          ublock-origin
          catppuccin-mocha-mauve
        ];
      };
      settings."extensions.activeThemeID" = "{76aabc99-c1a8-4c1e-832b-d4f2941d5a7a}"; # catpuccin-mocha-mauve
      search = {
        force = true;
        default = "brave";
        engines = {
          bing.metaData.hidden = true;
          perplexity.metaData.hidden = true;
          ebay.metaData.hidden = true;
          google.metaData.hidden = true;
          ddg.metaData.hidden = true;
          wikipedia.metadata.hidden = true;

          degoog = {
            name = "Degoog";
            urls = [{ template = "https://search.cylenia.dev/search?q={searchTerms}"; }];
            iconMapObj."16" = "https://search.cylenia.dev/favicon.ico";
            definedAliases = [ "@deg" ];
          };

          brave = {
            name = "Brave";
            urls = [{ template = "https://search.brave.com/search?q={searchTerms}"; }];
            iconMapObj."16" = "https://search.brave.com/favicon.ico";
            definedAliases = [ "@brv" ];
          };
        };
      };
    };
  };
}
