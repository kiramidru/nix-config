{
  den.aspects.ripgrep.homeManager = {
    programs.ripgrep = {
      enable = true;

      arguments = [
        "--smart-case" # case-insensitive unless you type an uppercase letter
        "--hidden" # search hidden files/dotfiles too
        "--glob=!.git/*" # still skip the .git directory
        "--max-columns=150" # avoid flooding the terminal with minified JS lines
        "--max-columns-preview"
      ];
    };
  };
}
