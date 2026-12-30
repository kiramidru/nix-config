{ den, inputs, ... }:
{
  den.aspects.vanguard = {
    includes = [
      den.aspects.greetd
      den.aspects.keyring
      den.aspects.hyprland
      den.aspects.polkit
      den.aspects.audio

      den.aspects.nix-settings
      den.aspects.garbage
      den.aspects.fonts
      den.aspects.locale
      den.aspects.time
      den.aspects.firewall
    ];

    nixos = {
      imports = [
        inputs.disko.nixosModules.disko
        ../../hardware/vanguard/hardware.nix
        ../../hardware/vanguard/disko.nix
      ];

      boot.loader = {
        systemd-boot.enable = true;
        efi.canTouchEfiVariables = true;
      };

      fileSystems."/persist".neededForBoot = true;
    };
  };
}
