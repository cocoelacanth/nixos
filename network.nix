{ ... }:

{
  networking = {
    hostName = "coelanix";
    networkmanager.enable = true;

    # proxy
    # proxy.default = "http://user:password@proxy:port/";
    # proxy.noProxy = "127.0.0.1,localhost,internal.domain";

    # firewall exceptions
    # networking.firewall.allowedTCPPorts = [ ... ];
    # networking.firewall.allowedUDPPorts = [ ... ];
  }
}