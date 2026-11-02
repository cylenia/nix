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
            "/home/cylenia/.caddy_root.crt"
          ];
        };
        ClearOnShutdown = {
          BrowsingHistoryAndDownloads = true;
          CookiesAndStorage = true;
          Cache = true;
          FormData = true;
          Exceptions = [
            "https://github.com"
            "https://codeberg.org"
            "https://youtube.com"
            "https://jellyfin.home.arpa"
            "https://git.cylenia.dev"
            "https://music.cylenia.dev"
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
              IconURL = "https://cdn.search.brave.com/serp/v1/static/brand/485e776417f2e9ec174e1957e39079fcd5dd676e267c17de7d3377d2adfe6618-favicon.svg";
              Alias = "@brv";
            }
            {
              Name = "Nix Options";
              URLTemplate = "https://search.nixos.org/options?channel=unstable&query={searchTerms}";
              Method = "GET";
              IconURL = "https://search.nixos.org/images/nixos-logomark-default-gradient-none.svg";
              Alias = "@nxo";
            }
            {
              Name = "Nix Packages";
              URLTemplate = "https://search.nixos.org/packages?channel=unstable&query={searchTerms}";
              Method = "GET";
              IconURL = "https://search.nixos.org/images/nixos-logomark-default-gradient-none.svg";
              Alias = "@nxp";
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
          "layout.css.prefers-color-scheme.content-override" = { Value = 0; Status = "locked"; };
          "browser.contentblocking.category" = { Value = "strict"; Status = "locked"; };
          "browser.tabs.inTitlebar" = { Value = 0; Status = "locked"; };
          "browser.safebrowsing.downloads.remote.block_potentially_unwanted" = lock-false;
          "browser.safebrowsing.downloads.remote.block_uncommon" = lock-false;
          "browser.safebrowsing.downloads.remote.enabled" = lock-false;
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
      bookmarks = {
        force = true;
        settings = [
          {
            name = "YouTube";
            url = "https://www.youtube.com";
          }
          {
            name = "Indeed";
            url = "https://au.indeed.com";
          }
          {
            name = "Inbox";
            url = "https://inbox.purelymail.com";
          }
          {
            name = "NixOS Wiki";
            url = "https://wiki.nixos.org";
          }
          {
            name = "Servarr Wiki";
            url = "https://wiki.servarr.com";
          }
          {
            name = "Navidrome";
            url = "https://music.cylenia.dev";
          }
        ];
      };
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
    source = inputs.self + /assets/caddy_root.crt;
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
