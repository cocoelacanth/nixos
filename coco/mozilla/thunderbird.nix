{ ... }:

{
  programs.thunderbird = {
    enable = true;
    languagePacks = [ "en-CA" ];
    policies = {
      DisableTelemetry = true;
      ExtensionSettings = {
        "tbsync@jobisoft.de" = {
          installation_mode = "normal_installed";
        };
        "eas4tbsync@jobisoft.de" = {
          installation_mode = "normal_installed";
        };
      };
      SearchEngines = {
        Default = "DuckDuckGo";
        Remove = [
          "Bing"
        ];
      };
    };
    profiles."default" = {
      isDefault = true;
    };
    settings = {
      "privacy.donottrackheader.enabled" = true;
      "mail.threadpane.listview" = 1;
      "mail.pane_config.dynamic" = 0;
    };
  };
}

