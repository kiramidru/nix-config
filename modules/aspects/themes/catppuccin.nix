{ inputs, ... }:
{
  den.aspects.catppuccin.homeManager = {
    imports = [ inputs.catppuccin.homeModules.catppuccin ];

    catppuccin = {
      enable = true;
      accent = "rosewater";
    };
  };
}
