{ config, pkgs, pkgs-unstable, ... }:

{
  programs.claude-code = {
    enable = true;
    package = pkgs-unstable.claude-code;
    mcpServers = {
      obsidian = {
        command = "npx";
        args = [ "@bitbonsai/mcpvault@latest" "/home/beauv/Documents/obsidian/Minerva" ];
      };
      wolfram = {
        type = "http";
        url = "https://agenttools.wolfram.com/mcp";
      };
    };
  };
}
