{
  den.aspects.greetd.nixos =
    { config, pkgs, ... }:
    {
      services.greetd = {
        enable = true;

        settings.default_session = {
          user = "greeter";
          command = "${pkgs.tuigreet}/bin/tuigreet --time --sessions ${config.services.displayManager.sessionData.desktops}/share/wayland-sessions";
        };
      };
    };
}
