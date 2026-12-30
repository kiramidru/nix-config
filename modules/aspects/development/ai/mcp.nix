{
  den.aspects.mcp.homeManager =
    {
      lib,
      pkgs,
      ...
    }:
    {
      programs = {
        mcp = {
          enable = true;

          servers = {
            mcp-server-fetch = {
              description = "Fetch MCP server for retrieving content from web pages and remote resources.";
              args = [
                "--ignore-robots-txt"
              ];

              command = lib.getExe pkgs.mcp-server-fetch;
              enabled = false;
            };

            mcp-server-git = {
              args = [ ];
              command = lib.getExe pkgs.mcp-server-git;
              description = "Git MCP server for inspecting repositories and managing version control operations.";
              enabled = true;
            };
          };
        };

        opencode.enableMcpIntegration = true;
      };
    };
}
