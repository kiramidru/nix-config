{
  den.aspects.garbage.nixos = {
    nix.optimise.automatic = true;

    programs.nh = {
      enable = true;

      clean = {
        enable = true;
        dates = "weekly";
        extraArgs = "--keep-since 7d --keep 5";
      };
    };
  };
}
