{
  den.aspects.zram.nixos = {
    zramSwap = {
      enable = true;
      algorithm = "lz4";
      memoryPercent = 50;
    };
  };
}
