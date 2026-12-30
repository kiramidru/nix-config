{
  den.aspects.firewall.nixos = {
    networking.firewall = {
      enable = true;
      allowedTCPPorts = [ ];
      allowedUDPPorts = [ ];

      checkReversePath = "loose";
    };
  };
}
