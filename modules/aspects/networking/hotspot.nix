{
  den.aspects.hotspot.nixos = {
    services.create_ap = {
      enable = true;
      settings = {
        INTERNET_IFACE = "enp3s0";
        WIFI_IFACE = "wlan0";
        SSID = "Wu-Tang LAN";
        PASSPHRASE = "kiramidru";
      };
    };
  };
}
