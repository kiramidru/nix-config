{
  den.aspects.productivity.homeManager =
    { pkgs, ... }:
    {
      home.packages = [
        pkgs.obsidian
        pkgs.onlyoffice-desktopeditors
      ];
    };
}
