{
  den.aspects.hyprland = {
    nixos = {
      programs.hyprland = {
        enable = true;
        withUWSM = true;
        xwayland.enable = true;
      };
    };

    homeManager = {
      wayland.windowManager.hyprland = {
        enable = true;
        systemd.enable = false;
        configType = "lua";

        settings.monitor = {
          output = "";
          mode = "preferred";
          position = "auto";
          scale = 1;
        };

        extraConfig = ''
          hl.bind("SUPER + RETURN", hl.dsp.exec_cmd("foot"))
        '';
      };
    };
  };
}
