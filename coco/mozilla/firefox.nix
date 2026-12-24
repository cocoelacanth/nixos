{ pkgs, ... }:

{
  programs.firefox = {
    enable = true;
    languagePacks = [ "en-CA" ];
    nativeMessagingHosts = with pkgs; [
      kdePackages.plasma-browser-integration
      bitwarden-desktop
    ];
    policies = {
      AIControls.Default = {
        Value = "blocked";
        Locked = true;
      };
      DisableTelemetry = true;
      ExtensionSettings = {
        "plasma-browser-integration@kde.org" = {
          installation_mode = "normal_installed";
          default_area = "menupanel";
          private_browsing = true;
        };
        "uBlock0@raymondhill.net" = {
          installation_mode = "normal_installed";
          default_area = "menupanel";
          private_browsing = true;
        };
        "{446900e4-71c2-419f-a6a7-df9c091e268b}" = {
          installation_mode = "normal_installed";
          default_area = "menupanel";
          private_browsing = true;
        };
      };
      FirefoxHome = {
        SponsoredTopSites = false;
        Stories = false;
        Widgets.Enabled = false;
        Locked = true;
      };
      SearchEngines = {
        Default = "DuckDuckGo";
        Add = [
          {
            Name = "Nix Packages";
            URLTemplate = "https://search.nixos.org/packages?query={searchTerms}";
            Method = "GET";
            IconURL = "https://search.nixos.org/images/nixos-logomark-default-gradient-none.svg";
            Alias = "@np";
          }
          {
            Name = "NixOS Wiki";
            URLTemplate = "https://wiki.nixos.org/w/index.php?search={searchTerms}";
            Method = "GET";
            IconURL = "https://wiki.nixos.org/favicon.ico";
            Alias = "@nw";
          }
        ];
        Remove = [
          "Bing"
          "eBay"
          "Perplexity"
        ];
      };
      Preferences = {
        "browser.newtabpage.activity-stream.default.sites" = {
          Value = "";
          Status = "locked";
        };
        "browser.newtabpage.activity-stream.improvesearch.topSiteSearchShortcuts" = {
          Value = false;
          Status = "locked";
        };
        "browser.newtabpage.activity-stream.topSitesRows" = {
          Value = 3;
          Status = "locked";
        };
        "browser.newtabpage.pinned" = {
          Value = builtins.toJSON [
            {
              label = "NixOS";
              url = "https://nixos.org";
            }
            {
              label = "Home Manager Reference";
              url = "https://nix-community.github.io/home-manager/options/home-manager/index.html";
            }
          ];
          Status = "default";
        };

        "browser.toolbars.bookmarks.visibility" = {
          Value = "always";
          Status = "locked";
        };

        "browser.bookmarks.addedImportButton" = {
          Value = true;
          Status = "locked";
        };

        "browser.download.autohideButton" = {
          Value = false;
          Status = "locked";
        };

        "browser.contextual-password-manager.enabled" = {
          Value = false;
          Status = "locked";
        };

        "browser.uiCustomization.state" = {
          Value = builtins.toJSON {
            placements = {
              nav-bar = [
                "sidebar-button"
                "back-button"
                "forward-button"
                "stop-reload-button"
                "home-button"
                "vertical-spacer"
                "urlbar-container"
                "new-tab-button"
                "alltabs-button"
                "customizableui-special-spring2"
                "downloads-button"
                "history-panelmenu"
                "unified-extensions-button"
                "customizableui-special-spring3"
                "reset-pbm-toolbar-button"
                "fxa-toolbar-menu-button"
              ];
              PersonalToolbar = [
                "personal-bookmarks"
                "bookmarks-menu-button"
              ];
            };
            dirtyAreaCache = [
              "nav-bar"
              "PersonalToolbar"
            ];
            newElementCount = 4;
            currentVersion = 28;
          };
          Status = "default";
        };

        "sidebar.verticalTabs" = {
          Value = true;
          Status = "default";
        };
        
        "toolkit.legacyUserProfileCustomizations.stylesheets" = {
          Value = true;
          Status = "locked";
        };
      };
    };
    profiles.default = {
      isDefault = true;
      userChrome = ''
        #nav-bar toolbarspring {
          max-width: 20px !important;
        }
      '';
    };
  };
}
