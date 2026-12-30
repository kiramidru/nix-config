{
  den.aspects.fastfetch.homeManager = {
    programs.fastfetch = {
      enable = true;

      settings = {
        logo = {
          source = "nixos";
          padding = {
            top = 1;
            right = 2;
          };
        };

        display = {
          separator = " ➔ ";
          color = {
            keys = "blue";
            title = "cyan";
          };
        };

        modules = [
          "title"
          "separator"
          "os"
          "host"
          "kernel"
          "uptime"
          "packages"
          "shell"
          "wm"
          "terminal"
          "cpu"
          "gpu"
          "memory"
          "disk"
          "break"
          "colors"
        ];
      };
    };
  };
}
