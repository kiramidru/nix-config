{ pkgs, ... }:
{
  xdg.portal.enable = true;

  programs.hyprland = {
    enable = true;
    withUWSM = true; # recommended for most users
    xwayland.enable = true; # Xwayland can be disabled.
  };

  programs.uwsm.enable = true;

  security.pam.services = {
    greetd.enableGnomeKeyring = true;
    swaylock = { };
  };

  services.greetd = {
    enable = true;
    settings = {
      default_session = {
        command = "${pkgs.tuigreet}/bin/tuigreet --time --asterisks";
        user = "greeter";
      };
    };
  };
}
