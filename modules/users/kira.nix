{ den, ... }:
{
  # user aspect
  den.aspects.kira = {
    includes = [
      den.batteries.define-user
      den.batteries.primary-user
      (den.batteries.user-shell "fish")
      (den.batteries.unfree [
        "spotify"
        "discord"
        "discord-unwrapped"
        "obsidian"
      ])

      den.aspects.hyprland
      den.aspects.polkit
      den.aspects.foot
      den.aspects.yazi

      den.aspects.fish
      den.aspects.eza
      den.aspects.fzf
      den.aspects.starship
      den.aspects.tmux
      den.aspects.git
      den.aspects.devenv

      den.aspects.browser
      den.aspects.media
      den.aspects.productivity
      den.aspects.social
    ];

    # user can provide NixOS configurations
    # to any host it is included on
    provides.to-hosts.nixos = { };

    nixos = {
      users.users.kira.initialHashedPassword = "$6$QfwI4rvgRBy4ixNP$hv.bYUXkkRJAWinUiTgEv3UxD0anvk9TYBYQjnJqPA9sTcYAV97VKu3tc14MXH5AiCQ0SHYrBLT6WaJGVGb/O.";
    };
  };
}
