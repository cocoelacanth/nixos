{ pkgs, ... }:

[
  {
    alignment = "center";
    floating = false;
    height = 34;
    hiding = "none";
    lengthMode = "fill";
    location = "bottom";
    opacity = "adaptive";
    screen = "all";
    widgets = [
      {
        name = "org.kde.plasma.kickoff";
        config = {
          General = {
            icon = "nix-snowflake";
          };
        };
      }
      {
        name = "org.kde.plasma.quicklaunch";
        config = {
          General = {
            launcherUrls = with pkgs; [
              "file://${firefox}/share/applications/firefox.desktop"
              "file://${kdePackages.dolphin}/share/applications/org.kde.dolphin.desktop"
              "file://${kdePackages.discover}/share/applications/org.kde.discover.desktop"
              "file://${tidal-hifi}/share/applications/tidal-hifi.desktop"
              "file://${kdePackages.konsole}/share/applications/org.kde.konsole.desktop"
            ];
          };
        };
      }
      "org.kde.plasma.pager"
      {
        name = "org.kde.plasma.taskmanager";
        config = {
          General = {
            groupPopups = false;
            groupingStrategy = 1;
            sortingStrategy = 1;
            highlightWindows = true;
            launchers = [];
          };
        };
      }
      "org.kde.plasma.marginsseparator"
      "org.kde.plasma.systemtray"
      "org.kde.plasma.marginsseparator"
      "org.kde.plasma.digitalclock"
      {
        name = "org.kde.plasma.minimizeall";
        config = {
          Shortcuts = {
            global = "Meta+D";
          };
        };
      }
    ];
  }
]
