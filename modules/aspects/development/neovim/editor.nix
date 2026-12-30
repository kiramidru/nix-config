{ ... }:
{
  den.aspects.nvim.homeManager = {
    programs.nixvim = {
      enable = true;

      defaultEditor = true;
      viAlias = true;
      vimAlias = true;

      opts.termguicolors = true;
    };
  };
}
