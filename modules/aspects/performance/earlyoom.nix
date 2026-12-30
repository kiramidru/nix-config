{
  den.aspects.earlyoom.nixos = {
    systemd.oomd.enable = false;

    services.earlyoom = {
      enable = true;
      freeMemThreshold = 5;
      freeSwapThreshold = 10;
      enableNotifications = true;
    };
  };
}
