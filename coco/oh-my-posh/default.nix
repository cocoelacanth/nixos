{ ... }:

{
  programs.oh-my-posh = {
    enable = true;
    enableBashIntegration = true;
    configFile = ./1_shell_nix.omp.json;
  };
}
