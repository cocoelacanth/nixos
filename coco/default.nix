{ pkgs, ... }:

{
  users.users.coco = {
    isNormalUser = true;
    description = "Coco";
    extraGroups = [ "networkmanager" "wheel" ];
  };

  home-manager.users.coco = {
    imports = [
      ./mozilla
      ./oh-my-posh
      ./plasma
    ];

    home.packages = with pkgs; [
      bitwarden-desktop
      tidal-hifi
      vlc
      gimp
      inkscape
      nixfmt
    ];

    # home.file = {};
    # home.sessionVariables = {};

    programs.bash.enable = true;

    programs.vim = {
      enable = true;
      defaultEditor = true;
      settings = {
        number = true;

        tabstop = 2;
        shiftwidth = 2;
        expandtab = true;
      };
      extraConfig = ''
        set nowrap
        set softtabstop=2
        autocmd FileType * setlocal formatoptions+=r formatoptions+=o
      '';
    };

    programs.fastfetch.enable = true;
    programs.hyfetch = {
      enable = true;
      settings = {
        preset = "nonbinary";
        mode = "rgb";
        auto_detect_light_dark = true;
        lightness = 0.50;
        color_align.mode = "horizontal";
        backend = "fastfetch";
        pride_month_disable = false;
      };
    };

    programs.git = {
      enable = true;
      settings.user = {
        name = "cocoelacanth";
        email = "cocoelacanth@gmail.com";
      };
    };

    programs.discord.enable = true;

    programs.libreoffice.enable = true;

    programs.vscodium = {
      enable = true;
      profiles = {
        default = {
          extensions = with pkgs.vscode-extensions; [
            catppuccin.catppuccin-vsc
            catppuccin.catppuccin-vsc-icons
            detachhead.basedpyright
            jnoortheen.nix-ide
          ];
          userSettings = {
            "workbench.colorTheme" = "Catppuccin Mocha";
            "workbench.iconTheme" = "catppuccin-mocha";
            "editor.fontFamily" = "'JetBrainsMonoNL NF Mono', monospace";
            "editor.inlayHints.enabled" = "offUnlessPressed";
            "editor.linkedEditing" = true;
            "basedpyright.analysis.diagnosticMode" = "workspace";
            "basedpyright.analysis.typeCheckingMode" = "standard";
          };
        };
      };
    };

    home.stateVersion = "26.05"; # leave this at 26.05
  };
}

