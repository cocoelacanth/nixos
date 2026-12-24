{ pkgs, ... }:

{
  imports = [
    ./konsole.nix
  ];

  programs.plasma = {
    enable = true;
    fonts.fixedWidth = {
      family = "JetBrainsMonoNL NF Mono";
      pointSize = 11;
    };
    panels = import ./panels.nix { inherit pkgs; };
    workspace = {
      lookAndFeel = "org.kde.breezedark.desktop";
    };
    kwin = {
      nightLight = {
        enable = true;
        mode = "automatic";
      };
      titlebarButtons = {
        left = [
          "more-window-actions"
          "on-all-desktops"
          "hide-from-screencast"
          "keep-above-windows"
        ];
        right= [
          "help"
          "minimize"
          "maximize"
          "close"
        ];
      };
    };
    shortcuts.kwin."Show Desktop" = []; 
    configFile = {
      dolphinrc = {
        MainWindow.MenuBar = "Enabled";
      };
      kwinrc = {
        "Effect-overview".BorderActivate = 9;
      };
    };
    window-rules = [
      {
        description = "Firefox PIP in front";
        match = {
          window-class = {
            value = "firefox";
            type = "exact";
            match-whole = false;
          };
          title = {
            value = "Picture-in-Picture";
            type = "exact";
          };
        };
        apply = {
          above = {
            value = true;
            apply = "initially";
          };
        };
      }
    ];
  };
}
