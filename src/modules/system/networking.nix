{ lib, config, ... }:
{
  networking = {
    wireless.iwd = {
      enable = true;
      settings = {
        General = {
          EnableNetworkConfiguration = true;
        };
        Network = {
          EnableIPv6 = true;
          RoutePriorityOffset = 2000;
          NameResolvingService = "resolvconf";
        };
      };
    };

    firewall = {
      enable = true;
      allowedTCPPorts = [ ];
      allowedUDPPorts = [ ];

      checkReversePath = "loose";
    };

    useDHCP = false;
    interfaces.enp3s0.useDHCP = true;
    dhcpcd.wait = "background";
    resolvconf.enable = true;

    hostName = lib.mkDefault config.hostSpec.hostName;
  };
}
