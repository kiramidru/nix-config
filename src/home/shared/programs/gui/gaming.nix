{ inputs, pkgs, ... }:
{
  home.packages = with inputs.gaming-nix.packages.${pkgs.stdenv.hostPlatform.system}; [
    blasphemous
    broforce
    crawl
    cuphead
    minecraft-launcher
    project-zomboid
  ];
}
