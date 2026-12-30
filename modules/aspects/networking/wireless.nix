{
  den.aspects.wireless.nixos = {
    networking.wireless.iwd = {
      enable = true;
      settings = {
        Network = {
          EnableIPv6 = true;
          RoutePriorityOffset = 2000;
          NameResolvingService = "resolvconf";
        };
      };
    };
  };
}
