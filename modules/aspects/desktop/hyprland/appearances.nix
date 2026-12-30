{
  den.aspects.hyprland.homeManager = {
    wayland.windowManager.hyprland = {
      settings = {
        config = {
          general = {
            layout = "dwindle";
            gaps_in = 5;
            gaps_out = 10;
            border_size = 0;
          };

          decoration = {
            rounding = 8;
            blur.enabled = true;
          };

          animations.enabled = true;
        };
      };

      extraConfig = ''
        hl.curve("snappy", { type = "bezier", points = { {0.2, 0.8}, {0.2, 1} } })

        -- Speed is measured in deciseconds (1 = 100 ms).
        hl.animation({ leaf = "global",     enabled = true, speed = 2.2, bezier = "snappy" })
        hl.animation({ leaf = "windows",    enabled = true, speed = 1.8, bezier = "snappy", style = "popin 94%" })
        hl.animation({ leaf = "windowsOut", enabled = true, speed = 1.2, bezier = "snappy", style = "popin 96%" })
        hl.animation({ leaf = "fade",       enabled = true, speed = 1.4, bezier = "snappy" })
        hl.animation({ leaf = "fadeOut",    enabled = true, speed = 1.0, bezier = "snappy" })
        hl.animation({ leaf = "layers",     enabled = true, speed = 1.4, bezier = "snappy", style = "fade" })
        hl.animation({ leaf = "workspaces", enabled = true, speed = 1.8, bezier = "snappy", style = "slidefade 15%" })
      '';
    };
  };
}
