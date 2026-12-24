{ ... }:

{
  programs.konsole = {
    enable = true;
    defaultProfile = "coco";
    profiles = {
      "coco" = {
        font.name = "JetBrainsMonoNL NF Mono";
        font.size = 11;
        extraConfig = {
          General = {
            TerminalColumns = 130;
            TerminalRows = 36;
          };
        };
      };
    };
    extraConfig = {
      KonsoleWindow = {
        RememberWindowSize = false;
      };
    };
  };
}
