{ src, ... }:
{
  imports = [
    src.hosts.vanguard.hardware
    src.hosts.vanguard.home
    src.hosts.vanguard.disko-config
  ]
  ++ src.lib.flatten src.modules;

  hostSpec = {
    username = "kira";
    hostName = "vanguard";
    role = "laptop";
  };

  system.stateVersion = "26.11";
}
