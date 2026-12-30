{
  den.aspects.bluetooth.nixos = {
    hardware.bluetooth = {
      enable = true;
    };

    boot.kernelModules = [ "bluetooth" ];
    boot.extraModprobeConfig = ''
      options bluetooth enable_iso=1
    '';
  };
}
