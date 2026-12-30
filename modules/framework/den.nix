{
  lib,
  den,
  inputs,
  ...
}:
let
  stateVersion = "26.11";
in
{
  imports = [
    inputs.den.flakeModules.dendritic
  ];

  den.default = {
    nixos.system.stateVersion = {
      inherit stateVersion;
    };
    homeManager.home.stateVersion = {
      inherit stateVersion;
    };
  };

  den.schema.user.classes = lib.mkDefault [ "homeManager" ];
  den.schema.host.includes = [ den.batteries.mutual-provider ];
}
