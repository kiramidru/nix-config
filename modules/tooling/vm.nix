{
  config,
  inputs,
  lib,
  ...
}:
let
  vmHosts = config.vmLauncher.hosts;
in
{
  options.vmLauncher.hosts = lib.mkOption {
    type = lib.types.attrsOf lib.types.str;
    default = { };
    description = "Map launcher names to VM-only nixosConfigurations names.";
  };

  config.perSystem = { ... }: {
    apps = lib.mapAttrs (
      _: hostName:
      let
        host = inputs.self.nixosConfigurations.${hostName}.config;
      in
      {
        type = "app";
        program = "${host.system.build.vm}/bin/run-${host.networking.hostName}-vm";
      }
    ) vmHosts;
  };
}
