{
  den.aspects.social.homeManager =
    { pkgs, ... }:
    {
      home.packages = [
        pkgs.discord
        pkgs.telegram-desktop
        pkgs.rusty-teams
        pkgs.signal-desktop
      ];
    };
}
