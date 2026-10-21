{ inputs, pkgs, ... }: let
  lock-false = {
    Value = false;
    Status = "locked";
  };
  lock-true = {
    Value = true;
    Status = "locked";
  };
in {
  hm.programs.firefox = {
    enable = true;
    languagePacks = [ "en-US" ];
    package = pkgs.wrapFirefox pkgs.firefox-unwrapped {
      extraPolicies = {
        DisableTelemetry = true;
        DisableFirefoxStudies = true;
        AutofillAddressEnabled = false;
        AutofillCreditCardEnabled = false;
        DisableFormHistory = true;
        OfferToSaveLogins = false;
        PasswordManagerEnabled = false;
        PrintingEnabled = false;
        GoToIntranetSiteForSingleWordEntryInAddressBar = true;
        IPProtectionAvailable = false;
        NewTabPage = true;
        NoDefaultBookmarks = true;
        ShowHomeButton = false;
        PromptForDownloadLocation = false;
        Sync = {
          Enabled = false;
          Locked = true;
        };
        UserMessages = {
          ExtensionRecommendations = false;
          FeatureRecommendations = false;
          UrlbarInterventions = false;
          SkipOnboarding = false;
          MoreFromMozilla = false;
          FirefoxLabs = false;
          Locked = true;
        };
        Homepage = {
          Locked = true;
          StartPage = "homepage";
          URL = "about:home";
        };
        GenerativeAI = {
          Enabled = false;
          Locked = true;
        };
        SearchSuggestEnabled = false;
        FirefoxHome = {
          Locked = true;
          Search = true;
          TopSites = false;
          SponsoredTopSites = false;
          Highlights = false;
          Pocket = false;
          Stories = false;
          SponsoredPocket = false;
          SponsoredStories = false;
          Snippets = false;
          Widgets = {
            Enabled = false;
          };
        };
        FirefoxSuggest = {
          WebSuggestions = false;
          Locked = true;
        };
        EnableTrackingProtection = {
          Value = true;
          Locked = true;
          Category = "strict";
          BaselineExceptions = true;
        };
        Proxy = {
          Mode = "autoConfig";
          Locked = true;
          AutoConfigURL = "file:///home/cylenia/.proxies.js";
        };
        Certificates = {
          Install = [
            "/home/cylenia/.proxies.js"
          ];
        };
        ClearOnShutdown = {
          BrowsingHistoryAndDownloads = true;
          CookiesAndStorage = true;
          Cache = true;
          FormData = true;
          Exceptions = [
            "https://github.com"
            "https://youtube.com"
            "https://jellyfin.home.arpa"
          ];
        };
        PrivateBrowsingModeAvailability = 1;
        DisableFirefoxAccounts = true;
        DisableAccounts = true;
        DisableFirefoxScreenshots = true;
        OverrideFirstRunPage = "";
        OverridePostUpdatePage = "";
        DontCheckDefaultBrowser = true;
        DisplayBookmarksToolbar = "never";
        DisplayMenuBar = "default-off";
        SearchBar = "unified";
        SearchEngines = {
          PreventInstalls = true;
          Default = "Brave";
          Remove = [
            "Bing"
            "Perplexity"
            "eBay"
            "Google"
            "DuckDuckGo"
            "Wikipedia (en)"
          ];
          Add = [
            {
              Name = "Brave";
              URLTemplate = "https://search.brave.com/search?q={searchTerms}";
              Method = "GET";
              IconURL = "https://search.brave.com/favicon.ico";
              Alias = "@brv";
            }
            {
              Name = "Degoog";
              URLTemplate = "https://search.cylenia.dev/search?q={searchTerms}";
              Method = "GET";
              IconURL = "https://search.cylenia.dev/favicon.ico";
              Alias = "@deg";
            }
          ];
        };

        ExtensionSettings = {
          "*".installation_mode = "blocked";
          "*".blocked_install_message = "Add extensions in the OS configuration, buddy.";
        };

        Preferences = {
          "extensions.screenshots.disabled" = lock-true;
          "extensions.update.enabled" = lock-false;
          "extensions.webcompat.enable_picture_in_picture_overrides" = lock-true;
          "extensions.webcompat.enable_shims" = lock-true;
          "extensions.webcompat.perform_injections" = lock-true;
          "extensions.webcompat.perform_ua_overrides" = lock-true;
          "extensions.getAddons.showPane" = lock-false;
          "extensions.htmlaboutaddons.recommendations.enabled" = lock-false;
          "browser.aboutConfig.showWarning" = lock-false;
          "browser.contentblocking.category" = { Value = "strict"; Status = "locked"; };
          "browser.tabs.inTitlebar" = { Value = 0; Status = "locked"; };
          "browser.safebrowsing.downloads.remote.block_potentially_unwanted" = lock-false;
          "browser.safebrowsing.downloads.remote.block_uncommon" = lock-false;
          "browser.safebrowsing.downloads.remote.enabled" = lock-false;
          # "browser.uiCustomization.state" = { Value = "{\"placements\":{\"widget-overflow-fixed-list\":[],\"unified-extensions-area\":[\"_446900e4-71c2-419f-a6a7-df9c091e268b_-browser-action\",\"pywalfox_frewacom_org-browser-action\"],\"nav-bar\":[\"sidebar-button\",\"back-button\",\"forward-button\",\"stop-reload-button\",\"vertical-spacer\",\"urlbar-container\",\"downloads-button\",\"fxa-toolbar-menu-button\",\"reset-pbm-toolbar-button\",\"unified-extensions-button\",\"ublock0_raymondhill_net-browser-action\",\"smartwindow-group-tabs-button\",\"ai-window-toggle\"],\"toolbar-menubar\":[\"menubar-items\"],\"TabsToolbar\":[],\"vertical-tabs\":[\"tabbrowser-tabs\"],\"PersonalToolbar\":[\"personal-bookmarks\"]},\"seen\":[\"reset-pbm-toolbar-button\",\"developer-button\",\"screenshot-button\",\"ublock0_raymondhill_net-browser-action\",\"pywalfox_frewacom_org-browser-action\",\"_446900e4-71c2-419f-a6a7-df9c091e268b_-browser-action\"],\"dirtyAreaCache\":[\"nav-bar\",\"TabsToolbar\",\"vertical-tabs\",\"toolbar-menubar\",\"PersonalToolbar\",\"unified-extensions-area\"],\"currentVersion\":28,\"newElementCount\":6}"; Status = "locked"; };
          "geo.provider.use_gpsd" = lock-false;
          "geo.provider.use_geoclue" = lock-false;
          "network.connectivity-service.enabled" = lock-false;
          "privacy.fingerprintingProtection" = lock-true;
          "privacy.globalprivacycontrol.enabled" = lock-false;
          "privacy.query_stripping.enabled" = lock-true;
          "privacy.donottrackheader.enabled" = lock-false;
          "sidebar.main.tools" = { Value = "bookmarks"; Status = "locked"; };
          "sidebar.verticalTabs" = lock-true;
          "signon.rememberSignons" = lock-false;
        };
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
          unpaywall
          pywalfox
          i-dont-care-about-cookies
        ];
      };
    };
  };

  hm.home.file.caddy_root_ca = {
    source = ../../../assets/caddy_root.crt;
    target = ".caddy_root.crt";
  };

  hm.home.file.proxies_pac = {
    text = ''
      function FindProxyForURL(url, host) {
        if (shExpMatch(host, "*.i2p"))
          return "SOCKS5 10.0.1.104:4447";
        if (shExpMatch(host, "*.onion"))
          return "SOCKS5 10.0.1.106:4448";
        return "DIRECT";
      }
    '';
    target = ".proxies.js";
  };
}
