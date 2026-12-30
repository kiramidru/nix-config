{ ... }:
{
  den.aspects.opencode.homeManager = {
    programs.opencode = {
      enable = true;
      tui = {
        plugin = [
          "opencode-git-sidebar"
          "@aexol/opencode-tui"
          "BRHP"
        ];
      };

      settings = {
        plugin = [
          "oh-my-opencode-slim"
          "@aerovato/operator-memory"
          "opencode-pty"
          "Agent Notifications"
          "opencode-tokenscope"
          "opencode-openai-codex-auth"
        ];
      };

      nx = {
        addons = {
          ponytail.enable = true;
          stop-slop.enable = true;
        };

        bundles = {
          devops-security-skills.enable = true;
          mattpocock-skills.enable = true;
        };

        permissions = {
          enable = true;
          rules = [
            {
              actions = [ "shell" ];
              allow = [
                "ls *"
                "cat *"
              ];
              deny = [ "rm *" ];
              ask = [
                "git push*"
                "git commit*"
              ];
            }
          ];
        };
      };
    };
  };
}
