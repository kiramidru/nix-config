{ inputs, config, ... }:
let
  inherit (config.hostSpec) username;

  mkSecret = name: owner: {
    file = "${inputs.secrets-nix}/${name}.age";
    inherit owner;
    mode = "0400";
  };
in
{
  age.identityPaths = [ "/persist/etc/ssh/ssh_host_ed25519_key" ];

  age.secrets = {
    root-password = mkSecret "root-password" "root";
    user-password = mkSecret "${username}-password" "root";
    github-token = mkSecret "github-token" username;
    vpn-credential = mkSecret "vpn-credential" username;
    azure-monolith-vm-key = mkSecret "azure-monolith-vm-key" username;
    worker-bee-vm-key = mkSecret "worker-bee-vm-key" username;
    gaming-vm-key = mkSecret "gaming-vm-key" username;

  };
}
