{
  den.aspects.zellij.homeManager = {
    programs.zellij = {
      enable = true;
      enableFishIntegration = true;

      settings = {
        theme = "catppuccin-mocha";
        # default_layout = "compact";
        pane_frames = false;
        mouse_mode = true;
        copy_on_select = true;
        show_startup_tips = false;
      };
    };
  };
}
