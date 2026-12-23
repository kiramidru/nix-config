{ inputs, ... }: {
  services.hyprpaper = {
    enable = true;
    settings = {
      splash = false;
      wallpaper = [
        {
          monitor = "eDP-1";
          path = "${inputs.wallpapers}/view.jpeg";
          fit_mode = "cover";
        }
      ];
    };
  };
}
