{ lib, modulesPath, ... }:
{
  imports = [
    (modulesPath + "/virtualisation/azure-common.nix")
    ./hardware.nix
    ./disko-config.nix
  ];

  nixpkgs.hostPlatform = "x86_64-linux";
  networking.hostName = "monad-gaming";
  services.cloud-init.settings.preserve_hostname = true;

  services.openssh = {
    enable = true;
    settings = {
      PasswordAuthentication = false;
      PermitRootLogin = lib.mkForce "no";
    };
  };

  security.sudo.wheelNeedsPassword = false;
  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  users.users.kira = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];
    openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIIhv6vTw54LjyAEeiDJ58oiMRFDS7txCpGp6U/FK5+th"
    ];
  };

  system.stateVersion = "26.11";
}
