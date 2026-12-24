{ pkgs, ... }:

{
  fonts = {
    packages = with pkgs; [
      # emoji
      twitter-color-emoji

      # monospace
      nerd-fonts.jetbrains-mono

      # serif

      # sans-serif
      (noto-fonts.override {
        variants = [
          "NotoSans"
          "NotoSansMono"
          "NotoSansSymbols"
          "NotoSerif"
          "NotoSerifDisplay"
          "NotoMusic"
        ];
      })
    ];

    fontDir.enable = true;

    fontconfig = {
      enable = true;
      defaultFonts = {
        emoji = [ "Twitter Color Emoji" ];
        monospace = [ "JetBrainsMonoNL Nerd Font Mono" ];
      };
    };
  };

  services.desktopManager.plasma6 = {
    notoPackage = pkgs.emptyDirectory;
  };
}
