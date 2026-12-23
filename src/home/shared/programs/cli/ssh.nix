{ osConfig, pkgs, ... }:
{
  home.packages = [ pkgs.mosh ];
  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;

    settings = {
      "*" = {
        AddKeysToAgent = "yes";
        IdentityFile = "~/.ssh/id_ed25519";
      };

      "monolith-vm" = {
        hostname = "20.219.58.158";
        user = "kira";
        identityFile = osConfig.age.secrets.azure-monolith-vm-key.path;
      };
      "worker-bee-vm" = {
        hostname = "40.80.92.10";
        user = "kira";
        identityFile = osConfig.age.secrets.worker-bee-vm-key.path;
      };
      "gaming-vm" = {
        hostname = "158.158.55.77";
        user = "kira";
        identityFile = osConfig.age.secrets.gaming-vm-key.path;
      };
    };
  };
}
